"""Bounded exact-byte comparison with the user-supplied Sega BIOS.

A numerical-table match is not supplier attribution. No reference bytes are
changed or copied into the report.
"""
from __future__ import annotations
import hashlib
import json
from pathlib import Path
from . import baseline

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/scratch/bios-comparison'
BIOS_SHA = '923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f'


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def maximal_matches(candidate: bytes, reference: bytes, minimum: int = 24) -> tuple[list[tuple[int, int, int]], int, int]:
    """Scan all offsets and expand exact runs; exclude seeds with <4 byte values."""
    if minimum <= 0:
        raise ValueError('minimum must be positive')
    matches = set()
    searched = skipped = 0
    for start in range(len(candidate) - minimum + 1):
        window = candidate[start:start + minimum]
        if len(set(window)) < 4:
            skipped += 1
            continue
        searched += 1
        position = reference.find(window)
        while position >= 0:
            left = 0
            while start > left and position > left and candidate[start-left-1] == reference[position-left-1]:
                left += 1
            length = minimum
            while start + length < len(candidate) and position + length < len(reference) and candidate[start+length] == reference[position+length]:
                length += 1
            matches.add((start-left, position-left, left+length))
            position = reference.find(window, position + 1)
    return sorted(matches), searched, skipped


def main() -> int:
    baseline.verify()
    settings = json.loads((ROOT / 'config/local.paths.json').read_text(encoding='utf-8'))
    bios_path = Path(settings['japanese_bios'])
    bios = bios_path.read_bytes()
    if len(bios) != 131072 or digest(bios) != BIOS_SHA:
        raise ValueError('Japanese BIOS is missing, changed, or unqualified')
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    inventory = json.loads((ROOT / 'reference/inventory.json').read_text(encoding='utf-8'))
    iso = Path(settings['reference_root']) / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    candidates = {}
    with iso.open('rb') as stream:
        for name in ('SRUN_A.P', 'MSCDM.BIN', 'MSCDS.BIN'):
            entry = next(x for x in inventory['files'] if x['filename'] == name)
            stream.seek(entry['offset'])
            data = stream.read(entry['length'])
            if len(data) != entry['length'] or digest(data) != entry['sha256']:
                raise ValueError('canonical extent changed: ' + name)
            candidates[name] = data
    report = {'bios_sha256': BIOS_SHA, 'minimum_match_bytes': 24,
              'seed_rule': 'all byte offsets, excluding 24-byte windows with fewer than four distinct byte values',
              'candidates': {}, 'notice': 'Exact data similarity is not proof of code supplier or shared provenance.',
              'provenance_sha256': {str(path): digest(path.read_bytes()) for path in (
                  ROOT / 'reference/manifest.json', ROOT / 'reference/inventory.json',
                  ROOT / 'tools/compare_vendor_bios.py')}}
    for name, candidate, origin in [('shared_helper', candidates['SRUN_A.P'][0x308:0x32c], 0x308),
                                    ('MSCDM.BIN', candidates['MSCDM.BIN'], 0),
                                    ('MSCDS.BIN', candidates['MSCDS.BIN'], 0)]:
        runs, searched, skipped = maximal_matches(candidate, bios)
        report['candidates'][name] = {'candidate_sha256': digest(candidate), 'file_offset_base': origin,
            'candidate_length': len(candidate), 'searched_seed_count': searched, 'skipped_low_complexity_seed_count': skipped,
            'runs': [{'file_offset': origin + a, 'bios_offset': b, 'length': n} for a, b, n in runs]}
        print(f'{name}: searched={searched}, skipped={skipped}, maximal 24+ byte runs={runs}')
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'receipt.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
