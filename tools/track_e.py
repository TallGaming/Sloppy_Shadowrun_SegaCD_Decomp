"""Context-bound BTL_11 vector evidence from the clean COM_11 boot replay.

The boot proves a loaded image at one point in time. Edges below are conditional
on that image remaining resident; they are not global overlay identities.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

from .verify_boot_trace import BTL_HASH, COM_HASH

COM = 'COM_11.P'
BTL = 'BTL_11.D'
SRUN_HASH = '7945b536b80cb567edea9199962069703a3791449385c2d610cf5b51745f86fc'
EVIDENCE = 'reference/track_e_evidence.json'
EVIDENCE_HASH = '5e580b03a2aa582dd8f875a701f71968d8709d669dd6c2e49e2126db4d6a88a7'
BASE = 0x210000


def digest(blob: bytes) -> str:
    return hashlib.sha256(blob).hexdigest()


def _require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError('Track E: ' + message)


def inspect_header(blob: bytes) -> dict:
    """Describe the header pointer only; this does not prove a file binding."""
    _require(len(blob) >= 40, 'short BTL header')
    value = int.from_bytes(blob[:4], 'big')
    offset = value - BASE
    _require(offset in (0x20, 0x24, 0x28) and offset < len(blob), 'invalid script pointer')
    return {'script_pointer': value, 'script_offset': offset}


def validate_binding(com_name: str, com: bytes, btl_name: str, btl: bytes,
                     srun: bytes, evidence_bytes: bytes) -> dict:
    """Reject changed files, wrong requests, unverified devices and bad pointers."""
    _require(com_name == COM and btl_name == BTL, 'file pair is not proved')
    _require(len(com) == 48384 and digest(com) == COM_HASH, 'COM image mismatch')
    _require(len(btl) == 43008 and digest(btl) == BTL_HASH, 'BTL image mismatch')
    _require(len(srun) == 16384 and digest(srun) == SRUN_HASH, 'SRUN_S image mismatch')
    _require(digest(evidence_bytes) == EVIDENCE_HASH, 'boot receipt hash mismatch')
    receipt = json.loads(evidence_bytes)
    _require(receipt.get('status') == 'UNIFIED_COM_11_BTL_11_BOOT_VERIFIED' and
             receipt.get('dropped_events') == 0 and receipt.get('com_sha256') == COM_HASH and
             receipt.get('btl_sha256') == BTL_HASH and receipt.get('btl_word_writes') == len(btl) // 2 and
             receipt.get('wordram_2m_offset') == 0x10000 and receipt.get('ffcea2') == 0x21079a and
             receipt.get('ffc40c') == 0x210028 and
             receipt.get('intervening_region_writes') ==
             {'main': 0, 'sub': 0, 'z80': 0, 'cdc': 0, 'cd_graphics': 0}, 'boot receipt is incomplete')
    _require(all(receipt.get('com_interval_bank_states', {}).get(pc) == [['2M', 2, 1]]
                 for pc in ('006072', '0102a8')), 'COM interval mode mismatch')
    _require(srun[0x23c0:0x23c8] == b'BTL_11.D' and srun[0x24d0:0x24d8] == b'COM_11.P',
             'SRUN_S filename table mismatch')
    _require(com[0xa4a6:0xa4b0] == bytes.fromhex('010c011101140117011a'), 'startup table mismatch')
    _require(com[0x157c:0x159c] == bytes.fromhex(
        '43f90021000045f900ffce82303c000924d951c8fffc23f900ffce8200ffc40c'), 'header-copy code mismatch')
    header = inspect_header(btl)
    _require(header['script_offset'] == 0x28, 'unexpected BTL_11 header')
    table_address = int.from_bytes(btl[0x20:0x24], 'big')
    table = table_address - BASE
    _require(table_address == 0x21079a and table % 2 == 0 and 0x28 <= table <= len(btl) - 44,
             'invalid vector-table pointer')
    slots = []
    for slot in range(0, 0x2c, 4):
        target = int.from_bytes(btl[table + slot:table + slot + 4], 'big')
        offset = target - BASE
        _require(offset % 2 == 0 and 0x28 <= offset < len(btl), 'vector target outside BTL')
        slots.append({'slot': slot, 'target_pc': target, 'target_offset': offset})
    return {'com': COM, 'com_sha256': COM_HASH, 'btl': BTL, 'btl_sha256': BTL_HASH,
            'srun_sha256': SRUN_HASH, 'receipt_sha256': EVIDENCE_HASH,
            'load_base': BASE, 'table_pc': table_address, 'slots': slots,
            'script_pointer': header['script_pointer'],
            'condition': 'BTL_11.D remains resident and unmodified at the vector call'}


def load_inputs(root: Path) -> tuple[bytes, bytes, bytes, bytes]:
    folder = root / 'extracted/full/files'
    evidence = (root / EVIDENCE).read_bytes()
    com, btl, srun = ((folder / name).read_bytes() for name in (COM, BTL, 'SRUN_S.PRG'))
    inventory = json.loads((root / 'reference/inventory.json').read_text(encoding='utf-8'))['files']
    for name, blob in ((COM, com), (BTL, btl), ('SRUN_S.PRG', srun)):
        matches = [item for item in inventory if item['filename'] == name]
        _require(len(matches) == 1 and matches[0]['sha256'] == digest(blob) and
                 matches[0]['length'] == len(blob), 'inventory binding mismatch: ' + name)
    validate_binding(COM, com, BTL, btl, srun, evidence)
    return com, btl, srun, evidence


def audit_siblings(root: Path, reference_com: bytes, srun: bytes) -> list[dict]:
    """Compare all 30 common-layout siblings without guessing the runtime index."""
    folder = root / 'extracted/full/files'
    inventory = json.loads((root / 'reference/inventory.json').read_text(encoding='utf-8'))['files']
    records = {item['filename']: item for item in inventory}
    signature = reference_com[0x15d2:0x15de]
    rows = []
    for name in sorted(name for name in records if name.startswith('COM_') and name.endswith('.P')):
        if name in (COM, 'COM_68.P'):
            continue
        com = (folder / name).read_bytes()
        _require(len(com) == records[name]['length'] and digest(com) == records[name]['sha256'],
                 'sibling COM inventory mismatch: ' + name)
        if com.find(signature) != 0x15d2:
            continue
        btl_name = name.replace('COM_', 'BTL_').replace('.P', '.D')
        _require(btl_name in records, 'sibling BTL inventory missing')
        btl = (folder / btl_name).read_bytes()
        _require(len(btl) == records[btl_name]['length'] and digest(btl) == records[btl_name]['sha256'],
                 'sibling BTL inventory mismatch: ' + btl_name)
        com_table, btl_table = srun.find(name.encode('ascii')), srun.find(btl_name.encode('ascii'))
        _require(com_table >= 0 and btl_table >= 0 and
                 srun.find(name.encode('ascii'), com_table + 1) < 0 and
                 srun.find(btl_name.encode('ascii'), btl_table + 1) < 0,
                 'sibling filename table is ambiguous')
        rows.append({'com': name, 'com_sha256': digest(com), 'btl': btl_name,
                     'btl_sha256': digest(btl), 'srun_com_filename_offset': com_table,
                     'srun_btl_filename_offset': btl_table,
                     'startup_matches': com[0x122:0x17c] == reference_com[0x122:0x17c],
                     'copy_matches': com[0x157c:0x159c] == reference_com[0x157c:0x159c],
                     'selection_table_matches': com[0xa4a6:0xa4b0] == reference_com[0xa4a6:0xa4b0],
                     'status': 'EXCLUDED: runtime selection and same-suffix binding not proved'})
    _require(len(rows) == 30, 'unexpected common-layout sibling set')
    return rows


MAP_KEY = 'track_e'


def for_file(name):
    """Select only an explicitly verified battle file."""
    from . import scenario_one, track_e
    _require(name in (BTL, scenario_one.BTL), 'unsupported battle file')
    return scenario_one if name == scenario_one.BTL else track_e


def census_attachment(root: Path, manifest: dict) -> dict:
    """Keep both conditional images outside the historical denominator."""
    from . import scenario_one
    com, btl, srun, evidence = load_inputs(root)
    binding = validate_binding(COM, com, BTL, btl, srun, evidence)
    proof = scenario_one.load_inputs(root)[3]
    units = [u for u in manifest.get('assembly_units', []) if u['file'].upper().startswith('BTL_')]
    if units:
        mapped = json.loads((root / 'reference/code_map.json').read_bytes())
        catalog = json.loads((root / 'reference/ghidra_function_discovery.json').read_bytes())
        for name in sorted({u['file'] for u in units}):
            pair = for_file(name)
            image = next(item for item in mapped['images'] if item['file'] == pair.COM)
            record = next(item for item in catalog['files'] if item['file'] == pair.COM)
            _require(mapped.get(pair.MAP_KEY) == pair.build_map(root, image, record, manifest), 'stale BTL map')
            data = pair.load_inputs(root)[1]
            for unit in units:
                if unit['file'] == name:
                    validate_unit(unit, mapped, data)
    return {'pairs': 2, 'binding': binding, 'second_boot': proof['boot'],
            'historical_denominator_unchanged': True}


def validate_unit(unit: dict, mapped: dict, btl: bytes) -> dict:
    """Bind a contiguous enrollment to one contextual vector body."""
    pair = for_file(unit.get('file'))
    _require(digest(btl) == pair.BTL_HASH, 'unproved BTL unit file')
    _require(unit.get('track_e') == {'primary_entry': unit.get('start'), 'receipt_sha256': pair.EVIDENCE_HASH},
             'invalid unit binding')
    _require('ranges' not in unit, 'Track E unit must be contiguous')
    evidence = mapped.get(pair.MAP_KEY, {})
    _require(evidence.get('binding', {}).get('receipt_sha256') == pair.EVIDENCE_HASH and
             evidence.get('binding', {}).get('btl_sha256') == pair.BTL_HASH, 'missing mapped boot binding')
    body = next((item for item in evidence.get('bodies', []) if item['start'] == unit.get('start')), None)
    _require(body is not None and body['caller_sites'] and
             body['status'] == 'COMPLETE_CONTEXTUAL_CFG; provenance requires review' and
             body['end_exclusive'] == unit.get('end_exclusive') and
             body['length'] == unit.get('length') and body['sha256'] == unit.get('sha256') and
             digest(btl[body['start']:body['end_exclusive']]) == body['sha256'], 'unit differs from mapped vector')
    return body


def build_map(root: Path, image: dict, catalog_file: dict, manifest: dict) -> dict:
    """Map only supported caller contexts and complete vector CFGs."""
    com, btl, srun, evidence = load_inputs(root)
    binding = validate_binding(COM, com, BTL, btl, srun, evidence)
    _require(image.get('file') == COM and image.get('sha256') == COM_HASH and
             catalog_file.get('input_sha256') == COM_HASH, 'COM code-map identity mismatch')
    result = vector_map(com, btl, binding, image, catalog_file, manifest)
    result['sibling_audit'] = audit_siblings(root, com, srun)
    return result


def vector_map(com, btl, binding, image, catalog_file, manifest):
    """Decode vector calls only after the caller verifies this specific pair."""
    from .queue_priority import decoded_cfg_extent
    from .track_d import inspect_body

    table = binding['table_pc'] - BASE
    _require(image['file'] == binding['com'] and
             image['sha256'] == catalog_file['input_sha256'] == binding['com_sha256'] == digest(com)
             and digest(btl) == binding['btl_sha256'], 'vector image mismatch')
    starts = set(image['instruction_starts'])
    indirect = {site['file_offset']: site for site in image['indirect_sites']}
    roots = {entry['file_offset']: entry['root_status'] for entry in image['entries']}
    slots = {item['slot']: item for item in binding['slots']}
    edges, rejected = [], []
    prefix, suffix = bytes.fromhex('303c'), bytes.fromhex('2c7900ffcea22c7600004e96')
    for pos in range(0, len(com) - 15, 2):
        if com[pos:pos + 2] != prefix or com[pos + 4:pos + 16] != suffix:
            continue
        slot = int.from_bytes(com[pos + 2:pos + 4], 'big')
        if slot not in slots:
            continue
        site = pos + 14
        if site not in indirect or any(0xff0000 + pos + delta not in starts for delta in (0, 4, 10, 14)):
            continue
        owners = [function for function in catalog_file['functions']
                  if any(part['file_start'] <= site < part['file_end'] for part in function['body_ranges'])]
        if len(owners) != 1 or roots.get(owners[0]['file_start']) not in ('SUPPORTED_STATIC', 'SUPPORTED_STATIC_AND_TRACE'):
            rejected.append({'site': site, 'slot': slot, 'reason': 'caller is not a supported mapped root'})
            continue
        edge = {'site': site, 'caller': owners[0]['file_start'], 'slot': slot,
                'target_file': binding['btl'], 'target_pc': slots[slot]['target_pc'],
                'target_offset': slots[slot]['target_offset'], 'com_sha256': binding['com_sha256'],
                'btl_sha256': binding['btl_sha256'], 'receipt_sha256': binding['receipt_sha256'],
                'condition': binding['condition']}
        edges.append(edge)
    rooted = {edge['target_offset'] for edge in edges}
    known = {item['target_offset'] for item in binding['slots']}
    bodies = []
    for start in sorted(rooted):
        extent = decoded_cfg_extent(btl, start, known)
        if not extent or not extent.complete:
            continue
        try:
            inspect_body(btl, [(start, extent.end)], [start], BASE, known)
        except ValueError:
            continue
        _require(not (start < table + 44 and table < extent.end), 'body overlaps vector table')
        body = btl[start:extent.end]
        bodies.append({'primary_entry': start, 'start': start, 'end_exclusive': extent.end,
                       'length': len(body), 'sha256': digest(body), 'image_sha256': binding['btl_sha256'],
                       'caller_sites': sorted(edge['site'] for edge in edges if edge['target_offset'] == start),
                       'status': 'COMPLETE_CONTEXTUAL_CFG; provenance requires review'})
    for left, right in zip(bodies, bodies[1:]):
        _require(left['end_exclusive'] <= right['start'], 'overlapping vector bodies')
    enrolled = [unit for unit in manifest.get('assembly_units', []) if unit.get('file') == binding['btl']]
    for unit in enrolled:
        match = next((body for body in bodies if body['start'] == unit['start'] and
                      body['end_exclusive'] == unit['end_exclusive'] and body['sha256'] == unit['sha256']), None)
        _require(match is not None and isinstance(unit.get('track_e'), dict), 'unproved BTL unit')
    return {'binding': binding,
            'edges': edges, 'excluded_sites': rejected, 'bodies': bodies,
            'mapped_body_bytes': sum(item['length'] for item in bodies),
            'limitations': [f"The observed binding is conditional on {binding['btl']} remaining resident.",
                            'Unrooted dispatch blocks and all other COM/BTL pairs remain excluded.',
                            'A vector entry is not an ownership or complete caller audit.']}
