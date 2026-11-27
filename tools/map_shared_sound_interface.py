"""Map one preserved cross-title sound routine and its observed call sites.

This is static evidence; it does not reconstruct vendor code, execute the
routine, or assign a vendor identity.
"""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path
import capstone
from . import baseline
from .compare_robo_aleste import decode_mode1
from .iso9660 import parse_iso

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/scratch/shared-sound-interface'
DEFAULT_TRACK = ROOT / 'build/scratch/robo-cross-title/Robo Aleste (USA) (Track 01).bin'


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def bsr_word_target(data: bytes, offset: int) -> int:
    if data[offset:offset+2] != b'\x61\x00' or len(data[offset:offset+4]) != 4:
        raise ValueError('expected a complete BSR.W')
    return offset + 2 + int.from_bytes(data[offset+2:offset+4], 'big', signed=True)


def inspect_routine(code: bytes, start: int) -> dict:
    if capstone.__version__ != '5.0.7':
        raise ValueError('pinned Capstone 5.0.7 required')
    decoder = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    ins = list(decoder.disasm(code, start))
    if sum(x.size for x in ins) != len(code) or any(x.mnemonic == 'dc.w' for x in ins):
        raise ValueError('routine has a decode gap')
    by_address = {x.address: x for x in ins}
    seen, pending, branches = set(), [start], []
    while pending:
        pc = pending.pop()
        if pc in seen:
            continue
        seen.add(pc)
        if pc not in by_address:
            raise ValueError(f'control flow leaves routine or crosses an instruction at {pc:#x}')
        item = by_address[pc]
        if item.mnemonic == 'rts':
            continue
        if item.mnemonic.startswith(('jsr', 'jmp', 'db')):
            raise ValueError('unsupported call or control transfer in routine')
        if 0x60 <= item.bytes[0] <= 0x6f:
            if item.bytes[0] == 0x61:
                raise ValueError('unexpected external call in routine')
            short = item.bytes[1]
            displacement = int.from_bytes(item.bytes[2:4], 'big', signed=True) if short == 0 else int.from_bytes(item.bytes[1:2], 'big', signed=True)
            dest = pc + 2 + displacement
            branches.append([pc, dest])
            pending.append(dest)
            if item.bytes[0] != 0x60:
                pending.append(pc + item.size)
        else:
            pending.append(pc + item.size)
    if len(seen) != len(ins):
        raise ValueError('routine contains bytes not reached by the static control-flow walk')
    return {'decoded_instructions': len(ins), 'reachable_instructions': len(seen),
            'conditional_branches': sum(by_address[pc].bytes[0] != 0x60 for pc, _ in branches),
            'unconditional_branches': sum(by_address[pc].bytes[0] == 0x60 for pc, _ in branches),
            'returns': sum(by_address[x].mnemonic == 'rts' for x in seen),
            'branch_edges': sorted(branches)}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--track', type=Path, default=DEFAULT_TRACK)
    args = parser.parse_args()
    baseline.verify()
    raw = args.track.read_bytes()
    target = decode_mode1(raw)
    OUT.mkdir(parents=True, exist_ok=True)
    converted = OUT / 'robo-track1.iso'
    converted.write_bytes(target)
    parsed = parse_iso(converted)
    record = next(f for f in parsed.files if f.filename == 'MAINSYS.')
    target_module = target[record.lba*2048:record.lba*2048+record.length]
    inv = json.loads((ROOT / 'reference/inventory.json').read_text(encoding='utf-8'))
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    local = json.loads((ROOT / 'config/local.paths.json').read_text(encoding='utf-8'))
    iso = Path(local['reference_root']) / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    entry = next(x for x in inv['files'] if x['filename'] == 'MSCDM.BIN')
    with iso.open('rb') as stream:
        stream.seek(entry['offset'])
        source = stream.read(entry['length'])
    if len(source) != entry['length'] or sha(source) != entry['sha256']:
        raise ValueError('canonical MSCDM extent mismatch')
    src_start, src_end = 0x98e, 0xa36
    dst_start, dst_end = 0x3a1a, 0x3ac2
    routine = source[src_start:src_end]
    if len(routine) != 168 or routine != target_module[dst_start:dst_end]:
        raise ValueError('cross-title routine bytes differ')
    if bsr_word_target(source, 0xee) != src_start or bsr_word_target(target_module, 0x319a) != dst_start:
        raise ValueError('call destination mismatch')
    if source[0xe8:0xee] != target_module[0x3194:0x319a]:
        raise ValueError('caller gate bytes differ')
    summary = inspect_routine(routine, src_start)
    # Pin every observed operand form to avoid silently extending our claims.
    decoder = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    operands = sorted({x.op_str for x in decoder.disasm(routine, src_start) if '(a0)' in x.op_str})
    expected = ['$16(a0), d2', '$1c(a0), d1', '$20(a0), d0', '$e(a0)', 'd1, $16(a0)', 'd2, $16(a0)']
    if operands != expected:
        raise ValueError('routine A0 operand set changed')
    report = {'source_file': 'MSCDM.BIN', 'source_file_sha256': sha(source),
              'source_routine_range': [src_start, src_end], 'source_callsite': 0xee,
              'target_file': record.filename, 'target_file_lba': record.lba,
              'target_file_sha256': sha(target_module), 'target_routine_range': [dst_start, dst_end],
              'target_callsite': 0x319a, 'routine_sha256': sha(routine), 'target_track_sha256': sha(raw),
              'source_reference_iso_sha256': next(x['sha256'] for x in manifest['files'] if x['role'] == 'track_1_data'),
              'source_inventory_sha256': sha((ROOT / 'reference/inventory.json').read_bytes()),
              'script_sha256': sha(Path(__file__).read_bytes()), 'a0_operand_forms': operands,
              'control_flow': summary, 'notice': 'Static byte identity and call sites only; no runtime execution or vendor attribution.'}
    (OUT / 'receipt.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    print(f"SHARED ROUTINE: 168 exact bytes; {summary['decoded_instructions']} reachable instructions; {summary['conditional_branches']} branches; {summary['returns']} returns")
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
