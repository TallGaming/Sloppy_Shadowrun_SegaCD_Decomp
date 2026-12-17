"""Evidence map for static recompilation; never authors or patches executable bytes.

Regions are a disjoint, end-exclusive partition. Unknown is an intentional result,
not a synonym for data. Catalog decoding is structural evidence, not reachability.
"""
from __future__ import annotations

import argparse
from bisect import bisect_left
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import re

from capstone.m68k import (M68K_OP_IMM, M68K_OP_MEM, M68K_OP_REG,
                          M68K_AM_ABSOLUTE_DATA_LONG, M68K_OP_BR_DISP, M68K_AM_PCI_DISP,
                          M68K_AM_PCI_INDEX_8_BIT_DISP, M68K_AM_PCI_INDEX_BASE_DISP)
from .function_census import _canonical_game_bytes, _read_ranges, _strict_decoder
from .build_function_queue import direct_target
from .track_d import check_hashes as check_track_d_hashes, digest as track_d_digest, inspect_body, validate_source as validate_track_d_source

ROOT = Path(__file__).resolve().parents[1]
STAGES = ('baseline', 'a', 'b', 'c', 'd', 'e', 'f')
EXPECTED = dict(catalog_entries=21479, exact_distinct_bodies=3320,
    distinct_instruction_keys=72543, instruction_instances=338277,
    unrooted_entries=4222, outside_body_bytes=741388, indirect_jmp_sites=1020,
    pc_indexed_jump_tables=0, indirect_jsr_sites=473, coroutine_entries=888,
    move_pointer_targets=855, move_entry_hits=0, move_mid_body_hits=236,
    move_outside_hits=619, lea_targets=2580, lea_entry_hits=6,
    lea_mid_body_hits=9, lea_outside_hits=2565, distinct_game_images=39)
INPUTS = ('reference/inventory.json', 'reference/ghidra_function_discovery.json',
          'reference/function_census.json', 'reference/manifest.json',
          'reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.json')


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def read_json(path: Path):
    return json.loads(path.read_text(encoding='utf-8'))


def recorded_bios_vectors(root, lock, bindings):
    """Use previously recorded vector evidence without opening a BIOS file."""
    path = 'reference/code_map_bios_vectors.json'
    snapshot = read_json(root / path)
    if snapshot.get('schema_version') != 1:
        raise ValueError('unsupported recorded BIOS vector evidence')
    vectors = snapshot.get('owned_bios', {})
    if vectors.get('sha256') != lock['bios_sha256']:
        raise ValueError('recorded BIOS vector evidence does not match the BIOS lock')
    if (type(vectors.get('length')) is not int or vectors['length'] < 8 or
            any(type(vectors.get(k)) is not int or not 0 <= vectors[k] <= 0xffffffff
                for k in ('initial_sp_be32', 'reset_pc_be32'))):
        raise ValueError('invalid recorded BIOS vector evidence')
    bindings[path] = sha((root / path).read_bytes())
    return dict(vectors, evidence=(
        'historical hash-verified BIOS vector metadata recorded at baseline commit '
        '01e9f605beb2051052065a38bb0122d331975eee; the BIOS is not read or reverified by this map'))


def encoded(value) -> bytes:
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode('utf-8')


def cpu_base(name):
    return ('sub_68000', 0x10000) if name == 'SRUN_S.PRG' else ('main_68000', 0xff0000)


def partitions(kinds, reasons):
    """Lossless partition, including unknown bytes; labels never imply execution."""
    out = []
    for offset, (kind, reason) in enumerate(zip(kinds, reasons)):
        if out and out[-1]['kind'] == kind and out[-1]['evidence'] == [reason]:
            out[-1]['end'] = offset + 1
        else:
            out.append(dict(start=offset, end=offset + 1, kind=kind, evidence=[reason]))
            if kind == 'unknown':
                out[-1].update(status='UNRESOLVED', retry_trigger='Supply typed-resource/control-flow or image-attributed trace evidence for this exact range')
    return out


def target_class(target, entries, starts, covered):
    if target in entries:
        return 'function'
    if target in starts:
        return 'instruction_start'
    return 'outside_body' if not covered[target] else 'instruction_interior'


def file_target(insn, base):
    """The queue helper expects offset-addressed instructions; this map uses PCs."""
    value = direct_target(insn, base)
    operand = insn.operands[-1]
    if value is not None and (operand.type == M68K_OP_BR_DISP or operand.address_mode == M68K_AM_PCI_DISP):
        value -= base
    return value


def strict_block(blob, lo, hi, base, md):
    result = list(md.disasm(blob[lo:hi], base + lo))
    if not result or sum(i.size for i in result) != hi - lo or any(i.mnemonic == 'dc.w' for i in result):
        raise ValueError(f'strict M68000 decode failed at {lo:#x}:{hi:#x}')
    return result


def slice_window(insns, at):
    """Portable review evidence for the conservative local backward slice."""
    out = []
    cursor = insns[at].address
    for insn in reversed(insns[max(0, at - 18):at]):
        if insn.address + insn.size != cursor:
            break
        out.append(dict(pc=insn.address, instruction_bytes=bytes(insn.bytes).hex(),
                        form=insn.mnemonic + ' ' + insn.op_str))
        cursor = insn.address
        mnemonic = insn.mnemonic.split('.')[0]
        if mnemonic in ('jsr', 'bsr', 'jmp', 'rts', 'rte', 'movem', 'exg') or mnemonic.startswith(('b', 'db')):
            break
    return list(reversed(out))


def resolve_indirect(insns, at, blob, base):
    """Small conservative backward slice; reject calls and unknown definitions.

    A table needs a local ANDI bound and a four-byte scale. A valid-looking run
    alone is not an index bound. Callback/stack/register provenance stays open.
    """
    site = insns[at]
    op = site.operands[0]
    if op.type != M68K_OP_MEM or op.mem.index_reg:
        return [], None, 'UNRESOLVED: indexed/displaced control operand needs a dedicated slice'
    control_displacement = op.mem.disp
    register = op.mem.base_reg or op.reg  # Capstone stores plain (An) in the union's reg field.
    table = None
    index = None
    scale = None
    bound = None
    displacement = 0
    cursor = site.address
    for previous in reversed(insns[max(0, at - 18):at]):
        if previous.address + previous.size != cursor:
            break
        cursor = previous.address
        mnemonic = previous.mnemonic.split('.')[0]
        if mnemonic in ('jsr', 'bsr', 'jmp', 'rts', 'rte', 'movem', 'exg') or mnemonic.startswith(('b', 'db')):
            break
        operands = previous.operands
        if len(operands) != 2:
            continue
        src, dst = operands
        if dst.type == M68K_OP_REG and dst.reg == register:
            if index is not None and mnemonic == 'lea' and src.address_mode == M68K_AM_ABSOLUTE_DATA_LONG:
                table = src.imm - base + displacement
                if scale == 4 and bound is not None:
                    break
                continue
            if mnemonic == 'lea' and src.address_mode == M68K_AM_ABSOLUTE_DATA_LONG:
                value = src.imm + control_displacement
                if base <= value < base + len(blob) and not value & 1:
                    return [value], None, None
                return [], None, 'UNRESOLVED: constant target is outside this image'
            if mnemonic == 'movea' and src.type == M68K_OP_REG and index is None:
                register = src.reg
                continue
            if mnemonic == 'movea' and src.type == M68K_OP_MEM and src.mem.index_reg:
                if '.w)' not in previous.op_str.split(', a')[0] and '.w),' not in previous.op_str:
                    return [], None, 'UNRESOLVED: long index needs full-width bound proof'
                index = src.mem.index_reg
                register = src.mem.base_reg
                displacement = src.mem.disp
                # PC-relative tables are deliberately not guessed from printed operands.
                if not register:
                    return [], None, 'UNRESOLVED: PC-relative indexed table needs verified PC-base semantics'
                continue
            return [], None, 'UNRESOLVED: last register definition is dynamic or unsupported'
        if index is not None and bound is None and dst.type == M68K_OP_REG and dst.reg == index:
            if mnemonic == 'lsl' and src.type == M68K_OP_IMM and src.imm == 2:
                scale = 4
            elif mnemonic == 'andi' and src.type == M68K_OP_IMM:
                bound = src.imm + 1
                if table is not None and scale == 4:
                    break
            else:
                return [], None, 'UNRESOLVED: index has an intervening/unsupported definition'
    if table is None or scale != 4 or bound is None:
        return [], None, 'UNRESOLVED: no dominating literal table base, four-byte scale and local index bound'
    if not 0 < bound <= 256 or table < 0 or table + bound * 4 > len(blob):
        return [], None, 'UNRESOLVED: bound exceeds the in-image pointer table'
    values = [int.from_bytes(blob[o:o + 4], 'big') + control_displacement for o in range(table, table + bound * 4, 4)]
    if any(v & 1 or not base <= v < base + len(blob) for v in values):
        return [], None, 'UNRESOLVED: bound includes non-pointer/out-of-image slots; selector domain needs proof'
    return sorted(set(values)), (table, table + bound * 4), None


