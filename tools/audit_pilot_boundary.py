"""Compare pilot code and adjacent helper across canonical executable candidates.

The report is byte evidence, not a supplier classification. The optional
read-only runtime capture is produced by the GX runner with the targeted hook.
"""
from __future__ import annotations
import hashlib
import json
from pathlib import Path

from . import baseline

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/scratch/vendor-audit'
SPANS = [(0x2a, 0x192), (0x1fe, 0x254), (0x25a, 0x2ae), (0x2ae, 0x2c0), (0x2c0, 0x308)]


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def all_offsets(data: bytes, window: bytes) -> list[int]:
    """Include overlapping and both even- and odd-aligned occurrences."""
    if not window:
        raise ValueError('empty search window')
    offsets = []
    start = 0
    while True:
        position = data.find(window, start)
        if position < 0:
            return offsets
        offsets.append(position)
        start = position + 1


def main() -> int:
    baseline.verify()
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    inventory = json.loads((ROOT / 'reference/inventory.json').read_text(encoding='utf-8'))
    local = json.loads((ROOT / 'config/local.paths.json').read_text(encoding='utf-8'))
    iso = Path(local['reference_root']) / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    entries = [x for x in inventory['files'] if x['executable_candidate']]
    if len(entries) != 46:
        raise ValueError('executable-candidate inventory changed')
    files = {}
    with iso.open('rb') as stream:
        for entry in entries:
            stream.seek(entry['offset'])
            data = stream.read(entry['length'])
            if len(data) != entry['length'] or sha(data) != entry['sha256']:
                raise ValueError('canonical candidate changed: ' + entry['filename'])
            files[entry['filename']] = data
    pilot = files.pop('SRUN_A.P')
    matches = []
    total = 0
    for start, end in SPANS:
        for offset in range(start, end - 31, 2):
            total += 1
            window = pilot[offset:offset + 32]
            for name, data in files.items():
                for position in all_offsets(data, window):
                    matches.append({'pilot_offset': offset, 'file': name, 'file_offset': position, 'even_aligned': position % 2 == 0})
    helper = pilot[0x308:0x32c]
    common = []
    for name, data in files.items():
        for pos in all_offsets(data, helper):
            common.append({'file': name, 'file_offset': pos})
    # Runtime observation is verified only against the actual captured overlay
    # and pinned runner's reported normal-input polls, never against a PC alone.
    ram = (OUT / 'ram.bin').read_bytes()
    if len(ram) != 65536:
        raise ValueError('runtime capture missing or truncated')
    guest = bytearray(ram)
    guest[::2], guest[1::2] = ram[1::2], ram[::2]
    if guest[:48384] != pilot:
        raise ValueError('runtime capture does not match canonical overlay')
    trace = json.loads((OUT / 'trace.json').read_text(encoding='utf-8'))
    expected = {(f, b) for start, b in ((300, 3), (500, 8), (17700, 3), (18600, 1)) for f in range(start, start + 6)}
    if {tuple(x) for x in trace['observed_inputs']} != expected:
        raise ValueError('normal input delivery mismatch')
    events = trace['trace']
    allowed = {0xff0064, 0xff0308, 0xff053a}
    for pc, opcode in events:
        if pc not in allowed or int.from_bytes(pilot[pc - 0xff0000:pc - 0xff0000 + 2], 'big') != opcode:
            raise ValueError('invalid targeted trace event')
    transitions = sum(a[0] == 0xff0064 and b[0] == 0xff0308 for a, b in zip(events, events[1:]))
    if not transitions or len(events) >= 8192:
        raise ValueError('targeted helper transition missing or truncated')
    lock = json.loads((ROOT / 'config/genesis_plus_gx.lock.json').read_text(encoding='utf-8'))
    if sha((OUT / 'source/genesis_plus_gx_libretro.dll').read_bytes()) != lock['core_sha256']:
        raise ValueError('runtime core differs from pinned GX build')
    if (OUT / 'hook.c').read_bytes() != (ROOT / 'tools/gx_boundary_hook.c').read_bytes():
        raise ValueError('runtime boundary hook source mismatch')
    if sha((OUT / 'hook.dll').read_bytes()) != 'bb4512054116bbb512111cb29d727cc83b43bfd66206ea245d3c04e2723404df':
        raise ValueError('runtime boundary hook binary mismatch')
    evidence = [ROOT / 'tools/audit_pilot_boundary.py', ROOT / 'tools/gx_boundary_hook.c', OUT / 'hook.c', OUT / 'hook.dll', OUT / 'source/genesis_plus_gx_libretro.dll', OUT / 'system/bios_CD_J.bin', OUT / 'ram.bin', OUT / 'trace.json', ROOT / 'tools/gx_runner.py', ROOT / 'reference/inventory.json', ROOT / 'reference/manifest.json']
    evidence += [ROOT / 'build/disc/static' / x['name'] for x in manifest['files']]
    for path, entry in zip(evidence[-4:], manifest['files']):
        if sha(path.read_bytes()) != entry['sha256']:
            raise ValueError('rebuilt runtime media changed')
    if sha((OUT / 'system/bios_CD_J.bin').read_bytes()) != '923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f':
        raise ValueError('runtime BIOS changed')
    report = {'candidate_count': len(entries), 'pilot_window_size': 32, 'pilot_code_windows_tested': total, 'pilot_window_matches': matches, 'helper_range': [0x308, 0x32c], 'helper_sha256': sha(helper), 'helper_occurrences': common, 'trace_first_frame': trace['first_frame'], 'trace_last_frame': trace['last_frame'], 'targeted_events': len(events), 'call_to_helper_transitions': transitions, 'evidence_sha256': {str(x): sha(x.read_bytes()) for x in evidence}}
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'receipt.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    print(f'PILOT BOUNDARY: {total} windows; {len(matches)} matches; helper matches={len(common)}; observed call transitions={transitions}')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
