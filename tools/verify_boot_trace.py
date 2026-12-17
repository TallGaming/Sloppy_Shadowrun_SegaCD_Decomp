"""Fail-closed verification of the selected unified combat boot observation."""
from __future__ import annotations

import hashlib

from tools.wordram_trace import guest_main_ram

COM_HASH = '5baaf2f24d9fa413f04f91ec5424c4aabec320aaed7d48dbc7074675de7b2cbb'
BTL_HASH = 'c1bada735f9cccce18340e07f16153ae76848c9732daf1523698fe280bde78f9'


COM10_HASH = 'b577170fce3609fdffa4bf821f10c3229fd815f8b1230242fad06059bdeaddac'
BTL10_HASH = '648faa084fa2a3c8dd67ad5779359545acc6752f26ad9e05f78be2f3855282a2'


def _require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def verify_boot(events: list[dict], dropped: int, com: bytes, btl: bytes,
                request_ram: bytes, header_ram: bytes, after_ram: bytes, *,
                com_hash: str = COM_HASH, btl_hash: str = BTL_HASH,
                btl_length: int = 43008, com10: bool = False) -> dict:
    """Verify the request, transfer, ownership and copy as one event sequence."""
    pair = '10' if com10 else '11'
    vector = 0x21074a if com10 else 0x21079a
    if com10:
        com_hash, btl_hash = COM10_HASH, BTL10_HASH
    _require(dropped == 0, 'events were dropped')
    _require(len(com) == 48384 and hashlib.sha256(com).hexdigest() == com_hash,
             'COM canonical hash or size mismatch')
    _require(len(btl) == btl_length and len(btl) >= 40 and len(btl) % 2 == 0 and
             hashlib.sha256(btl).hexdigest() == btl_hash, 'BTL canonical hash or size mismatch')
    _require(all(row.get('sequence') == i for i, row in enumerate(events)), 'invalid event order')

    def one(kind: str) -> dict:
        found = [row for row in events if row['kind'] == kind]
        _require(len(found) == 1, f'expected one {kind}')
        return found[0]

    com_request, btl_request = one('com_request'), one('btl_request')
    copy, after = one('header_copy'), one('header_store_complete')
    _require(com_request['sequence'] < btl_request['sequence'] < copy['sequence'] < after['sequence'],
             'request and copy order mismatch')
    _require(com_request['selected_file'] == {'name': f'COM_{pair}.P', 'sha256': com_hash, 'length': len(com)},
             'wrong COM request')
    _require(btl_request['selected_file'] == {'name': f'BTL_{pair}.D', 'sha256': btl_hash, 'length': len(btl)},
             'wrong BTL request')
    _require(com_request['address'] == 0x6072 and com_request['sub']['a'][1] == 0x84400,
             'wrong COM load request')
    _require(btl_request['address'] == 0x1030a and btl_request['sub']['a'][1] == 0x90000,
             'wrong BTL load request')
    for row in (com_request, btl_request):
        _require(row['mode'] == '2M' and row['memory_mode_register'] & 7 == 2 and
                 row['pending_dmna'] == 1, 'unexpected Sub Word-RAM ownership')
    _require(copy['address'] == 0xff1592 and copy['mode'] == '2M' and
             copy['memory_mode_register'] & 7 == 1 and copy['pending_dmna'] == 0,
             'unexpected header-copy ownership')
    _require(after['address'] == 0xff159c and after['mode'] == '2M' and
             after['memory_mode_register'] & 7 == 1 and after['pending_dmna'] == 0,
             'unexpected header-store ownership')
    _require(len(request_ram) == len(after_ram) == 65536 and len(header_ram) == len(com),
             'Main RAM snapshot truncated')
    request_guest, after_guest = guest_main_ram(request_ram), guest_main_ram(after_ram)
    _require(request_guest[:len(com)] == com and guest_main_ram(header_ram) == com,
             'COM load completion or header-time image mismatch')
    _require(after_guest[0xce82:0xceaa] == btl[:40], 'copied header differs from BTL')
    _require(int.from_bytes(after_guest[0xcea2:0xcea6], 'big') == vector and
             int.from_bytes(after_guest[0xc40c:0xc410], 'big') == 0x210028,
             'header-derived pointers differ')
    loop = [row for row in events[com_request['sequence']:copy['sequence']]
            if row['kind'] == 'watched_pc' and row['address'] == 0xff158c]
    _require(len(loop) == 1 and loop[0]['main']['a'][1:3] == [0x210000, 0xffce82] and
             loop[0]['main']['d'][0] & 0xffff == 9 and
             copy['main']['a'][1:3] == [0x210028, 0xffceaa], 'header copy loop mismatch')
    interval = events[com_request['sequence']:copy['sequence'] + 1]
    states = {}
    for pc in (0x102a8, 0x6072):
        rows = [row for row in interval if row['address'] == pc and
                row['kind'] in ('watched_pc', 'com_request', 'file_request_candidate')]
        _require(bool(rows), f'COM interval lacks {pc:06x}')
        states[f'{pc:06x}'] = sorted({(row['mode'], row['memory_mode_register'], row['pending_dmna'])
                                     for row in rows})

    seen = set()
    writes_by_cpu = {'main': 0, 'sub': 0, 'z80': 0, 'cdc': 0, 'cd_graphics': 0}
    first, last = None, None
    for row in events[btl_request['sequence'] + 1:copy['sequence']]:
        if row['kind'] != 'word_ram_write':
            continue
        offsets = row['physical_2m_offsets']
        _require(row['mapping_status'] == 'direct' and offsets, 'unresolved Word-RAM write')
        overlap = any(start < 0x10000 + len(btl) and start + min(row['width'], 2) > 0x10000
                      for start in offsets)
        if not overlap:
            continue
        offset = row['address'] - 0x90000
        is_load = (row['cpu'] == 'sub' and row['width'] == 2 and row['mode'] == '2M' and
                   row['memory_mode_register'] & 7 == 2 and row['pending_dmna'] == 1 and
                   offset >= 0 and offset % 2 == 0 and offset + 2 <= len(btl) and
                   offsets == [0x10000 + offset] and row['value'] == int.from_bytes(btl[offset:offset+2], 'big') and
                   offset not in seen)
        if is_load:
            seen.add(offset)
            first = row if first is None else first
            last = row
        else:
            category = 'cdc' if row['cpu'].startswith('cdc_') else row['cpu']
            _require(category in writes_by_cpu, 'unknown Word-RAM writer')
            writes_by_cpu[category] += 1
    _require(len(seen) * 2 == len(btl), 'BTL writes do not exactly cover the canonical file')
    _require(not any(writes_by_cpu.values()), 'intervening write overlaps BTL')
    return {'status': f'UNIFIED_COM_{pair}_BTL_{pair}_BOOT_VERIFIED', 'dropped_events': dropped,
            'com_sha256': com_hash, 'btl_sha256': btl_hash,
            'com_request_frame': com_request['frame'], 'btl_request_frame': btl_request['frame'],
            'first_btl_write_frame': first['frame'], 'last_btl_write_frame': last['frame'],
            'header_copy_frame': copy['frame'], 'btl_word_writes': len(seen),
            'wordram_2m_offset': 0x10000, 'intervening_region_writes': writes_by_cpu,
            'com_interval_bank_states': states, 'ffcea2': vector, 'ffc40c': 0x210028}