# These are complete, reviewed instruction sequences, not signatures with
# wildcards. The scheduler prefix includes its pool walk, load, call and loop;
# each registration sequence includes both the pool walk and the A1 store.
RECORD_CALLBACK_LAYOUTS = (
    dict(pool=0xffd000, call_offset=0x30, primary_offset=0x62, secondary_offset=0xcc,
         scheduler=bytes.fromhex(
             '41f900ffd000303c001f0c79000300ffc4486604303c000f4a2800006a000018'
             '082800040007660e48e7c000226800024e914cdf0003d1fc0000008051c8ffda'),
         primary=bytes.fromhex(
             '610000686400005848e7808041f900ffd000303c001f0c79000300ffc4486604'
             '303c000f08280006000067000016d1fc0000008051c8ffee4cdf0101007c0001'
             '4e75214900022248d1fc00000006303c003c30fc000051c8fffa4cdf01010029'
             '00400000027cfffe4e75'),
         secondary=bytes.fromhex(
             '48e7808041f900ffd000303c001f0c79000300ffc4486604303c000f4a680000'
             '67000016d1fc0000008051c8fff04cdf0101007c00014e750440001f44400040'
             '8000314000002149000222484cdf0101027cfffe4e75')),
    dict(pool=0xffc800, call_offset=0x1a, primary_offset=0x4c, secondary_offset=0xa8,
         scheduler=bytes.fromhex(
             '41f900ffc800303c002f4a2800006a00001048e7c000226800024e914cdf0003'
             'd1fc0000008051c8ffe2'),
         primary=bytes.fromhex(
             '6100005a6400004a48e7808041f900ffc800303c002f08280006000067000016'
             'd1fc0000008051c8ffee4cdf0101007c00014e75214900022248d1fc00000006'
             '303c003c30fc000051c8fffa4cdf0101002900400000027cfffe4e75'),
         secondary=bytes.fromhex(
             '48e7808041f900ffc800303c002f4a68000067000016d1fc0000008051c8fff0'
             '4cdf0101007c00014e750440002f444000408000314000002149000222484cdf'
             '0101027cfffe4e75')),
)
CALLBACK_VENDOR_FILES = frozenset(('MSCDM.BIN', 'MSCDS.BIN'))


def callback_cfg(blob, base, target, kinds, instructions, occupied, md):
    """Decode one closed intraprocedural CFG without changing the map.

    Direct calls are checked as edges but are not recursively treated as part
    of the caller. Unknown indirect calls/jumps and all typed-data conflicts
    fail closed. Existing instruction interiors are never new boundaries.
    """
    pending, decoded, local_occupied = [target], {}, {}
    while pending:
        offset = pending.pop()
        while offset not in decoded:
            if offset < 0 or offset >= len(blob) or offset & 1:
                return None, 'out-of-image or unaligned control target'
            if occupied[offset] not in (-1, offset) or (offset in local_occupied and local_occupied[offset] != offset):
                return None, 'control target overlaps an instruction interior'
            insn = instructions.get(offset)
            if insn is None:
                insn = next(md.disasm(blob[offset:offset + 12], base + offset, count=1), None)
            if (insn is None or insn.address != base + offset or not insn.size or
                    offset + insn.size > len(blob) or insn.mnemonic in ('dc.w', 'illegal')):
                return None, 'invalid or incomplete instruction'
            if any(k not in ('code', 'unknown') for k in kinds[offset:offset + insn.size]):
                return None, 'instruction overlaps typed data or pointer table'
            if any(occupied[n] not in (-1, offset) or
                   (n in local_occupied and local_occupied[n] != offset)
                   for n in range(offset, offset + insn.size)):
                return None, 'instruction overlaps another decode'
            if any(kinds[n] == 'code' and occupied[n] == -1
                   for n in range(offset, offset + insn.size)):
                return None, 'instruction overlaps code without a verified boundary'
            decoded[offset] = insn
            for n in range(offset, offset + insn.size):
                local_occupied[n] = offset
            if len(decoded) > 2048:
                return None, 'CFG exceeds the bounded decode limit'
            mnemonic = insn.mnemonic.split('.')[0]
            if mnemonic in ('trap', 'trapv', 'stop', 'reset'):
                return None, 'exception or processor-control flow is unresolved'
            control = file_target(insn, base) if (mnemonic in ('bsr', 'jsr', 'jmp', 'bra') or
                       (insn.operands and insn.operands[-1].type == M68K_OP_BR_DISP)) else None
            if mnemonic in ('bsr', 'jsr'):
                if control is None or not 0 <= control < len(blob) or control & 1:
                    return None, 'indirect or external call has no verified target'
                if (occupied[control] not in (-1, control) or
                    (control in local_occupied and local_occupied[control] != control) or
                    kinds[control] not in ('code', 'unknown') or
                    (kinds[control] == 'code' and occupied[control] == -1)):
                    return None, 'call target conflicts with code/data boundaries'
                first = instructions.get(control) or next(md.disasm(blob[control:control + 12], base + control, count=1), None)
                if not first or first.mnemonic in ('dc.w', 'illegal') or control + first.size > len(blob):
                    return None, 'call target has no valid first instruction'
                if any(kinds[n] not in ('code', 'unknown') or occupied[n] not in (-1, control) or
                       (n in local_occupied and local_occupied[n] != control) or
                       (kinds[n] == 'code' and occupied[n] == -1)
                       for n in range(control, control + first.size)):
                    return None, 'call target conflicts with code/data boundaries'
            elif mnemonic in ('jmp', 'bra'):
                if control is None:
                    return None, 'indirect jump target is unresolved'
                pending.append(control)
                break
            elif insn.operands and insn.operands[-1].type == M68K_OP_BR_DISP:
                if control is None:
                    return None, 'conditional branch target is unresolved'
                pending.append(control)
            if mnemonic in ('rts', 'rte', 'rtr'):
                break
            offset += insn.size
    return decoded, None


def resolve_record_callbacks(name, blob, expected_hash, base, instructions, owners,
                             kinds, reasons, entries, indirect, md, add_entry):
    """Map individually proven callbacks; never close an incomplete writer set."""
    result = dict(bindings=[], possible_edges=[], rejected=[], new_callback_entries=[], newly_mapped_direct_calls=[],
                  writer_set_status='UNRESOLVED',
                  writer_set_reason='Stack continuations and other record writes are not exhaustively resolved')
    if name.replace('\\', '/').rsplit('/', 1)[-1].upper() in CALLBACK_VENDOR_FILES:
        result['writer_set_reason'] = 'Protected vendor image: callback resolution is disabled'
        return result
    if sha(blob) != expected_hash:
        raise ValueError('callback image hash mismatch: ' + name)
    initial_instruction_starts = set(instructions)
    initial_entries = set(entries)

    def mapped_sequence(offset, expected):
        if offset < 0 or blob[offset:offset + len(expected)] != expected:
            return False
        try:
            decoded = strict_block(blob, offset, offset + len(expected), base, md)
        except ValueError:
            return False
        return all((i.address - base in instructions and
                    bytes(instructions[i.address - base].bytes) == bytes(i.bytes) and
                    all(k == 'code' for k in kinds[i.address - base:i.address - base + i.size]))
                   for i in decoded)

    occupied = [-1] * len(blob)
    for offset, insn in instructions.items():
        for n in range(offset, offset + insn.size):
            if occupied[n] not in (-1, offset):
                raise ValueError('overlapping mapped instruction boundaries in ' + name)
            occupied[n] = offset

    bindings = []
    for layout in RECORD_CALLBACK_LAYOUTS:
        start = 0
        while True:
            pool_site = blob.find(layout['scheduler'], start)
            if pool_site < 0:
                break
            start = pool_site + 1
            if not mapped_sequence(pool_site, layout['scheduler']):
                continue
            primary = pool_site + layout['primary_offset']
            secondary = pool_site + layout['secondary_offset']
            primary_ok = mapped_sequence(primary, layout['primary'])
            secondary_ok = mapped_sequence(secondary, layout['secondary'])
            scheduler_site = pool_site + layout['call_offset']
            binding = dict(id=f'{name}:record-pool:{pool_site:04x}', image_sha256=expected_hash,
                pool_address=layout['pool'], pool_stride=0x80, scheduler_pool_file_offset=pool_site,
                scheduler_call_file_offset=scheduler_site, scheduler_instruction_bytes=layout['scheduler'].hex(),
                primary_helper_file_offset=primary, primary_instruction_bytes=layout['primary'].hex(),
                primary_verified=primary_ok, secondary_helper_file_offset=secondary,
                secondary_instruction_bytes=layout['secondary'].hex(), secondary_verified=secondary_ok,
                status='REGISTRATION_PATHS_VERIFIED' if primary_ok and secondary_ok else 'INCOMPLETE_REGISTRATION_PATHS')
            bindings.append((binding, layout))
            result['bindings'].append(binding)
            for site in indirect:
                if site['file_offset'] == scheduler_site:
                    site['record_callback_binding'] = binding['id']
                    site['status'] = 'UNRESOLVED'
                    site['targets'] = []
                    site['reason'] = result['writer_set_reason']
                    site['retry_trigger'] = 'Prove every record+0x02 writer and continuation for this image and pool'

    # A promoted callback may itself contain a registration producer. Iterate
    # only after its entire CFG has been checked and added to mapped code.
    visited = set()
    while True:
        candidates = []
        for binding, layout in bindings:
            primary, secondary = binding['primary_helper_file_offset'], binding['secondary_helper_file_offset']
            for call_offset, call in sorted(instructions.items()):
                if call_offset == primary or call.mnemonic.split('.')[0] not in ('bsr', 'jsr'):
                    continue
                helper = file_target(call, base)
                if helper not in (primary, secondary):
                    continue
                lea_offset = call_offset - 6
                lea = instructions.get(lea_offset)
                if (lea is None or lea.size != 6 or lea.mnemonic != 'lea.l' or
                    lea.operands[0].address_mode != M68K_AM_ABSOLUTE_DATA_LONG or
                    lea.op_str.split(',')[-1].strip() != 'a1' or
                    lea.address + lea.size != call.address):
                    continue
                if blob[lea_offset:call_offset] != bytes(lea.bytes) or blob[call_offset:call_offset + call.size] != bytes(call.bytes):
                    continue
                target = int(lea.operands[0].imm) - base
                identity = (binding['id'], lea_offset, call_offset, target)
                if identity in visited:
                    continue
                visited.add(identity)
                candidates.append((target, lea_offset, call_offset, helper, binding, lea, call))
        if not candidates:
            break
        added_code = False
        for target, lea_offset, call_offset, helper, binding, lea, call in sorted(candidates, key=lambda x: (x[0], x[1], x[2], x[4]['id'])):
            edge = dict(id=f'{binding["id"]}:{lea_offset:04x}:{target:04x}',
                binding_id=binding['id'], image_sha256=expected_hash,
                producer_file_offset=lea_offset, producer_instruction_bytes=bytes(lea.bytes).hex(),
                call_file_offset=call_offset, call_instruction_bytes=bytes(call.bytes).hex(),
                producer_owner_file_offset=owners.get(lea_offset), helper_file_offset=helper,
                scheduler_call_file_offset=binding['scheduler_call_file_offset'], target_file_offset=target)
            helper_verified = binding['primary_verified'] if helper == binding['primary_helper_file_offset'] else binding['secondary_verified']
            if not helper_verified:
                edge.update(status='REJECTED', reason='registration helper instruction evidence does not match')
                result['rejected'].append(edge)
                continue
            if not (binding['primary_verified'] and binding['secondary_verified']):
                edge.update(status='UNPROMOTED', reason='registration writer paths are incompletely verified')
                result['possible_edges'].append(edge)
                continue
            decoded, reason = callback_cfg(blob, base, target, kinds, instructions, occupied, md)
            if reason:
                edge.update(status='REJECTED', reason=reason)
                result['rejected'].append(edge)
                continue
            cfg_ranges = []
            for offset, insn in sorted(decoded.items()):
                if cfg_ranges and cfg_ranges[-1][1] == offset:
                    cfg_ranges[-1][1] += insn.size
                else:
                    cfg_ranges.append([offset, offset + insn.size])
            edge.update(status='POSSIBLE_TARGET_CFG_VERIFIED', cfg_instruction_count=len(decoded),
                        cfg_ranges=cfg_ranges)
            result['possible_edges'].append(edge)
            for offset, insn in sorted(decoded.items()):
                if offset not in instructions:
                    added_code = True
                    instructions[offset] = insn
                    owners[offset] = target
                    for n in range(offset, offset + insn.size):
                        occupied[n] = offset
                        kinds[n] = 'code'
                        reasons[n] = 'strict callback CFG; proven possible registration edge ' + edge['id']
            if add_entry(target, 'indirect_target', 'verified record callback producer: ' + edge['id']):
                entry = entries[target]
                entry.setdefault('record_callback_edge_ids', []).append(edge['id'])
        if not added_code:
            break
    for offset in sorted(set(instructions) - initial_instruction_starts):
        insn = instructions[offset]
        if insn.mnemonic.split('.')[0] not in ('bsr', 'jsr'):
            continue
        target = file_target(insn, base)
        owner = owners[offset]
        result['newly_mapped_direct_calls'].append(dict(
            site_file_offset=offset, instruction_bytes=bytes(insn.bytes).hex(),
            target_file_offset=target, callback_file_offset=owner,
            callback_edge_ids=entries[owner].get('record_callback_edge_ids', [])))
    result['new_callback_entries'] = sorted({
        edge['target_file_offset'] for edge in result['possible_edges']
        if edge['status'] == 'POSSIBLE_TARGET_CFG_VERIFIED' and edge['target_file_offset'] not in initial_entries})
    for site in indirect:
        binding_id = site.get('record_callback_binding')
        if binding_id:
            site['possible_record_callback_edges'] = [e['id'] for e in result['possible_edges'] if e['binding_id'] == binding_id]
    return result


