"""Decode bounded GX Word-RAM observations without inferring unseen writes."""
from __future__ import annotations

import hashlib

UNKNOWN = 0xffffffff
KIND = {1: 'com_request', 2: 'watched_pc', 3: 'mode_change',
        4: 'word_ram_write', 5: 'header_copy', 6: 'preceding_watched_pc',
        7: 'file_request_candidate', 8: 'btl_request', 9: 'header_store_complete',
        10: 'cursor_write', 11: 'script_pc', 12: 'handler_entry',
        13: 'scheduler', 14: 'selector_call', 15: 'record_write', 16: 'combat_pc'}
CPU = {0: 'main', 1: 'sub', 2: 'cdc_bank_0', 3: 'cdc_bank_1', 4: 'cdc_2m',
       5: 'cd_graphics', 6: 'z80'}


def filename_candidate(state: list[int]) -> str | None:
    if len(state) != 45:
        raise ValueError('invalid trace snapshot length')
    raw = state[43].to_bytes(4, 'big') + state[44].to_bytes(4, 'big')
    try:
        name = raw.decode('ascii')
    except UnicodeDecodeError:
        return None
    if not all(32 <= ord(char) < 127 for char in name):
        return None
    return name


def selected_filename(state: list[int]) -> str | None:
    name = filename_candidate(state)
    return name if name and name.startswith('COM_') and name.endswith('.P') else None


def selected_file(name: str, inventory: list[dict]) -> dict:
    matches = [entry for entry in inventory if entry.get('filename') == name]
    if len(matches) != 1:
        raise ValueError(f'COM request has no unique inventory binding: {name}')
    item = matches[0]
    digest = item.get('sha256')
    if not isinstance(digest, str) or len(digest) != 64 or any(c not in '0123456789abcdef' for c in digest):
        raise ValueError(f'COM request has an invalid inventory hash: {name}')
    return {'name': name, 'sha256': digest, 'length': item['length']}


def guest_main_ram(raw: bytes) -> bytes:
    """GX stores each 68000 word in host byte order on the pinned Windows build."""
    if len(raw) & 1:
        raise ValueError('odd-length Main RAM snapshot')
    result = bytearray(raw)
    result[::2], result[1::2] = raw[1::2], raw[::2]
    return bytes(result)


def _physical(bank: int, offset: int) -> dict | None:
    if bank == UNKNOWN and offset == UNKNOWN:
        return None
    if bank not in (0, 1) or not 0 <= offset < 0x20000:
        raise ValueError('invalid physical Word-RAM mapping')
    return {'bank': bank, 'offset': offset}


