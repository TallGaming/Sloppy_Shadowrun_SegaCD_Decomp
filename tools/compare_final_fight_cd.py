"""Bounded sound-module comparison with a user-owned Final Fight CD track."""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path
from . import baseline
from .compare_robo_aleste import scan
from .iso9660 import parse_iso

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/scratch/final-fight-cross-title'
TRACK_SHA256 = 'ae83a9c28640961132511c6878f498b1851bbf0431e4aaef329f889df71c371c'
TRACK_SHA1 = 'b29866deca2225faba0e1d4065dce51c8bb23582'


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def decode_mode1(raw: bytes) -> bytes:
    if len(raw) != 28209888 or sha(raw) != TRACK_SHA256 or hashlib.sha1(raw).hexdigest() != TRACK_SHA1:
        raise ValueError('cross-title track size or hash mismatch')
    sync = bytes.fromhex('00ffffffffffffffffffff00')
    sectors = []
    for i in range(0, len(raw), 2352):
        if raw[i:i+12] != sync or raw[i+15] != 1:
            raise ValueError(f'unsupported raw sector at index {i//2352}')
        sectors.append(raw[i+16:i+2064])
    return b''.join(sectors)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--track', type=Path, default=OUT / 'Final Fight CD (USA) (Alt 2) (Track 01).bin')
    args = parser.parse_args()
    baseline.verify()
    raw = args.track.read_bytes()
    target = decode_mode1(raw)
    OUT.mkdir(parents=True, exist_ok=True)
    converted = OUT / 'final-fight-track1.iso'
    converted.write_bytes(target)
    parsed = parse_iso(converted)
    inventory = json.loads((ROOT / 'reference/inventory.json').read_text(encoding='utf-8'))
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    local = json.loads((ROOT / 'config/local.paths.json').read_text(encoding='utf-8'))
    iso = Path(local['reference_root']) / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    original = {}
    with iso.open('rb') as stream:
        for name in ('SRUN_A.P', 'MSCDM.BIN', 'MSCDS.BIN'):
            entry = next(x for x in inventory['files'] if x['filename'] == name)
            stream.seek(entry['offset'])
            data = stream.read(entry['length'])
            if len(data) != entry['length'] or sha(data) != entry['sha256']:
                raise ValueError('canonical extent mismatch: ' + name)
            original[name] = data
    candidates = {'MSCDM.BIN': original['MSCDM.BIN'], 'MSCDS.BIN': original['MSCDS.BIN'],
                  'SRUN_A.P[0x308:0x32c]': original['SRUN_A.P'][0x308:0x32c]}
    runs, coverage = scan(candidates, target)
    matches = {}
    for name, found in runs.items():
        matches[name] = []
        for source, offset, length in found:
            covering = [f for f in parsed.files if f.lba*2048 <= offset and offset+length <= f.lba*2048+f.length]
            item = {'source_offset': source, 'target_iso_offset': offset, 'length': length,
                    'sha256': sha(candidates[name][source:source+length])}
            if len(covering) == 1:
                f = covering[0]
                item.update({'target_file': f.filename, 'target_file_offset': offset-f.lba*2048})
            else:
                item['target_file'] = None
            matches[name].append(item)
    report = {'target_title': 'Final Fight CD (USA) (Alt 2), track 1, user-supplied',
              'target_track_sha256': sha(raw), 'target_track_sha1': hashlib.sha1(raw).hexdigest(),
              'target_data_sha256': sha(target), 'target_sector_count': len(raw)//2352,
              'target_iso_file_count': len(parsed.files),
              'source_iso_sha256': next(x['sha256'] for x in manifest['files'] if x['role'] == 'track_1_data'),
              'source_inventory_sha256': sha((ROOT / 'reference/inventory.json').read_bytes()),
              'script_sha256': sha(Path(__file__).read_bytes()),
              'scanner_sha256': sha((ROOT / 'tools/compare_robo_aleste.py').read_bytes()),
              'minimum_seed_length': 24,
              'seed_rule': 'all byte offsets; skip source seeds with fewer than four distinct byte values',
              'coverage': coverage, 'maximal_exact_runs': matches,
              'notice': 'A short numeric match or negative search in one track does not prove shared code or supplier.'}
    (OUT / 'receipt.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    for name, found in matches.items():
        print(f'{name}: {len(found)} runs, longest={max((x["length"] for x in found), default=0)}')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