def build(root=ROOT, stage='f'):
    level = STAGES.index(stage)
    blobs, inventory, manifest = _canonical_game_bytes(root)
    catalog = read_json(root / INPUTS[1])
    census = read_json(root / INPUTS[2])
    audit = read_json(root / INPUTS[4])
    bindings = {p: sha((root / p).read_bytes()) for p in INPUTS}
    bindings['tools/code_map.py'] = sha((root / 'tools/code_map.py').read_bytes())
    bindings['tools/track_d.py'] = sha((root / 'tools/track_d.py').read_bytes())
    if catalog.get('schema_version') != 2:
        raise ValueError('schema-2 catalog required')
    for name, key in ((INPUTS[0], 'inventory_sha256'), (INPUTS[1], 'ghidra_catalog_sha256'), (INPUTS[3], 'manifest_sha256')):
        if census['inputs'][key] != bindings[name]:
            raise ValueError(f'census input hash mismatch: {name}')
    for name in INPUTS[:2]:
        if audit['inputs'][name] != bindings[name]:
            raise ValueError(f'historical census audit no longer binds {name}')
    md = _strict_decoder()
    # BTL files are outside the historical executable catalog, so the image
    # loop below cannot bind their maintained sources. Bind them separately.
    btl_units = [unit for unit in manifest['assembly_units'] if unit.get('track_e')]
    if level >= 4 and btl_units:
        from . import track_e
        battle_files = {name: track_e.for_file(name) for name in {u['file'] for u in btl_units}}
        battle_images = {name: pair.load_inputs(root)[1] for name, pair in battle_files.items()}
        for unit in btl_units:
            pair = battle_files[unit['file']]
            btl = battle_images[unit['file']]
            lo, hi = unit['start'], unit['end_exclusive']
            if (unit['file'] != pair.BTL or not 0 <= lo < hi <= len(btl)
                    or unit['length'] != hi - lo or sha(btl[lo:hi]) != unit['sha256']
                    or unit['track_e'] != {'primary_entry': lo, 'receipt_sha256': pair.EVIDENCE_HASH}):
                raise ValueError('unproved BTL source range: ' + unit['id'])
            source = root / unit['authored_source']
            source_bytes = source.read_bytes()
            source_code = '\n'.join(line.split(';', 1)[0] for line in source_bytes.decode('utf-8').splitlines())
            if re.search(r'(?i)\b(?:dc|dcb|ds)\.[bwl]\b|\b(?:incbin|include|even|cnop|align)\b', source_code):
                raise ValueError('maintained unit needs explicit typed spans before mapping: ' + unit['id'])
            strict_block(btl, lo, hi, track_e.BASE, md)
            bindings[unit['authored_source']] = sha(source_bytes)
    baseline = Counter()
    groups, instruction_keys, image_groups = set(), set(), defaultdict(list)
    images = []
    mapped_keys = set()
    priority = {'SRUN_X.P': 0, 'SRUN_M.PRG': 1, 'SRUN_A.P': 2, 'SRUN_S.PRG': 3}
    for record in sorted(catalog['files'], key=lambda x: (priority.get(x['file'], 4) if level >= 4 else 0, x['file'])):
        name = record['file']
        blob = blobs[name]
        cpu, base = cpu_base(name)
        if sha(blob) != record['input_sha256']:
            raise ValueError(f'catalog input hash mismatch: {name}')
        image_groups[sha(blob)].append(name)
        entries = {f['file_start']: dict(pc=base + f['file_start'], file_offset=f['file_start'],
            kind='function', kinds=['function'], evidence=['schema-2 Ghidra entry; strict M68000 body decode'],
            in_ghidra=True, root_status='UNREVIEWED') for f in record['functions']}
        covered = bytearray(len(blob))
        instructions = {}
        owners = {}
        coroutine = set()
        literal_roots = set()
        for function in record['functions']:
            entry = function['file_start']
            ranges = _read_ranges(function, name, entry, len(blob))
            groups.add(tuple(blob[lo:hi] for lo, hi in ranges))
            baseline['catalog_entries'] += 1
            for lo, hi in ranges:
                if any(covered[lo:hi]):
                    raise ValueError(f'overlapping exported code bodies in {name}')
                covered[lo:hi] = b'\1' * (hi - lo)
                for insn in strict_block(blob, lo, hi, base, md):
                    offset = insn.address - base
                    instructions[offset] = insn
                    owners[offset] = entry
                    instruction_keys.add((cpu, insn.address, bytes(insn.bytes)))
                    baseline['instruction_instances'] += 1
            first = instructions[entry]
            if first.mnemonic == 'movem.l' and first.op_str.startswith('(a7)+'):
                coroutine.add(entry)
            for text in function.get('switch_or_jump_table_evidence', []):
                if text.startswith('pointer_table_file_offset='):
                    offset = int(text.split('=', 1)[1], 0)
                    if 0 <= offset <= len(blob) - 4 and not offset & 1 and int.from_bytes(blob[offset:offset + 4], 'big') == base + entry:
                        literal_roots.add(entry)
                        entries[entry]['evidence'].append(f'literal runtime pointer at file+0x{offset:X}; consumer not implied')
        baseline['coroutine_entries'] += len(coroutine)
        baseline['outside_body_bytes'] += len(blob) - sum(covered)
        ordered = [instructions[k] for k in sorted(instructions)]
        move_refs, lea_refs, direct_calls, branches = defaultdict(list), defaultdict(list), defaultdict(list), defaultdict(list)
        indirect = []
        for pos, insn in enumerate(ordered):
            mnemonic = insn.mnemonic.split('.')[0]
            source_offset = insn.address - base
            if mnemonic in ('bsr', 'jsr', 'jmp') or (mnemonic.startswith('b') and mnemonic not in ('btst', 'bset', 'bclr', 'bchg')) or mnemonic.startswith('db'):
                target = file_target(insn, base)
                if mnemonic in ('jsr', 'bsr') and target is not None and 0 <= target < len(blob) and not target & 1:
                    direct_calls[target].append(source_offset)
                if target is not None and 0 <= target < len(blob) and not target & 1 and mnemonic not in ('jsr', 'bsr'):
                    branches[target].append(source_offset)
                if mnemonic in ('jsr', 'jmp') and target is None:
                    if mnemonic == 'jmp' and insn.operands[0].address_mode in (M68K_AM_PCI_INDEX_8_BIT_DISP, M68K_AM_PCI_INDEX_BASE_DISP):
                        baseline['pc_indexed_jump_tables'] += 1
                    baseline['indirect_' + mnemonic + '_sites'] += 1
                    targets, table, reason = (resolve_indirect(ordered, pos, blob, base) if level >= 2 else
                        ([], None, 'UNRESOLVED: backward slice not yet run (stage b)'))
                    indirect.append(dict(site=insn.address, file_offset=source_offset, form=insn.mnemonic + ' ' + insn.op_str,
                        targets=targets, status='RESOLVED' if targets else 'UNRESOLVED', reason=reason,
                        evidence=['strict catalog instruction'] + ([f'local bounded slice; table file range {table}'] if table else []),
                        retry_trigger=None if targets else 'Supply dominating index bounds/table base or a register/record producer trace'))
                    if table:
                        indirect[-1]['table_range'] = list(table)
                    if level >= 2:
                        indirect[-1]['backward_slice_window'] = slice_window(ordered, pos)
            operands = insn.operands
            if insn.mnemonic == 'move.l' and len(operands) == 2 and operands[0].type == M68K_OP_IMM and operands[1].type == M68K_OP_MEM:
                value = operands[0].imm
                if base <= value < base + len(blob):
                    move_refs[value - base].append(source_offset)
            if insn.mnemonic == 'lea.l' and operands[0].address_mode == M68K_AM_ABSOLUTE_DATA_LONG:
                value = operands[0].imm
                if base <= value < base + len(blob):
                    lea_refs[value - base].append(source_offset)
        baseline['unrooted_entries'] += sum(e not in direct_calls and e not in literal_roots for e in entries)
        for offset, entry in entries.items():
            entry['baseline_no_call_or_literal_pointer'] = offset not in direct_calls and offset not in literal_roots
            entry['starts_with_movem_stack_pop'] = offset in coroutine
        for label, refs in (('move', move_refs), ('lea', lea_refs)):
            baseline[label + ('_pointer_targets' if label == 'move' else '_targets')] += len(refs)
            for target in refs:
                cls = target_class(target, entries, instructions, covered)
                baseline[label + {'function': '_entry_hits', 'instruction_start': '_mid_body_hits', 'outside_body': '_outside_hits', 'instruction_interior': '_interior_hits'}[cls]] += 1

        def add_entry(offset, kind, evidence):
            if offset not in instructions:
                return False
            if offset not in entries:
                entries[offset] = dict(pc=base + offset, file_offset=offset, kind=kind, kinds=[kind],
                    evidence=[], in_ghidra=False, root_status='SUPPORTED_STATIC')
            entry = entries[offset]
            entry['root_status'] = 'SUPPORTED_STATIC'
            entry.pop('unresolved_reason', None)
            entry.pop('retry_trigger', None)
            if kind not in entry['kinds']:
                entry['kinds'].append(kind)
            if evidence not in entry['evidence']:
                entry['evidence'].append(evidence)
            return True

        pointers = []
        for form, refs in (('move_immediate', move_refs), ('lea_absolute', lea_refs)):
            for target, sites in sorted(refs.items()):
                cls = target_class(target, {f['file_start'] for f in record['functions']}, instructions, covered)
                status = 'CODE' if target in instructions else 'UNRESOLVED'
                reason = None if status == 'CODE' else ('Target is inside an instruction; execution entry unsupported' if covered[target] else
                    'Outside exported code: pointer/address value alone does not distinguish data from executable code')
                pointers.append(dict(pc=base + target, file_offset=target, form=form, sites=[base + o for o in sites],
                    baseline_class=cls, classification=status, reason=reason,
                    retry_trigger=None if not reason else 'Provide decoded control-use/CFG or a typed resource producer for this target'))
                if level >= 1 and form == 'move_immediate' and cls == 'instruction_start':
                    add_entry(target, 'resume_point', f'literal code-PC store at {sites}; resume role is inference; target is a strict instruction start')
        if level >= 2:
            for site in indirect:
                for target in site['targets']:
                    if not add_entry(target - base, 'indirect_target', f'bounded static target from {site["site"]:#x}'):
                        site['status'] = 'UNRESOLVED'
                        site['reason'] = 'Expression resolved, but target is not a catalog instruction start; independent CFG required'
        if level >= 3:
            for target, sites in branches.items():
                if target in instructions and any(owners.get(target) != owners.get(source) for source in sites):
                    add_entry(target, 'branch_in', f'decoded branch from other catalog body: {sites}')
            for entry in entries.values():
                offset = entry['file_offset']
                roots = []
                if offset in direct_calls:
                    roots.append(f'decoded calls at file offsets {direct_calls[offset]}')
                if offset in literal_roots:
                    roots.append('catalog literal pointer root (consumer still requires review)')
                if offset in branches:
                    roots.append(f'decoded incoming branch(es) {branches[offset]}')
                if 'resume_point' in entry['kinds']:
                    roots.append('code-PC store; coroutine role is inference')
                entry['evidence'].extend(roots)
                entry['root_status'] = 'SUPPORTED_STATIC' if roots else 'UNSUPPORTED'
                if not roots:
                    entry['unresolved_reason'] = 'No decoded call, validated literal pointer, incoming branch, or resume store in the catalog evidence'
                    entry['retry_trigger'] = 'Add a bounded indirect target, caller outside catalog, or image-attributed execution trace'
        kinds = ['code' if flag else 'unknown' for flag in covered]
        reasons = ['schema-2 exact body range; strict M68000 decode' if flag else
                   'UNRESOLVED: residual bytes have no verified code/data type; require control use or typed resource evidence' for flag in covered]
        conflicts = []
        record_callbacks = None
        if level >= 4:
            # Accepted instruction-only assembly units provide independent byte-
            # exact entry/range evidence where the Ghidra model is incomplete.
            for unit in manifest['assembly_units']:
                if unit['file'] != name:
                    continue
                source = root / unit['authored_source']
                source_text = source.read_text(encoding='utf-8')
                bindings[unit['authored_source']] = sha(source.read_bytes())
                source_code = '\n'.join(line.split(';', 1)[0] for line in source_text.splitlines())
                if 'ranges' in unit:
                    validate_track_d_source(source_text)
                elif re.search(r'(?i)\b(?:dc|dcb|ds)\.[bwl]\b|\b(?:incbin|include|even|cnop|align)\b', source_code):
                    raise ValueError('maintained unit needs explicit typed spans before mapping: ' + unit['id'])
                if 'ranges' in unit:
                    unit_ranges = check_track_d_hashes(unit, blob)
                    if not unit.get('track_c2') and any(not all(covered[lo:hi]) for lo, hi in unit_ranges):
                        raise ValueError('Track D range is not independently mapped code: ' + unit['id'])
                else:
                    unit_ranges = [(unit['start'], unit['end_exclusive'])]
                    if sha(blob[unit['start']:unit['end_exclusive']]) != unit['sha256']:
                        raise ValueError('maintained canonical range hash mismatch: ' + unit['id'])
                for lo, hi in unit_ranges:
                    for insn in strict_block(blob, lo, hi, base, md):
                        instructions.setdefault(insn.address - base, insn)
                        owners.setdefault(insn.address - base, unit.get('primary_entry', unit['start']))
                    for offset in range(lo, hi):
                        kinds[offset], reasons[offset] = 'code', 'byte-exact maintained instruction-only unit: ' + unit['id']
                add_entry(unit.get('primary_entry', unit['start']), 'function', 'byte-exact maintained unit entry: ' + unit['id'])
            pilot = manifest['pilot']
            if name == pilot['file']:
                if sha(blob[pilot['start']:pilot['end_exclusive']]) != pilot['sha256']:
                    raise ValueError('pilot range hash mismatch')
                bindings[pilot['authored_source']] = sha((root / pilot['authored_source']).read_bytes())
                for span in pilot['spans']:
                    lo, hi = span['start'], span['end_exclusive']
                    kind = ('code' if span['kind'].startswith('code') else
                            'pointer_table' if span['kind'] == 'relocated_pointer_table' else 'data')
                    if kind == 'code':
                        for insn in strict_block(blob, lo, hi, base, md):
                            instructions.setdefault(insn.address - base, insn)
                            owners.setdefault(insn.address - base, lo)
                        if span['kind'] == 'code_local_clear_routine':
                            add_entry(lo, 'function', 'reviewed pilot local clear routine entry')
                    for offset in range(lo, hi):
                        kinds[offset], reasons[offset] = kind, 'manifest reviewed pilot typed span: ' + span['kind']
                add_entry(pilot['start'], 'function', 'manifest pilot entry and byte-exact typed source')
            # The copy stub is independently identified by its terminal absolute
            # JMP to FF002A and strict decode of all 42 bytes. This does not prove
            # the pre-copy source alias, which belongs to the loader map.
            if base == 0xff0000 and blob[36:42] == bytes.fromhex('4ef900ff002a'):
                stub = strict_block(blob, 0, 42, base, md)
                for offset in range(42):
                    kinds[offset], reasons[offset] = 'code', 'verified 42-byte self-copy stub; initial source alias unresolved'
                for insn in stub:
                    instructions.setdefault(insn.address - base, insn)
                add_entry(42, 'overlay_entry', 'copy stub terminal JMP to FF002A; final overlay base documented in LAYOUT.md')
                size_offset = file_target(stub[0], base)
                if size_offset is not None and 0 <= size_offset <= len(blob) - 8:
                    size_insns = list(md.disasm(blob[size_offset:size_offset + 8], base + size_offset))
                    if (len(size_insns) == 2 and size_insns[0].mnemonic == 'move.l'
                            and size_insns[0].operands[0].type == M68K_OP_IMM
                            and size_insns[0].op_str.endswith(', d0') and size_insns[1].mnemonic == 'rts'
                            and sum(i.size for i in size_insns) == 8
                            and 0 < size_insns[0].operands[0].imm <= len(blob)):
                        for insn in size_insns:
                            instructions.setdefault(insn.address - base, insn)
                            owners.setdefault(insn.address - base, size_offset)
                        for offset in range(size_offset, size_offset + 8):
                            kinds[offset], reasons[offset] = 'code', 'copy stub BRA/JSR target verified as MOVE.L #copy_length,D0; RTS'
                        add_entry(size_offset, 'function', 'verified copy-length routine targeted by both header BRA and JSR')
            # Exact null-terminated names from the actual ISO inventory, outside code.
            iso_names = {x['filename'] for x in read_json(root / INPUTS[0])['files']}
            for match in re.finditer(rb'[A-Z0-9_][A-Z0-9_.; -]{5,63}\x00', blob):
                text = match.group()[:-1].decode('ascii')
                if text in iso_names and not any(covered[match.start():match.end()]):
                    for offset in range(match.start(), match.end()):
                        kinds[offset], reasons[offset] = 'data', 'exact null-terminated ISO filename; filename-table role is inference'
            # Recover the Sub filename table using its actual stride-eight
            # consumer, not a printable-byte heuristic. Type only exact names.
            if name == 'SRUN_S.PRG':
                rows = sorted(instructions.values(), key=lambda i: i.address)
                for pos in range(1, len(rows) - 3):
                    insn = rows[pos]
                    prev, after, call = rows[pos - 1], rows[pos + 1], rows[pos + 3]
                    if (insn.mnemonic == 'lea.l' and insn.operands[0].address_mode == M68K_AM_ABSOLUTE_DATA_LONG
                            and insn.op_str.endswith(', a0') and prev.mnemonic == 'lsl.w'
                            and prev.operands[0].type == M68K_OP_IMM and prev.operands[0].imm == 3
                            and prev.address + prev.size == insn.address and after.mnemonic == 'adda.w'
                            and after.op_str == 'd0, a0' and call.mnemonic == 'jsr'
                            and file_target(call, base) == 0x5f3a - base):
                        table = insn.operands[0].imm - base
                        if not 0 <= table < len(blob):
                            continue
                        for lo in range(table, len(blob) - 7, 8):
                            cell = blob[lo:lo + 8]
                            try:
                                text = cell.rstrip(b'\x00 ').decode('ascii')
                            except UnicodeDecodeError:
                                continue
                            if text in iso_names and all(k == 'unknown' for k in kinds[lo:lo + 8]):
                                for offset in range(lo, lo + 8):
                                    kinds[offset], reasons[offset] = 'data', f'stride-eight table consumer {insn.address:#x}; exact ISO filename slot {text}'
            for site in indirect:
                if site.get('table_range'):
                    lo, hi = site['table_range']
                    if not any(covered[lo:hi]):
                        for offset in range(lo, hi):
                            kinds[offset], reasons[offset] = 'pointer_table', f'bounded table consumed by indirect site {site["site"]:#x}'
            # Typed manual data overrides a speculative catalog decode. Preserve
            # the discrepancy as evidence rather than exporting data as PCs.
            conflicts = [off for off, insn in instructions.items()
                         if any(k != 'code' for k in kinds[off:off + insn.size])]
            for off in conflicts:
                instructions.pop(off)
                if off in entries:
                    entries[off].update(root_status='UNRESOLVED', exportable=False,
                        unresolved_reason='Catalog/source entry conflicts with reviewed typed data',
                        retry_trigger='Reconcile exact body/typed data boundary before exporting this PC')
            # Include trace-observed JMPs in the unresolved site inventory.
            if level >= 6 and name == 'COM_11.P' and (root / 'reference/track_f_evidence.json').is_file():
                from . import track_f
                track_f.map_entries(root, blob, instructions, kinds, reasons, owners, add_entry, md)
            if level >= 6 and name == 'COM_10.P' and (root / 'reference/scenario_one_evidence.json').is_file():
                from . import scenario_one
                scenario_one.map_entries(root, blob, instructions, kinds, reasons, owners, add_entry, md)
            # Re-enumerate after source reconciliation: the baseline site counts
            # deliberately excluded instructions outside exported bodies.
            expanded = [instructions[o] for o in sorted(instructions)]
            indirect = []
            for pos, insn in enumerate(expanded):
                if insn.mnemonic.split('.')[0] not in ('jmp', 'jsr') or file_target(insn, base) is not None:
                    continue
                targets, table, reason = resolve_indirect(expanded, pos, blob, base)
                if targets and any(target - base not in instructions for target in targets):
                    reason = 'UNRESOLVED: expression is bounded but at least one target lacks a verified instruction boundary'
                site = dict(site=insn.address, file_offset=insn.address - base,
                    form=insn.mnemonic + ' ' + insn.op_str, targets=targets,
                    status='RESOLVED' if targets and reason is None else 'UNRESOLVED', reason=reason,
                    evidence=['strict mapped instruction after maintained-source/typed-data reconciliation'],
                    backward_slice_window=slice_window(expanded, pos),
                    retry_trigger=None if targets and reason is None else 'Supply dominating index bounds/table base, verified target CFG, or a register/record producer trace')
                if table:
                    site['table_range'] = list(table)
                    lo, hi = table
                    if all(k == 'unknown' for k in kinds[lo:hi]):
                        for offset in range(lo, hi):
                            kinds[offset], reasons[offset] = 'pointer_table', f'bounded table consumed at {insn.address:#x}'
                indirect.append(site)
                if site['status'] == 'RESOLVED':
                    for target in targets:
                        add_entry(target - base, 'indirect_target', f'bounded static target from {insn.address:#x}')
            record_callbacks = resolve_record_callbacks(
                name, blob, record['input_sha256'], base, instructions, owners,
                kinds, reasons, entries, indirect, md, add_entry)
            # Bind each reviewed pointer-table slot to its known instruction
            # target, without pretending that an index domain has been proven.
            if name == pilot['file']:
                for span in pilot['spans']:
                    if span['kind'] == 'relocated_pointer_table':
                        for slot in range(span['start'], span['end_exclusive'], 4):
                            target = int.from_bytes(blob[slot:slot + 4], 'big') - base
                            add_entry(target, 'table_target', f'reviewed pilot runtime-pointer slot file+0x{slot:X}')
            for offset, insn in sorted(instructions.items()):
                mnemonic = insn.mnemonic.split('.')[0]
                if mnemonic not in ('bsr', 'jsr', 'jmp') and not mnemonic.startswith(('b', 'db')):
                    continue
                if mnemonic in ('btst', 'bset', 'bclr', 'bchg'):
                    continue
                target = file_target(insn, base)
                if target is None or not 0 <= target < len(blob) or target & 1:
                    continue
                refs = direct_calls if mnemonic in ('bsr', 'jsr') else branches
                if offset not in refs[target]:
                    refs[target].append(offset)
                if (refs is branches and target in instructions
                        and owners.get(target) != owners.get(offset)):
                    add_entry(target, 'branch_in', f'decoded incoming branch from another unit at file+0x{offset:X}')
            for entry in entries.values():
                offset = entry['file_offset']
                if entry['root_status'] == 'UNSUPPORTED' and (offset in direct_calls or offset in branches):
                    entry.update(root_status='SUPPORTED_STATIC')
                    entry['evidence'].append('incoming control flow from additional byte-exact maintained code')
                    entry.pop('unresolved_reason', None)
                    entry.pop('retry_trigger', None)
        regions = partitions(kinds, reasons)
        for region in regions:
            if region['kind'] == 'unknown':
                region['status'] = 'UNRESOLVED'
                region['retry_trigger'] = 'Bind this exact range to decoded control flow, a typed resource/table consumer, or image-attributed runtime PCs'
        if level >= 4:
            for pointer in pointers:
                target = pointer['file_offset']
                if kinds[target] in ('data', 'pointer_table'):
                    pointer['classification'] = kinds[target].upper()
                    pointer['reason'] = None
                    pointer['retry_trigger'] = None
                elif target in instructions:
                    pointer['classification'] = 'CODE'
                    pointer['reason'] = None
                    pointer['retry_trigger'] = None
                    if pointer['form'] == 'move_immediate' and pointer['baseline_class'] == 'outside_body':
                        add_entry(target, 'resume_point', 'literal stored PC now supported by maintained-source instruction boundary')
        mapped_keys.update((cpu, base + off, bytes(insn.bytes)) for off, insn in instructions.items())
        unresolved_direct = []
        for role, refs in (('call', direct_calls), ('branch', branches)):
            for target, sites in sorted(refs.items()):
                if target not in instructions:
                    unresolved_direct.append(dict(pc=base + target, role=role, sites=sorted(set(base + o for o in sites)),
                        status='UNRESOLVED', reason='Decoded control transfer does not land on a verified instruction boundary after typed-source reconciliation',
                        retry_trigger='Reconcile the target CFG/code-data boundary with canonical bytes before adding an executable entry'))
        external_sites = []
        for offset, insn in sorted(instructions.items()):
            mnemonic = insn.mnemonic.split('.')[0]
            if mnemonic not in ('bsr', 'jsr', 'jmp') and not mnemonic.startswith(('b', 'db')):
                continue
            if mnemonic in ('btst', 'bset', 'bclr', 'bchg'):
                continue
            target = file_target(insn, base)
            if target is not None and not 0 <= target < len(blob):
                external_sites.append(dict(site=base + offset, target_pc=(base + target) & 0xffffff,
                    form=insn.mnemonic + ' ' + insn.op_str, status='UNRESOLVED_EXTERNAL_IMAGE',
                    reason='Direct target is outside this program image; BIOS/boot/other-image association is not implied',
                    retry_trigger='Bind the target CPU/address to an owned BIOS/boot/load image in the recompiler recipe'))
        # Keep the historical map counters unchanged.  Track D is additional
        # evidence: exact catalog ranges, mapped entries, and resolved edges.
        track_d_bodies, track_d_rejected = [], Counter()
        if level >= 4:
            from .track_d import matched_entries
            gap_entries = matched_entries(manifest, name)
            mapped_entries = sorted(entries)
            incoming_targets = sorted(set(direct_calls) | set(branches))
            known_starts = {offset for offset in instructions if kinds[offset] == 'code'}
            for function in record['functions']:
                primary = function['file_start']
                body_ranges = _read_ranges(function, name, primary, len(blob))
                inside = []
                for lo, hi in body_ranges:
                    inside.extend(mapped_entries[bisect_left(mapped_entries, lo):bisect_left(mapped_entries, hi)])
                    for target in incoming_targets[bisect_left(incoming_targets, lo):bisect_left(incoming_targets, hi)]:
                        if target in known_starts and any(
                                not any(a <= source < b for a, b in body_ranges)
                                for source in direct_calls.get(target, []) + branches.get(target, [])):
                            inside.append(target)
                body_entries = sorted(set(inside) | {primary})
                if len(body_ranges) == 1 and len(body_entries) == 1:
                    continue
                try:
                    edges = inspect_body(blob, body_ranges, body_entries, base, known_starts,
                                         instructions=instructions, code_kinds=kinds, gap_entries=gap_entries)
                except ValueError as exc:
                    track_d_rejected[str(exc).split(' at 0x')[0].split(' 0x')[0]] += 1
                    continue
                entry_evidence = []
                for target in body_entries:
                    incoming = []
                    for role, refs in (('call', direct_calls), ('branch', branches)):
                        incoming.extend(dict(kind=role, source=source) for source in refs.get(target, [])
                                        if not any(a <= source < b for a, b in body_ranges))
                    mapped = entries.get(target, {})
                    entry_evidence.append(dict(offset=target, primary=target == primary,
                        kinds=mapped.get('kinds', []), evidence=mapped.get('evidence', []),
                        incoming=sorted(incoming, key=lambda x: (x['source'], x['kind'])),
                        callback_edge_ids=mapped.get('record_callback_edge_ids', [])))
                track_d_bodies.append(dict(primary_entry=primary,
                    ranges=[dict(start=a, end_exclusive=b, sha256=track_d_digest(blob[a:b])) for a, b in body_ranges],
                    length=sum(b - a for a, b in body_ranges),
                    sha256=track_d_digest(b''.join(blob[a:b] for a, b in body_ranges)),
                    image_sha256=sha(blob), entries=entry_evidence, cross_range_edges=edges,
                    status='COMPLETE_STATIC_CFG; provenance requires review'))
            by_primary = {body['primary_entry']: body for body in track_d_bodies}
            for unit in manifest['assembly_units']:
                if unit['file'] != name or 'ranges' not in unit or unit.get('track_c2'):
                    continue
                body = by_primary.get(unit['primary_entry'])
                if (body is None or body['ranges'] != unit['ranges'] or body['sha256'] != unit['sha256'] or
                        [entry['offset'] for entry in body['entries']] != unit['entries'] or
                        body['cross_range_edges'] != unit['cross_range_edges']):
                    raise ValueError('Track D manifest disagrees with independently mapped CFG: ' + unit['id'])
        image = dict(file=name, cpu=cpu, load_base=base, sha256=sha(blob), length=len(blob),
            mapping_evidence=['LAYOUT.md: copy stub to FF0000' if base == 0xff0000 else 'LAYOUT.md: Sub-CPU PRG load at 010000'],
            entries=sorted(entries.values(), key=lambda e: e['pc']), regions=regions,
            catalog_instruction_offsets_reclassified_by_typed_source=conflicts,
            indirect_sites=indirect, pointer_targets=pointers,
            unresolved_direct_targets=unresolved_direct, external_control_sites=external_sites,
            instruction_starts=sorted(base + o for o in instructions),
            unsupported_entries=sum(e['root_status'] == 'UNSUPPORTED' for e in entries.values()),
            residual_unknown_bytes=kinds.count('unknown'),
            **({'track_d_bodies': track_d_bodies, 'track_d_rejected': dict(sorted(track_d_rejected.items()))} if level >= 4 else {}),
            **({'record_callback_resolution': record_callbacks} if record_callbacks is not None else {}),
            review_order={'SRUN_X.P': 0, 'SRUN_M.PRG': 1, 'SRUN_A.P': 2, 'SRUN_S.PRG': 3}.get(name, 4))
        callback_units = [unit for unit in manifest['assembly_units']
                          if unit['file'] == name and unit.get('track_c2')]
        if callback_units and level >= 4:
            from .build_function_queue import TrackC2Image, validate_track_c2_unit
            callback_context = TrackC2Image(image, blob, record, manifest)
            for unit in callback_units:
                validate_track_c2_unit(unit, callback_context)
        images.append(image)
    baseline.update(exact_distinct_bodies=len(groups), distinct_instruction_keys=len(instruction_keys), distinct_game_images=len(image_groups))
    for key in EXPECTED:
        baseline.setdefault(key, 0)
    differences = {key: dict(expected=value, measured=baseline[key]) for key, value in EXPECTED.items() if baseline[key] != value}
    if differences:
        raise ValueError('MEASURED BASELINE DIFFERENCE: ' + json.dumps(differences, sort_keys=True))
    result = dict(schema_version=1, stage=stage, status='PARTIAL_MAP_WITH_EXPLICIT_UNRESOLVED_ITEMS',
        inputs=bindings, historical_audit_limit='Historical audit binds the catalog/inventory; its historical manifest is not substituted for the current manifest',
        baseline=dict(baseline), baseline_expected=EXPECTED, images=images,
        mapped_distinct_instruction_keys=len(mapped_keys),
        byte_identical_game_images=sorted((v for v in image_groups.values() if len(v) > 1), key=lambda v: v[0]),
        limitations=['Structural decoding is not runtime reachability or ownership proof',
            'Resume-point role inferred from stored code PC; all promoted targets are known instruction starts',
            'Residual bytes and unresolved tables are never guessed to be code/data',
            'Instruction-key deduplication does not merge image identity or mutable overlay state',
            'Entry lists are partial discovery inputs, not a complete or N64-memory-qualified recompiler recipe'])
    if level >= 5:
        result['vendor_mapping'] = map_vendor(root, bindings)
        result['images'].extend(result['vendor_mapping']['images'])
        area = read_json(root / 'reference/inventory.json')['system_area']
        lock = read_json(root / 'config/genesis_plus_gx.lock.json')
        result['boot_and_bios'] = dict(system_area_header_evidence=area,
            owned_bios=recorded_bios_vectors(root, lock, bindings),
            status='UNRESOLVED_OWNED_RECIPE_MAPPING',
            reason='IP/SP header tuples alone do not prove runtime entry aliases/security conventions; BIOS/IP/SP generation remains the owned-input recipe scope',
            retry_trigger='Bind the title-specific BIOS/IP/SP loader and vector derivations to canonical bytes; do not substitute raw disc offsets for PCs')
        bindings['config/genesis_plus_gx.lock.json'] = sha((root / 'config/genesis_plus_gx.lock.json').read_bytes())
    if level >= 4:
        result['overlay_layout_families'] = layout_families(blobs, md)
    if level >= 6:
        result['trace_coverage'] = map_traces(root, images, bindings)
        observed = {(row['cpu'], row['pc'], bytes.fromhex(row['instruction_bytes']))
                    for row in result['trace_coverage'].get('observed_keys', [])}
        mapped_keys.update(observed)
        result['mapped_distinct_instruction_keys'] = len(mapped_keys)
        result['trace_coverage']['observed_catalog_instruction_keys'] = len(observed & instruction_keys)
        result['trace_coverage']['newly_observed_instruction_keys'] = len(observed - instruction_keys)
        result['trace_coverage']['catalog_key_coverage_fraction'] = len(observed & instruction_keys) / len(instruction_keys)
        if (root / 'reference/track_e_evidence.json').is_file():
            from . import scenario_one, track_e
            for path in ('tools/scenario_one.py', scenario_one.EVIDENCE):
                bindings[path] = sha((root / path).read_bytes())
            second = next(image for image in images if image['file'] == scenario_one.COM)
            record = next(item for item in catalog['files'] if item['file'] == scenario_one.COM)
            result['scenario_one'] = scenario_one.build_map(root, second, record, manifest)
            sites = {site['file_offset']: site for site in second['indirect_sites']}
            for edge in result['scenario_one']['observed_edges']:
                sites[edge['site']].setdefault('track_f_contextual_edges', []).append(edge)
            com_image = next(image for image in images if image['file'] == track_e.COM)
            com_catalog = next(record for record in catalog['files'] if record['file'] == track_e.COM)
            bindings['tools/track_e.py'] = sha((root / 'tools/track_e.py').read_bytes())
            bindings['tools/verify_boot_trace.py'] = sha((root / 'tools/verify_boot_trace.py').read_bytes())
            bindings[track_e.EVIDENCE] = sha((root / track_e.EVIDENCE).read_bytes())
            result['track_e'] = track_e.build_map(root, com_image, com_catalog, manifest)
            from . import track_f
            for path in ('tools/track_f.py', track_f.EVIDENCE):
                bindings[path] = sha((root / path).read_bytes())
            result['track_f'] = track_f.build_map(root, com_image, com_catalog)
            by_site = {site['file_offset']: site for site in com_image['indirect_sites']}
            for edge in result['track_f']['edges']:
                by_site[edge['site']].setdefault('track_f_contextual_edges', []).append(edge)
            from . import combat_trace
            for path in ('tools/combat_trace.py', combat_trace.PROOF):
                bindings[path] = sha((root / path).read_bytes())
            com, btl, _, _ = track_f.load_inputs(root)
            proof = json.loads((root / combat_trace.PROOF).read_bytes())
            calls = combat_trace.resolve(com_image['file'], com, btl, proof)
            starts = set(com_image['instruction_starts'])
            if any(com_image['load_base'] + e['target'] not in starts for e in calls):
                raise ValueError('unmapped combat resume')
            result['combat'] = dict(file=com_image['file'], receipt_sha256=combat_trace.BOOT,
                                    edges=calls, visits_401e=proof['visits_401e'],
                                    scope='Observed COM_11 scheduler calls only')
            by_site[0x3bb6]['combat_contextual_edges'] = calls
            from . import victory_trace
            for path in ('tools/victory_trace.py', victory_trace.PROOF):
                bindings[path] = sha((root / path).read_bytes())
            victory = json.loads((root / victory_trace.PROOF).read_bytes())
            transfers = victory_trace.resolve(com_image['file'], com, btl, victory)
            for edge in transfers:
                if com_image['load_base'] + edge['target'] not in starts:
                    raise ValueError('unmapped victory destination')
                by_site[edge['site']].setdefault('victory_contextual_edges', []).append(edge)
            result['victory'] = dict(file=com_image['file'], receipt_sha256=victory_trace.BOOT,
                                     edges=transfers, resumes=victory['resumes'],
                                     scope='Observed COM_11 transfers only through frame 159000')
            for edge in result['track_e']['edges']:
                by_site[edge['site']].setdefault('track_e_contextual_edges', []).append(edge)
    result['summary'] = summarize(result)
    return result


