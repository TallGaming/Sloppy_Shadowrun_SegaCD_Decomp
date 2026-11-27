"""Compare suspected modules against a user-owned Robo Aleste data track."""
from __future__ import annotations
import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
from . import baseline
from .iso9660 import parse_iso

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/scratch/robo-cross-title'
TRACK_SHA256 = 'cff75008830e6104a70204e59ea77db9730d5fc75a5d6072f18d65a18f52c4c9'
TRACK_SHA1 = '030aa41cf2603d622565fe66a5fe69e5b99f8de6'


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def decode_mode1(raw: bytes) -> bytes:
    if len(raw) != 14932848 or sha(raw) != TRACK_SHA256 or hashlib.sha1(raw).hexdigest() != TRACK_SHA1:
        raise ValueError('cross-title track size or hash mismatch')
    sync = bytes.fromhex('00ffffffffffffffffffff00')
    sectors = []
    for i in range(0, len(raw), 2352):
        if raw[i:i+12] != sync or raw[i+15] != 1:
            raise ValueError(f'unsupported raw sector at index {i//2352}')
        sectors.append(raw[i+16:i+2064])
    return b''.join(sectors)


def scan(candidates: dict[str, bytes], target: bytes) -> tuple[dict, dict]:
    """Search every byte offset; expand matching 24-byte seeds to maximal runs."""
    index = defaultdict(list)
    coverage = {}
    for name, source in candidates.items():
        searched = skipped = 0
        for start in range(max(0, len(source) - 23)):
            seed = source[start:start+24]
            if len(set(seed)) < 4:
                skipped += 1
                continue
            searched += 1
            sub = max((len(set(seed[k:k+8])), k) for k in (0, 8, 16))[1]
            index[seed[sub:sub+8]].append((name, start, sub))
        coverage[name] = {'searched_seeds': searched, 'skipped_low_complexity': skipped}
    hits = defaultdict(set)
    for pos in range(max(0, len(target) - 7)):
        for name, start, sub in index.get(target[pos:pos+8], ()):
            dest = pos - sub
            if dest >= 0 and dest+24 <= len(target) and candidates[name][start:start+24] == target[dest:dest+24]:
                hits[name].add((start, dest))
    results = {}
    for name, source in candidates.items():
        runs = []
        for start, dest in sorted(hits[name]):
            if any(a <= start and start+24 <= a+n and dest-start == b-a for a, b, n in runs):
                continue
            left = 0
            while start > left and dest > left and source[start-left-1] == target[dest-left-1]:
                left += 1
            right = 24
            while start+right < len(source) and dest+right < len(target) and source[start+right] == target[dest+right]:
                right += 1
            runs.append((start-left, dest-left, left+right))
        results[name] = sorted(set(runs))
    return results, coverage


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--track', type=Path, default=OUT / 'Robo Aleste (USA) (Track 01).bin')
    args = parser.parse_args()
    baseline.verify()
    raw = args.track.read_bytes()
    target = decode_mode1(raw)
    OUT.mkdir(parents=True, exist_ok=True)
    converted = OUT / 'robo-track1.iso'
    converted.write_bytes(target)
    parsed = parse_iso(converted)
    inv = json.loads((ROOT / 'reference/inventory.json').read_text(encoding='utf-8'))
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    local = json.loads((ROOT / 'config/local.paths.json').read_text(encoding='utf-8'))
    iso = Path(local['reference_root']) / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    original = {}
    with iso.open('rb') as stream:
        for name in ('SRUN_A.P', 'MSCDM.BIN', 'MSCDS.BIN'):
            entry = next(x for x in inv['files'] if x['filename'] == name)
            stream.seek(entry['offset'])
            data = stream.read(entry['length'])
            if len(data) != entry['length'] or sha(data) != entry['sha256']:
                raise ValueError('canonical extent mismatch: ' + name)
            original[name] = data
    candidates = {'MSCDM.BIN': original['MSCDM.BIN'], 'MSCDS.BIN': original['MSCDS.BIN'],
                  'SRUN_A.P[0x308:0x32c]': original['SRUN_A.P'][0x308:0x32c]}
    runs, coverage = scan(candidates, target)
    records = {}
    for name, found in runs.items():
        records[name] = []
        for src, offset, length in found:
            covering = [f for f in parsed.files if f.lba*2048 <= offset and offset+length <= f.lba*2048+f.length]
            record = {'source_offset': src, 'target_iso_offset': offset, 'length': length,
                      'sha256': sha(candidates[name][src:src+length])}
            if len(covering) == 1:
                f = covering[0]
                record.update({'target_file': f.filename, 'target_file_offset': offset - f.lba*2048})
            else:
                record['target_file'] = None
            records[name].append(record)
    import capstone
    if capstone.__version__ != '5.0.7':
        raise ValueError('pinned Capstone 5.0.7 required')
    decoder = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    code_samples = []
    for name, start, end, target_offset in (('MSCDM.BIN', 0x882, 0xa36, 0x4b210e),
                                             ('MSCDS.BIN', 0x348, 0x3c0, 0x4b2f52)):
        piece = candidates[name][start:end]
        if target[target_offset:target_offset+len(piece)] != piece:
            raise ValueError('cross-title bounded code sample mismatch')
        instructions = list(decoder.disasm(piece, start))
        if sum(x.size for x in instructions) != len(piece) or any(x.mnemonic == 'dc.w' for x in instructions):
            raise ValueError('bounded code sample does not fully decode')
        code_samples.append({'source_file': name, 'source_start': start, 'source_end': end,
                             'target_iso_offset': target_offset, 'sha256': sha(piece),
                             'decoded_instruction_count': len(instructions)})
    report = {'target_title': 'Robo Aleste (USA), track 1, user-supplied', 'target_track_sha256': sha(raw),
              'target_track_sha1': hashlib.sha1(raw).hexdigest(), 'target_data_sha256': sha(target),
              'target_sector_count': len(raw)//2352, 'target_iso_file_count': len(parsed.files),
              'source_iso_sha256': next(x['sha256'] for x in manifest['files'] if x['role'] == 'track_1_data'),
              'source_inventory_sha256': sha((ROOT / 'reference/inventory.json').read_bytes()),
              'script_sha256': sha(Path(__file__).read_bytes()), 'minimum_seed_length': 24,
              'seed_rule': 'all byte offsets; skip source seeds with fewer than four distinct byte values',
              'coverage': coverage, 'maximal_exact_runs': records, 'bounded_decode_samples': code_samples,
              'notice': 'Cross-title identity shows byte reuse, but alone does not identify a supplier or prove ownership of whole files.'}
    (OUT / 'receipt.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    for name, found in records.items():
        print(f'{name}: {len(found)} runs, longest={max((x["length"] for x in found), default=0)}')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
