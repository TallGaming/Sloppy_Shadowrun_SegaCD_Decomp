"""Fresh-build pinned Genesis Plus GX and qualify natural pilot execution."""
from __future__ import annotations
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[1]
LOCK = ROOT / 'config/genesis_plus_gx.lock.json'
MANIFEST = ROOT / 'reference/manifest.json'
LOCAL = ROOT / 'config/local.paths.json'
DISC = ROOT / 'build/disc/static'
PILOT = ROOT / 'build/pilot/srun_a_controller.bin'
EVIDENCE = ROOT / 'build/runtime/genesis-plus-gx'
STATIC_RECEIPT = DISC / 'gate_receipt.json'


def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open('rb') as f:
        for part in iter(lambda: f.read(1024 * 1024), b''):
            h.update(part)
    return h.hexdigest()


def replace_once(path: Path, old: bytes, new: bytes) -> None:
    data = path.read_bytes()
    if data.count(old) != 1:
        raise ValueError(f'unexpected pinned source content: {path}')
    path.write_bytes(data.replace(old, new, 1))


def verify_capture(ram: bytes, trace_data: dict, overlay: bytes, pilot: bytes) -> None:
    if len(ram) != 65536:
        raise ValueError('missing or truncated runtime RAM')
    guest = bytearray(ram)
    guest[::2], guest[1::2] = ram[1::2], ram[::2]
    if len(overlay) != 48384 or guest[:48384] != overlay:
        raise ValueError('loaded overlay differs from canonical SRUN_A.P')
    if guest[0x2a:0x308] != pilot or len(pilot) != 734:
        raise ValueError('loaded pilot differs from fresh authored build')
    expected_inputs = {(f, b) for start, b in ((300, 3), (500, 8), (17700, 3), (18600, 1)) for f in range(start, start + 6)}
    observed = trace_data.get('observed_inputs')
    if not isinstance(observed, list) or {tuple(x) for x in observed} != expected_inputs:
        raise ValueError('normal controller inputs were not delivered as scheduled')
    trace = trace_data.get('trace')
    if not isinstance(trace, list) or not trace or not isinstance(trace[0], list) or len(trace[0]) != 2 or trace[0][0] != 0xff002a:
        raise ValueError('pilot entry execution missing')
    first, last = trace_data.get('first_frame'), trace_data.get('last_frame')
    if not isinstance(first, int) or not 0 < first < 28000 or last != first + 120:
        raise ValueError('runtime trace frame budget invalid')
    if len(trace) < 2 or len(trace) >= 8192:
        raise ValueError('runtime instruction trace missing or truncated')
    for item in trace:
        if not isinstance(item, list) or len(item) != 2:
            raise ValueError('runtime instruction record malformed')
        pc, opcode = item
        if not isinstance(pc, int) or not isinstance(opcode, int):
            raise ValueError('runtime instruction record malformed')
        offset = pc - 0xff002a
        if offset < 0 or offset + 2 > len(pilot) or offset % 2:
            raise ValueError('runtime instruction address invalid')
        if int.from_bytes(pilot[offset:offset + 2], 'big') != opcode:
            raise ValueError(f'runtime opcode mismatch at {pc:#x}')