def layout_families(blobs, md):
    groups = defaultdict(list)
    for name, blob in sorted(blobs.items()):
        if not name.startswith('COM_'):
            continue
        first = next(md.disasm(blob[:12], 0xff0000, count=1))
        target = file_target(first, 0xff0000)
        groups[target].append(name)
    rows = []
    for offset, names in sorted(groups.items()):
        rep = names[0]
        diffs = []
        for name in names:
            left, right = blobs[rep], blobs[name]
            changed = [i for i in range(max(len(left), len(right)))
                       if i >= len(left) or i >= len(right) or left[i] != right[i]]
            spans = []
            for i in changed:
                if spans and spans[-1][1] == i:
                    spans[-1][1] += 1
                else:
                    spans.append([i, i + 1])
            diffs.append(dict(file=name, differing_bytes=len(changed), differing_ranges=spans,
                limit='Byte differences are measured; common layout does not prove shared runtime state or code/data type'))
        rows.append(dict(size_routine_file_offset=offset, representative=rep, files=names,
            evidence='initial BRA.W target identifies size-routine layout family; role inferred from documented copy header',
            per_overlay_differences=diffs))
    return rows


def vendor_cfg(blob, roots):
    """Structural, neutral-coordinate CFG evidence; no runtime address guessed."""
    md = _strict_decoder()
    pending = list(roots)
    seen = {}
    occupied = {}
    open_edges = []
    while pending:
        offset = pending.pop()
        while offset not in seen and 0 <= offset < len(blob) and not offset & 1:
            if offset in occupied:
                open_edges.append(dict(file_offset=offset, reason='UNRESOLVED: entry is inside another neutral-coordinate instruction'))
                break
            insn = next(md.disasm(blob[offset:offset + 12], offset, count=1), None)
            if not insn or insn.mnemonic == 'dc.w' or offset + insn.size > len(blob):
                open_edges.append(dict(file_offset=offset, reason='UNRESOLVED: strict decoder cannot continue this catalog-rooted path'))
                break
            if any(n in occupied for n in range(offset, offset + insn.size)):
                open_edges.append(dict(file_offset=offset, reason='UNRESOLVED: overlapping neutral-coordinate decodes need boundary review'))
                break
            seen[offset] = insn
            for n in range(offset, offset + insn.size):
                occupied[n] = offset
            mnemonic = insn.mnemonic.split('.')[0]
            target = direct_target(insn, None)
            if mnemonic in ('jmp', 'jsr', 'bsr') or mnemonic.startswith(('b', 'db')):
                if mnemonic not in ('btst', 'bset', 'bclr', 'bchg'):
                    if target is not None and 0 <= target < len(blob) and not target & 1:
                        pending.append(target)
                    elif mnemonic in ('jmp', 'jsr'):
                        absolute = insn.operands[0].address_mode in (16, 17)
                        open_edges.append(dict(file_offset=offset, form=insn.mnemonic + ' ' + insn.op_str,
                            edge_kind='external_absolute' if absolute else 'indirect',
                            site=None, targets=[], evidence=['strict neutral-coordinate CFG; runtime PC cannot be assigned'],
                            status='UNRESOLVED', reason='Runtime CPU/base or indirect register producer not established',
                            retry_trigger='Bind loader/runtime base, then resolve this transfer with actual address semantics'))
            if mnemonic in ('rts', 'rte', 'rtr', 'jmp', 'bra', 'stop'):
                break
            offset += insn.size
    return seen, open_edges