def decode_events(events: list[dict], inventory: list[dict], header_raw: bytes,
                  dropped: int, target_boot: bool = False) -> dict:
    if dropped < 0:
        raise ValueError('invalid dropped-event count')
    decoded, request, header_events = [], None, 0
    for expected, event in enumerate(events):
        if event['sequence'] != expected or event['kind'] not in KIND or event['cpu'] not in CPU:
            raise ValueError('invalid event order or kind')
        state = event['state']
        if len(state) != 45:
            raise ValueError('invalid trace snapshot length')
        mode = state[36]
        expected_banks = [mode & 1, (mode & 1) ^ 1] if mode & 4 else [UNKNOWN, UNKNOWN]
        if state[37:39] != expected_banks:
            raise ValueError('Word-RAM mode and bank assignments disagree')
        row = {key: event[key] for key in ('sequence', 'frame', 'address', 'value', 'width',
                                             'main_exec_pc', 'sub_exec_pc')}
        row.update(kind=KIND[event['kind']], cpu=CPU[event['cpu']],
                   memory_mode_register=mode & 0xff, pending_dmna=(mode >> 8) & 0xff,
                   mode='1M' if mode & 4 else '2M',
                   main_bank=state[37] if state[37] != UNKNOWN else None,
                   sub_bank=state[38] if state[38] != UNKNOWN else None)
        if event['kind'] == 4:
            if (event['width'] not in (1, 2, 4) or
                    (event['cpu'] in (2, 3, 4) and event['width'] != 2) or
                    (event['cpu'] in (5, 6) and event['width'] != 1)):
                raise ValueError('invalid Word-RAM write width')
            row['physical_words'] = [p for p in (_physical(state[39], state[40]),
                                                  _physical(state[41], state[42])) if p is not None]
            expected_words = 2 if event['width'] == 4 else 1
            if len(row['physical_words']) > expected_words:
                raise ValueError('too many physical mappings for write width')
            row['mapping_status'] = ('direct' if len(row['physical_words']) == expected_words else
                                     'partial' if row['physical_words'] else 'unresolved')
            row['physical_2m_offsets'] = [((p['offset'] & ~1) << 1) | (p['bank'] << 1) |
                                          (p['offset'] & 1) for p in row['physical_words']]
            row['observation'] = ('completed_graphics_write' if event['cpu'] == 5 else
                                  'z80_write_before_memory_access' if event['cpu'] == 6 else
                                  'completed_dma_write' if event['cpu'] >= 2 else
                                  'cpu_write_before_memory_access')
        else:
            row['main'] = {'pc': state[0], 'd': state[2:10], 'a': state[10:18], 'sr': state[34]}
            row['sub'] = {'pc': state[1], 'd': state[18:26], 'a': state[26:34], 'sr': state[35]}
        if event['kind'] >= 10:
            row.update(zip(('cursor', 'selector', 'continuation', 'saved', 'state_7a', 'state_7c'),
                           (None if v == UNKNOWN else v for v in state[39:45])))
            row['record'] = (event['address'] & ~127 if event['kind'] == 15 else
                             event['value'] if event['kind'] == 13 else state[10] & 0xffffff)
            if event['kind'] == 14:
                row['table'] = event['value']
        if event['kind'] == 1:
            name = selected_filename(state)
            if not name or request is not None:
                raise ValueError('invalid or repeated COM request')
            request = selected_file(name, inventory)
            row['selected_file'] = request
        if event['kind'] == 5:
            header_events += 1
            if (request is None and not target_boot) or header_events != 1:
                raise ValueError('header copy has no unique preceding COM request')
        if event['kind'] in (7, 8):
            row['filename_candidate'] = filename_candidate(state)
            if event['kind'] == 8:
                expected = 'BTL_10.D' if request and request['name'] == 'COM_10.P' else 'BTL_11.D'
                if row['filename_candidate'] != expected:
                    raise ValueError('invalid BTL request')
                row['selected_file'] = selected_file(expected, inventory)
        decoded.append(row)
    if (bool(header_events) != bool(header_raw) or
            (header_raw and request is not None and len(header_raw) != request['length'])):
        raise ValueError('header event and Main RAM capture disagree')
    observed = hashlib.sha256(guest_main_ram(header_raw)).hexdigest() if header_raw else None
    header = {'captured': bool(header_raw), 'main_ram_sha256': observed,
              'selected_file_exact': bool(request and observed == request['sha256']),
              'length': len(header_raw)}
    status = ('INCOMPLETE_EVENT_BUFFER' if dropped else
              'COM_REQUEST_NOT_OBSERVED' if request is None else
              'COM_HEADER_NOT_OBSERVED' if not header_raw else
              'COM_HEADER_IDENTITY_UNVERIFIED' if not header['selected_file_exact'] else
              'COM_HEADER_OBSERVED')
    return {'events': decoded, 'selected_file': request, 'header': header, 'status': status,
            'dropped_events': dropped, 'complete_event_buffer': dropped == 0,
            'limitations': ['Mode is sampled at CPU instruction boundaries.',
                            'Only the first observed COM request is followed.',
                            'The header watch recognizes the common COM_10 and COM_68 copy instruction.',
                            'CPU writes are observed before memory access; unknown callbacks remain unresolved.',
                            'Graphics and CDC writes are observed after each write.',
                            'The header RAM hash is the event-time snapshot, not a claim of execution or file identity.']}