def run_qualification() -> dict:
    lock = json.loads(LOCK.read_text(encoding='utf-8-sig'))
    manifest = json.loads(MANIFEST.read_text(encoding='utf-8'))
    local = json.loads(LOCAL.read_text(encoding='utf-8'))
    bios = Path(local['japanese_bios'])
    if bios.stat().st_size != 131072 or digest(bios) != lock['bios_sha256']:
        raise ValueError('Japanese BIOS missing, altered, or wrong region')
    toolroot = ROOT / lock['toolchain_root']
    for name, expected in lock['tools'].items():
        if digest(toolroot / name) != expected:
            raise ValueError(f'GX toolchain hash mismatch: {name}')
    media = [DISC / entry['name'] for entry in manifest['files']]
    for path, entry in zip(media, manifest['files']):
        if path.stat().st_size != entry['length'] or digest(path) != entry['sha256']:
            raise ValueError(f'GX rebuilt media missing or changed: {path.name}')
    if not STATIC_RECEIPT.is_file():
        raise ValueError('GX static gate receipt missing')
    static_receipt = json.loads(STATIC_RECEIPT.read_text(encoding='utf-8'))
    if static_receipt.get('status') != 'STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent':
        raise ValueError('GX static gate receipt is invalid')
    static_units = static_receipt.get('assembly_units', ['legacy-pilot'])
    if not isinstance(static_units, list) or not all(isinstance(unit, str) for unit in static_units):
        raise ValueError('GX static gate unit identity is malformed')
    cue = DISC / next(x['name'] for x in manifest['files'] if x['role'] == 'cue_sheet')
    iso = DISC / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    with iso.open('rb') as f:
        f.seek(manifest['pilot']['file_lba'] * manifest['disc']['sector_size'])
        overlay = f.read(48384)
    pilot = PILOT.read_bytes()
    if overlay[0x2a:0x308] != pilot:
        raise ValueError('current rebuilt disc and fresh pilot differ')
    upstream = ROOT / lock['source_repository']
    actual = subprocess.check_output(['git', '-C', str(upstream), 'rev-parse', 'HEAD'], text=True).strip()
    if actual != lock['source_revision']:
        raise ValueError('GX source revision mismatch')
    EVIDENCE.mkdir(parents=True, exist_ok=True)
    run = Path(tempfile.mkdtemp(prefix='run-', dir=EVIDENCE))
    source = run / 'source'
    source.mkdir()
    archive = run / 'source.tar'
    subprocess.run(['git', '-C', str(upstream), 'archive', '--format=tar', '--output=' + str(archive), actual], check=True, timeout=60)
    if digest(archive) != lock['source_archive_sha256']:
        raise ValueError('GX pinned source archive hash mismatch')
    with tarfile.open(archive) as tf:
        tf.extractall(source, filter='data')
    replace_once(source / 'core/debug/cpuhook.h', b'void (*cpu_hook)(hook_type_t type, int width, unsigned int address, unsigned int value);', b'extern void (*cpu_hook)(hook_type_t type, int width, unsigned int address, unsigned int value);')
    replace_once(source / 'core/debug/cpuhook.c', b'void set_cpu_hook(', b'__declspec(dllexport) void set_cpu_hook(')
    replace_once(source / 'libretro/link.T', b'global: retro_*;', b'global: retro_*; set_cpu_hook;')
    env = os.environ.copy()
    env['PATH'] = str(toolroot / 'bin') + os.pathsep + env.get('PATH', '')
    build = subprocess.run([str(toolroot / 'bin/mingw32-make.exe'), '-f', 'Makefile.libretro', 'platform=win', 'HOOK_CPU=1', 'HAVE_CHD=0', 'GIT_VERSION=2499cd3', '-j4'], cwd=source, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=180)
    (run / 'build.log').write_bytes(build.stdout)
    if build.returncode:
        raise ValueError(f'GX core build failed; see {run / "build.log"}')
    if digest(source / 'genesis_plus_gx_libretro.dll') != lock['core_sha256']:
        raise ValueError('GX rebuilt core hash mismatch')
    subprocess.run([str(toolroot / 'bin/gcc.exe'), '-shared', '-O2', '-Wl,--no-insert-timestamp', '-o', 'hook.dll', str(ROOT / 'tools/gx_trace_hook.c')], cwd=run, env=env, check=True, timeout=60)
    if digest(run / 'hook.dll') != lock['hook_sha256']:
        raise ValueError('GX rebuilt hook hash mismatch')
    system = run / 'system'
    system.mkdir()
    shutil.copyfile(bios, system / 'bios_CD_J.bin')
    if digest(system / 'bios_CD_J.bin') != lock['bios_sha256']:
        raise ValueError('copied BIOS hash mismatch')
    runner = subprocess.run([sys.executable, str(ROOT / 'tools/gx_runner.py'), str(run), str(cue), str(PILOT)], capture_output=True, timeout=120)
    (run / 'runner.log').write_bytes(runner.stdout + runner.stderr)
    if runner.returncode:
        raise ValueError(f'GX runner failed; see {run / "runner.log"}')
    trace = json.loads((run / 'trace.json').read_text())
    verify_capture((run / 'ram.bin').read_bytes(), trace, overlay, pilot)
    # Recheck the actual inputs after execution, including fresh authored output.
    for path, entry in zip(media, manifest['files']):
        if path.stat().st_size != entry['length'] or digest(path) != entry['sha256']:
            raise ValueError(f'GX media changed during execution: {path.name}')
    if digest(bios) != lock['bios_sha256'] or PILOT.read_bytes() != pilot:
        raise ValueError('GX BIOS or pilot changed during execution')
    inputs = media + [bios, PILOT, STATIC_RECEIPT, LOCK, ROOT / 'tools/gx_runner.py', ROOT / 'tools/gx_trace_hook.c', ROOT / 'tools/qualify_genesis_plus_gx.py']
    artifacts = [archive, source / 'genesis_plus_gx_libretro.dll', run / 'hook.dll', run / 'ram.bin', run / 'trace.json', run / 'build.log', run / 'runner.log', system / 'bios_CD_J.bin']
    receipt = {'source_revision': actual, 'first_frame': trace['first_frame'], 'last_frame': trace['last_frame'], 'instruction_count': len(trace['trace']), 'input_schedule': [[300, 305, 'Start'], [500, 505, 'Genesis C'], [17700, 17705, 'Start'], [18600, 18605, 'Genesis A']], 'static_gate': {'receipt_sha256': digest(STATIC_RECEIPT), 'assembly_units': static_units}, 'hashes': {str(p): digest(p) for p in inputs + artifacts}}
    (run / 'receipt.json').write_text(json.dumps(receipt, indent=2, sort_keys=True) + '\n')
    print(f"GX RUNTIME VERIFIED frame={trace['first_frame']} instructions={len(trace['trace'])} evidence={run}")
    return receipt


def main() -> int:
    from .baseline import gate_static
    gate_static()
    run_qualification()
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