def map_vendor(root, bindings):
    """Vendor catalog coordinates remain file offsets until a load base is proven."""
    path = 'reference/ghidra_vendor_comparison.json'
    report = read_json(root / path)
    bindings[path] = sha((root / path).read_bytes())
    inv = {x['filename']: x for x in read_json(root / INPUTS[0])['files']}
    images = []
    for record in report['vendor_function_maps']:
        name = record['file']
        blob = (root / 'extracted/full/files' / name).read_bytes()
        if sha(blob) != inv[name]['sha256'] or len(blob) != inv[name]['length']:
            raise ValueError(f'vendor input hash mismatch: {name}')
        if record['input_sha256'] != sha(blob):
            raise ValueError(f'vendor catalog hash mismatch: {name}')
        entries = [dict(pc=None, file_offset=f['entry_file_offset'], kind='function', kinds=['function'],
            in_ghidra=True, root_status='UNRESOLVED',
            evidence=['comparison-only Ghidra vendor entry in neutral file-offset coordinates'],
            unresolved_reason='Runtime CPU/load base and exact disjoint body ranges are not established',
            retry_trigger='Bind a loader copy destination or a byte-exact runtime snapshot with known CPU/address base') for f in record['functions']]
        decoded, open_edges = vendor_cfg(blob, [f['entry_file_offset'] for f in record['functions']])
        known_entries = {e['file_offset'] for e in entries}
        for offset, insn in sorted(decoded.items()):
            if insn.mnemonic.split('.')[0] != 'bsr':
                continue
            target = direct_target(insn, None)
            if target in decoded and target not in known_entries:
                entries.append(dict(pc=None, file_offset=target, kind='function', kinds=['function'], in_ghidra=False,
                    root_status='UNRESOLVED', evidence=[f'strict decoded relative BSR at file+0x{offset:X}'],
                    unresolved_reason='Static call target supported in file coordinates; runtime CPU/load base unresolved',
                    retry_trigger='Bind loader copy or executed PC to this image before exporting runtime addresses'))
                known_entries.add(target)
        entries.sort(key=lambda e: e['file_offset'])
        kinds = ['unknown'] * len(blob)
        reasons = ['UNRESOLVED: no catalog-rooted structural CFG reaches these bytes; require loader/resource evidence'] * len(blob)
        for offset, insn in decoded.items():
            for n in range(offset, offset + insn.size):
                kinds[n], reasons[n] = 'code', 'INFERENCE: strict neutral-coordinate CFG from comparison-only catalog entry; runtime mapping unresolved'
        reason = 'UNRESOLVED: runtime CPU/load base requires executed-PC or loader-destination evidence; neutral coordinates are not a runtime base'
        images.append(dict(file=name, cpu='UNRESOLVED', load_base=None, sha256=sha(blob), length=len(blob),
            entries=entries, regions=partitions(kinds, reasons),
            indirect_sites=[e for e in open_edges if e.get('edge_kind') == 'indirect'], pointer_targets=[], instruction_starts=[],
            neutral_instruction_file_offsets=sorted(decoded), unresolved_cfg_edges=open_edges,
            residual_unknown_bytes=kinds.count('unknown'),
            authoring_policy='NEVER_AUTHOR; read-only mapping required', mapping_evidence=[reason],
            indirect_mapping_status='UNRESOLVED: exact code extents/load map must precede enumeration', review_order=5))
    evidence_path = root / 'reference/code_map_vendor_evidence.json'
    load_evidence = None
    if evidence_path.exists():
        bindings['reference/code_map_vendor_evidence.json'] = sha(evidence_path.read_bytes())
        load_evidence = read_json(evidence_path)
        vendor_hashes = {im['file']: im['sha256'] for im in images}
        for observation in load_evidence['observations']:
            if observation['module_sha256'] != vendor_hashes[observation['file']]:
                raise ValueError('vendor residency evidence belongs to another module')
    return dict(status='UNRESOLVED_RUNTIME_BASES', images=images, residency_evidence=load_evidence,
        retry_trigger='Trace MSCDM/MSCDS loader copy source/destination and bind complete captured bytes to the inventory hash')


def map_traces(root, images, bindings):
    path = 'reference/code_map_trace_evidence.json'
    if not (root / path).is_file():
        return dict(status='UNRESOLVED', reason='No validated, image-attributed pinned GX evidence snapshot imported',
            retry_trigger='Import byte-checked normal-boot/scripted-input GX capture with receipt/core/hook/media bindings',
            distinct_observed_instruction_keys=0, known_instruction_key_denominator=72543)
    frozen = read_json(root / path)
    bindings[path] = sha((root / path).read_bytes())
    manifest = read_json(root / 'reference/manifest.json')
    if frozen['canonical_iso_sha256'] != next(f['sha256'] for f in manifest['files'] if f['role'] == 'track_1_data'):
        raise ValueError('trace snapshot belongs to another canonical ISO')
    lock_path = root / 'config/genesis_plus_gx.lock.json'
    if frozen['pinned_lock_sha256'] != sha(lock_path.read_bytes()):
        raise ValueError('trace snapshot does not match the pinned GX lock')
    bindings['config/genesis_plus_gx.lock.json'] = sha(lock_path.read_bytes())
    helper = root / 'tools/code_map_runtime.py'
    if frozen['importer_sha256'] != sha(helper.read_bytes()):
        raise ValueError('trace snapshot importer changed; revalidate local captures')
    bindings['tools/code_map_runtime.py'] = sha(helper.read_bytes())
    by_file = {im['file']: im for im in images}
    observed = set()
    for capture in frozen['captures']:
        image = by_file[capture['file']]
        if capture['image_sha256'] != image['sha256']:
            raise ValueError('trace image identity mismatch')
        blob = (root / 'extracted/full/files' / image['file']).read_bytes()
        guest_entries = {e['pc']: e for e in image['entries']}
        for pc, instruction_hex in capture['instructions']:
            off = pc - image['load_base']
            raw = bytes.fromhex(instruction_hex)
            if not 0 <= off <= len(blob) - len(raw) or blob[off:off + len(raw)] != raw:
                raise ValueError('trace instruction byte mismatch')
            observed.add((image['cpu'], pc, raw.hex()))
            evidence = 'positive pinned GX execution evidence: ' + capture['receipt_sha256']
            if pc not in guest_entries and pc in capture.get('entry_pcs', []):
                entry = dict(pc=pc, file_offset=off, kind='overlay_entry', kinds=['overlay_entry'],
                    evidence=[], in_ghidra=False, root_status='SUPPORTED_STATIC_AND_TRACE')
                image['entries'].append(entry)
                guest_entries[pc] = entry
            if pc in guest_entries:
                entry = guest_entries[pc]
                if evidence not in entry['evidence']:
                    entry['evidence'].append(evidence)
                entry['root_status'] = 'SUPPORTED_STATIC_AND_TRACE'
                if pc in capture.get('entry_pcs', []) and 'overlay_entry' not in entry['kinds']:
                    entry['kinds'].append('overlay_entry')
                entry.pop('unresolved_reason', None)
                entry.pop('retry_trigger', None)
            if pc not in image['instruction_starts']:
                image['instruction_starts'].append(pc)
                # Positive execution can type these exact instruction bytes only.
                kinds, reasons = [], []
                for region in image['regions']:
                    kinds.extend([region['kind']] * (region['end'] - region['start']))
                    reasons.extend([region['evidence'][0]] * (region['end'] - region['start']))
                for offset in range(off, off + len(raw)):
                    kinds[offset], reasons[offset] = 'code', evidence
                image['regions'] = partitions(kinds, reasons)
                image['residual_unknown_bytes'] = kinds.count('unknown')
        image['entries'].sort(key=lambda e: e['pc'])
        image['instruction_starts'].sort()
        image['unsupported_entries'] = sum(e['root_status'] == 'UNSUPPORTED' for e in image['entries'])
    return dict(status='POSITIVE_ONLY_BOUNDED_CAPTURE', distinct_observed_instruction_keys=len(observed),
        known_instruction_key_denominator=72543, captures=len(frozen['captures']),
        observed_keys=[dict(cpu=cpu, pc=pc, instruction_bytes=raw) for cpu, pc, raw in sorted(observed)],
        unattributed_bootstrap_pcs=sorted({pc for capture in frozen['captures'] for pc in capture.get('unattributed_bootstrap_pcs', [])}),
        unattributed_bootstrap_pc_records=[dict(cpu='sub_68000', pc=pc, status='UNRESOLVED_IMAGE',
            evidence=['positive low-PC hit in hash-bound Sub GX capture'],
            reason='Observed PC is not attributed to a hash-verified BIOS/IP/SP load image',
            retry_trigger='Bind the corresponding boot/load image bytes and runtime alias')
            for pc in sorted({pc for capture in frozen['captures'] for pc in capture.get('unattributed_bootstrap_pcs', [])})],
        bootstrap_retry_trigger='Bind low Sub-CPU execution bytes to IP/SP/BIOS loader images before attributing these PCs',
        limitation='Unobserved PCs remain possible. Filtered historical traces do not measure full-game coverage or establish vendor load bases.')


def summarize(report):
    entries, memberships, kinds, region_bytes, indirect = Counter(), Counter(), Counter(), Counter(), Counter()
    original_unrooted = Counter()
    pointer_classes = defaultdict(Counter)
    callbacks = Counter()
    unknown = {}
    for image in report['images']:
        entries.update(e['kind'] for e in image['entries'])
        memberships.update(k for e in image['entries'] for k in e['kinds'])
        kinds.update(r['kind'] for r in image['regions'])
        for region in image['regions']:
            region_bytes[region['kind']] += region['end'] - region['start']
        original_unrooted.update(e['root_status'] for e in image['entries'] if e.get('baseline_no_call_or_literal_pointer'))
        for pointer in image['pointer_targets']:
            pointer_classes[pointer['form']][pointer['classification']] += 1
        indirect.update(s['status'] for s in image['indirect_sites'])
        callback = image.get('record_callback_resolution')
        if callback:
            callbacks['scheduler_bindings'] += len(callback['bindings'])
            callbacks['possible_edges'] += len(callback['possible_edges'])
            callbacks['rejected_edges'] += len(callback['rejected'])
            callbacks['promoted_target_identities'] += len({e['target_file_offset'] for e in callback['possible_edges']
                                                             if e['status'] == 'POSSIBLE_TARGET_CFG_VERIFIED'})
            callbacks['new_callback_entries'] += len(callback['new_callback_entries'])
            callbacks['newly_mapped_direct_calls'] += len(callback['newly_mapped_direct_calls'])
        unknown[image['file']] = image['residual_unknown_bytes']
    return dict(entries_by_kind={k: entries[k] for k in ('function', 'resume_point', 'table_target', 'indirect_target', 'interrupt', 'overlay_entry', 'branch_in')},
        entry_kind_memberships=dict(memberships),
        regions_by_kind={k: kinds[k] for k in ('code', 'data', 'pointer_table', 'padding', 'unknown')},
        region_bytes_by_kind={k: region_bytes[k] for k in ('code', 'data', 'pointer_table', 'padding', 'unknown')},
        indirect_sites={k: indirect[k] for k in ('RESOLVED', 'UNRESOLVED')},
        record_callbacks=dict(callbacks),
        residual_unknown_bytes_by_file=unknown, total_unknown_bytes=sum(unknown.values()),
        distinct_instruction_keys=report['baseline']['distinct_instruction_keys'],
        mapped_distinct_instruction_keys=report['mapped_distinct_instruction_keys'],
        unsupported_entries=sum(e.get('root_status') == 'UNSUPPORTED' for im in report['images'] for e in im['entries']),
        unresolved_direct_targets=sum(len(im.get('unresolved_direct_targets', [])) for im in report['images']),
        external_control_sites=sum(len(im.get('external_control_sites', [])) for im in report['images']),
        original_unrooted_entry_dispositions=dict(original_unrooted),
        pointer_target_classes={form: dict(counts) for form, counts in pointer_classes.items()},
        pointer_targets_unresolved=sum(p['classification'] == 'UNRESOLVED' for im in report['images'] for p in im['pointer_targets']))


def exports(report):
    rows = []
    for im in report['images']:
        pcs = sorted({e['pc'] for e in im['entries'] if e['pc'] is not None and e.get('exportable', True)})
        instructions = sorted(set(im['instruction_starts']))
        row = dict(file=im['file'], cpu=im['cpu'], load_base=im['load_base'], sha256=im['sha256'],
            pc_list=pcs, instruction_pc_list=instructions,
            unresolved_reason=None if im['load_base'] is not None else 'CPU/load base unresolved; no runtime PC list emitted')
        if im['load_base'] is not None:
            row['entry_recipe_root_fields'] = dict(load_base=im['load_base'], roots_encoding='pc_list', roots=pcs, required_entries=len(pcs))
            row['instruction_recipe_root_fields'] = dict(load_base=im['load_base'], roots_encoding='pc_list', roots=instructions, required_entries=len(instructions))
            row['recipe_cpu'] = 'SUB' if im['cpu'] == 'sub_68000' else 'MAIN'
            row['unresolved_recipe_fields'] = ['qualified generator guard_sha256', 'complete entry/code/data/load map', 'N64 memory-fit qualification']
        rows.append(row)
    return dict(schema_version=1, status='PARTIAL_NOT_RECIPE_READY', distinct_instruction_keys=report['baseline']['distinct_instruction_keys'],
        upstream_root_format='https://github.com/mstan/segacdrecomp/blob/73c9508cf2fa21a5c7f7c9270bdc65bcb329d7c8/tools/segacd/owned_native_generate.py#L88-L109',
        images=rows,
        limitation='Use pc_list as explicit discovery roots; instruction_pc_list is proven instruction starts. Do not use every even address. Unknown regions/targets still prevent a complete recipe.')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--stage', choices=STAGES, default=None)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--summary', action='store_true')
    parser.add_argument('--import-traces', action='store_true', help='validate local pinned GX captures and freeze portable positive evidence')
    args = parser.parse_args()
    if args.check and args.import_traces:
        parser.error('--check is read-only and cannot be combined with --import-traces')
    if args.import_traces:
        from .code_map_runtime import collect
        evidence = collect(ROOT)
        if not evidence['captures']:
            raise SystemExit('no qualified normal-input pinned GX captures available')
        (ROOT / 'reference/code_map_trace_evidence.json').write_bytes(encoded(evidence))
    path = ROOT / 'reference/code_map.json'
    stage = args.stage or (read_json(path)['stage'] if args.check and path.exists() else 'f')
    report = build(stage=stage)
    outputs = {path: report, ROOT / 'reference/code_map_pc_lists.json': exports(report)}
    if args.check:
        for output, value in outputs.items():
            if not output.exists() or read_json(output) != value:
                raise SystemExit(f'code map stale: {output.name}')
    elif not args.summary:
        for output, value in outputs.items():
            output.write_bytes(encoded(value))
    if not args.summary or args.check:
        directory = ROOT / 'reference/code_map_pc_lists'
        for image in report['images']:
            if image['load_base'] is None:
                continue
            for suffix, pcs in (('pcs', image['instruction_starts']),
                                ('entry_roots.pcs', [e['pc'] for e in image['entries'] if e.get('exportable', True)])):
                output = directory / (image['file'] + '.' + suffix)
                content = ''.join(f'0x{pc:06X}\n' for pc in sorted(set(pcs)))
                if args.check:
                    if not output.exists() or output.read_text(encoding='ascii') != content:
                        raise SystemExit('PC list stale: ' + output.name)
                else:
                    output.parent.mkdir(exist_ok=True)
                    output.write_bytes(content.encode('ascii'))
    print(json.dumps(dict(stage=stage, baseline=report['baseline'], summary=report['summary']), indent=2))


if __name__ == '__main__':
    main()
