"""Bounded, reproducible Sub-CPU trace for SRUN_S.

The pinned Genesis Plus GX source is extracted into an ignored run directory,
patched only to add a Sub execution hook and a Program-RAM copy export, and
built with the locked toolchain. No debugger state is injected and no emulated
guest write is performed: the normal Start/C/Start/A controller schedule is
delivered, then the Sub trace is inspected.

The observed module is at Sub Program-RAM $010000, not $000000. The receipt
records the low bootstrap and high SRUN_S hits separately so the bootstrap's
$000314/$0013A6 routines cannot be mistaken for the authored module.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

from tools.verify_boot_trace import verify_boot

ROOT = Path(__file__).resolve().parents[1]
LOCK = ROOT / 'config/genesis_plus_gx.lock.json'
MANIFEST = ROOT / 'reference/manifest.json'
INVENTORY = ROOT / 'reference/inventory.json'
LOCAL = ROOT / 'config/local.paths.json'
DISC = ROOT / 'build/disc/static'
STATIC_RECEIPT = DISC / 'gate_receipt.json'
EVIDENCE = ROOT / 'build/runtime/subcpu-trace'
RUNNER = ROOT / 'tools/gx_subcpu_trace_runner.py'
HOOK_SOURCE = ROOT / 'tools/gx_subcpu_trace_hook.c'
WORDRAM_CORE_SOURCE = ROOT / 'tools/gx_wordram_trace_core.c'
WORDRAM_REPORT_SOURCE = ROOT / 'tools/wordram_trace.py'


def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for part in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(part)
    return h.hexdigest()


def verify_capture(run: Path, receipt: dict, *, com10: bool = False) -> None:
    """Recheck the boot evidence before consuming any guest observations."""
    from tools.verify_boot_trace import COM_HASH, BTL_HASH, COM10_HASH, BTL10_HASH

    if com10:
        COM_HASH, BTL_HASH = COM10_HASH, BTL10_HASH
    pair = '10' if com10 else '11'

    if (receipt.get('status') != f'UNIFIED_COM_{pair}_BTL_{pair}_BOOT_VERIFIED' or
            receipt.get('dropped_events') != 0 or receipt.get('com_sha256') != COM_HASH or
            receipt.get('btl_sha256') != BTL_HASH):
        raise ValueError('incomplete boot or wrong game images')
    bindings = {'events_sha256': 'wordram-events.json',
                'input_schedule_sha256': 'guided-inputs.json',
                'core_sha256': 'source/genesis_plus_gx_libretro.dll',
                'hook_sha256': 'hook.dll'}
    for key, filename in bindings.items():
        if receipt.get(key) != digest(run / filename):
            raise ValueError(f'boot binding mismatch: {key}')


def replace_once(path: Path, old: bytes, new: bytes) -> None:
    data = path.read_bytes()
    candidates = [old]
    if b'\r\n' not in old:
        candidates.append(old.replace(b'\n', b'\r\n'))
    for candidate in candidates:
        if data.count(candidate) == 1:
            replacement = new
            if candidate != old:
                replacement = new.replace(b'\n', b'\r\n')
            path.write_bytes(data.replace(candidate, replacement, 1))
            return
    raise ValueError(f'unexpected pinned source content: {path}')


def verify_inputs() -> tuple[dict, dict, Path, Path, bytes]:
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
    for entry in manifest['files']:
        path = DISC / entry['name']
        if path.stat().st_size != entry['length'] or digest(path) != entry['sha256']:
            raise ValueError(f'GX rebuilt media missing or changed: {path.name}')
    if not STATIC_RECEIPT.is_file():
        raise ValueError('GX static gate receipt missing')
    static_receipt = json.loads(STATIC_RECEIPT.read_text(encoding='utf-8'))
    if static_receipt.get('status') != 'STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent':
        raise ValueError('GX static gate receipt is invalid')
    cue = DISC / next(item['name'] for item in manifest['files'] if item['role'] == 'cue_sheet')
    iso = DISC / next(item['name'] for item in manifest['files'] if item['role'] == 'track_1_data')
    inventory = json.loads(INVENTORY.read_text(encoding='utf-8'))
    srun_s = next(item for item in inventory['files'] if item['filename'] == 'SRUN_S.PRG')
    with iso.open('rb') as stream:
        stream.seek(srun_s['lba'] * manifest['disc']['sector_size'])
        canonical = stream.read(srun_s['length'])
    if len(canonical) != 16384 or hashlib.sha256(canonical).hexdigest() != srun_s['sha256']:
        raise ValueError('canonical SRUN_S.PRG slice mismatch')
    return lock, manifest, cue, bios, canonical


def run_trace(max_frames: int, schedule: Path | None = None, *, com10: bool = False) -> dict:
    pair = '10' if com10 else '11'
    if com10 and not schedule:
        raise ValueError('COM_10 requires a guided schedule')
    lock, manifest, cue, bios, canonical = verify_inputs()
    upstream = ROOT / lock['source_repository']
    actual = subprocess.check_output(['git', '-C', str(upstream), 'rev-parse', 'HEAD'], text=True).strip()
    if actual != lock['source_revision']:
        raise ValueError('GX source revision mismatch')
    EVIDENCE.mkdir(parents=True, exist_ok=True)
    run = Path(tempfile.mkdtemp(prefix='run-', dir=EVIDENCE))
    source = run / 'source'
    source.mkdir()
    archive = run / 'source.tar'
    subprocess.run(['git', '-C', str(upstream), 'archive', '--format=tar',
                    '--output=' + str(archive), actual], check=True, timeout=60)
    if digest(archive) != lock['source_archive_sha256']:
        raise ValueError('GX pinned source archive hash mismatch')
    with tarfile.open(archive) as tf:
        tf.extractall(source, filter='data')

    replace_once(source / 'core/debug/cpuhook.h',
                 b'void (*cpu_hook)(hook_type_t type, int width, unsigned int address, unsigned int value);',
                 b'extern void (*cpu_hook)(hook_type_t type, int width, unsigned int address, unsigned int value);')
    replace_once(source / 'core/debug/cpuhook.h',
                 b'  HOOK_VDP_REG  = (1 << 12),\n  HOOK_M68K_REG = (1 << 13),\n',
                 b'  HOOK_VDP_REG  = (1 << 12),\n  HOOK_M68K_REG = (1 << 13),\n\n  // Diagnostic Sub execution and Word-RAM writes.\n  HOOK_M68K_SUB_E = (1 << 14),\n  HOOK_M68K_SUB_W = (1 << 15),\n  HOOK_WORDRAM_DMA = (1 << 16),\n  HOOK_WORDRAM_GFX = (1 << 17),\n  HOOK_WORDRAM_Z80 = (1 << 18),\n')
    replace_once(source / 'core/debug/cpuhook.c',
                 b'void set_cpu_hook(',
                 b'__declspec(dllexport) void set_cpu_hook(')
    replace_once(source / 'core/m68k/s68kcpu.c',
                 b'    /* Save current instruction PC */\n    s68k.prev_pc = REG_PC;\n\n    /* Decode next instruction */',
                 b'    /* Save current instruction PC */\n    s68k.prev_pc = REG_PC;\n\n#ifdef HOOK_CPU\n    /* Trigger Sub-CPU execution hook before decode. */\n    if (UNLIKELY(cpu_hook))\n      cpu_hook(HOOK_M68K_SUB_E, 0, REG_PC, 0);\n#endif\n\n    /* Decode next instruction */')
    replace_once(source / 'core/m68k/s68kcpu.c',
                 b'm68ki_cpu_core s68k;\n',
                 b'm68ki_cpu_core s68k;\n\n#include "gx_wordram_trace_core.inc"\n\n/* Diagnostic export: copy the Sub-CPU Program-RAM banks. */\n__declspec(dllexport) void copy_sub_prg_ram(unsigned char *dst, unsigned int length)\n{\n  unsigned int i;\n\n  if (!dst)\n    return;\n\n  for (i = 0; i < length; i++)\n    dst[i] = s68k.memory_map[i >> 16].base[i & 0xffff];\n}\n')
    shutil.copyfile(WORDRAM_CORE_SOURCE, source / 'core/m68k/gx_wordram_trace_core.inc')
    # The shared CPU header otherwise uses the Main hook ID for both CPUs.
    cpu_header = source / 'core/m68k/m68kcpu.h'
    for width in (1, 2, 4):
        old = f'cpu_hook(HOOK_M68K_W, {width}, address, value);'.encode()
        new = (f'cpu_hook((&m68ki_cpu == &s68k) ? HOOK_M68K_SUB_W : HOOK_M68K_W, '
               f'{width}, address, value);').encode()
        replace_once(cpu_header, old, new)
    # CDC DMA writes do not pass through either CPU's memory hooks.
    gfx = source / 'core/cd_hw/gfx.c'
    for bank in (0, 1, 2):
        target = 'scd.word_ram_2M' if bank == 2 else f'scd.word_ram[{bank}]'
        old = f'    *(uint16 *)({target} + dst_index) = data ;'.encode()
        new = (old + b'\n#ifdef HOOK_CPU\n'
               + f'    if (cpu_hook) cpu_hook(HOOK_WORDRAM_DMA, {bank}, dst_index, data);'.encode()
               + b'\n#endif')
        replace_once(gfx, old, new)
    # gfx_render performs one read-modify-write per output pixel. Capture the
    # completed byte write, including unchanged pixels and address wraparound.
    old = b'    WRITE_BYTE(scd.word_ram_2M, (bufferIndex >> 1) & 0x3ffff, pixel_out);'
    new = (old + b'\n#ifdef HOOK_CPU\n'
           b'    if (cpu_hook) cpu_hook(HOOK_WORDRAM_GFX, 1, (bufferIndex >> 1) & 0x3ffff, pixel_out);'
           b'\n#endif')
    replace_once(gfx, old, new)
    # Z80 banked 68K writes bypass the Main 68000 write hook.
    z80_memory = source / 'core/memz80.c'
    old = b'      address = zbank | (address & 0x7FFF);\n      if (zbank_memory_map[address >> 16].write)'
    new = (b'      address = zbank | (address & 0x7FFF);\n#ifdef HOOK_CPU\n'
           b'      if (cpu_hook && ((address >= 0x200000 && address < 0x240000) || (address >= 0xe00000 && (address & 65535) >= 0xc40c && (address & 65535) < 0xc414)))\n'
           b'        cpu_hook(HOOK_WORDRAM_Z80, 1, address, data);\n#endif\n'
           b'      if (zbank_memory_map[address >> 16].write)')
    replace_once(z80_memory, old, new)
    replace_once(source / 'libretro/link.T',
                 b'global: retro_*;',
                 b'global: retro_*; set_cpu_hook; copy_sub_prg_ram; wordram_trace_mode; wordram_trace_snapshot; wordram_trace_copy_main;')

    env = os.environ.copy()
    toolroot = ROOT / lock['toolchain_root']
    env['PATH'] = str(toolroot / 'bin') + os.pathsep + env.get('PATH', '')
    build = subprocess.run([str(toolroot / 'bin/mingw32-make.exe'), '-f', 'Makefile.libretro',
                            'platform=win', 'HOOK_CPU=1', 'HAVE_CHD=0', 'GIT_VERSION=2499cd3', '-j4'],
                            cwd=source, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=600)
    (run / 'build.log').write_bytes(build.stdout)
    if build.returncode:
        raise ValueError(f'GX core build failed; see {run / "build.log"}')
    core = source / 'genesis_plus_gx_libretro.dll'
    hook = run / 'hook.dll'
    subprocess.run([str(toolroot / 'bin/gcc.exe'), '-shared', '-O2', '-Wl,--no-insert-timestamp',
                    *(['-DTRACE_COM10'] if com10 else []), '-o', str(hook), str(HOOK_SOURCE)], cwd=run, env=env, check=True, timeout=60)
    shutil.copyfile(bios, run / 'bios_CD_J.bin')
    if digest(run / 'bios_CD_J.bin') != lock['bios_sha256']:
        raise ValueError('copied BIOS hash mismatch')

    runner_args = [sys.executable, str(RUNNER), str(run), str(cue), str(core),
                   str(hook), str(bios), str(run), str(max_frames)]
    if schedule is not None:
        schedule = schedule.resolve()
        if not schedule.is_relative_to(ROOT):
            raise ValueError('input schedule must be inside the repository')
        shutil.copyfile(schedule, run / 'guided-inputs.json')
        runner_args.append(str(run / 'guided-inputs.json'))
    runner = subprocess.run(runner_args, capture_output=True, timeout=7200)
    (run / 'runner.log').write_bytes(runner.stdout + runner.stderr)
    if runner.returncode:
        raise ValueError(f'GX Sub-CPU runner failed; see {run / "runner.log"}')
    trace = json.loads((run / 'trace.json').read_text(encoding='utf-8'))
    wordram = trace['wordram_trace']
    if wordram['events_file'] != 'wordram-events.json' or digest(run / wordram['events_file']) != wordram['events_sha256']:
        raise ValueError('Word-RAM event evidence hash mismatch')
    if wordram['selected_file']:
        selected = wordram['selected_file']
        inventory = json.loads(INVENTORY.read_text(encoding='utf-8'))
        entry = next(item for item in inventory['files'] if item['filename'] == selected['name'])
        iso = DISC / next(item['name'] for item in manifest['files'] if item['role'] == 'track_1_data')
        with iso.open('rb') as stream:
            stream.seek(entry['lba'] * manifest['disc']['sector_size'])
            observed_file = stream.read(entry['length'])
        actual_file_hash = hashlib.sha256(observed_file).hexdigest()
        if len(observed_file) != entry['length'] or actual_file_hash != selected['sha256']:
            raise ValueError('requested COM file differs from its inventory hash')
        selected['canonical_iso_sha256'] = actual_file_hash
    module = (run / 'subram-module.bin').read_bytes()
    if len(module) != 0x80000:
        raise ValueError('Sub Program-RAM capture is truncated')
    raw = module[0x10000:0x14000]
    swapped = bytearray(raw)
    swapped[::2], swapped[1::2] = raw[1::2], raw[::2]
    if bytes(swapped) != canonical:
        raise ValueError('observed $010000 image does not match canonical SRUN_S.PRG')

    names = trace['hit_names']
    hits = dict(zip(names, trace['hit_counts']))
    frames = dict(zip(names, trace['hit_frames']))
    input_schedule = (json.loads((run / 'guided-inputs.json').read_text(encoding='utf-8'))
                      if schedule is not None else [[300, 305, 3], [500, 505, 8],
                                                    [17700, 17705, 3], [18600, 18605, 1]])
    expected_inputs = {(frame, button) for start, end, button in input_schedule
                       for frame in range(start, min(end, trace['last_frame']) + 1)}
    observed = {tuple(item) for item in trace['observed_inputs']}
    if observed != expected_inputs:
        raise ValueError('normal controller inputs were not delivered as scheduled')
    base_ok = (hits['srun_entry_010000'] > 0 and hits['srun_010314'] > 0
               and hits['srun_0112d2'] > 0)
    cold_ok = hits['srun_0113a6'] > 0
    if not base_ok:
        raise ValueError('SRUN_S entry or hot routines were not observed')
    boot_validation = None
    if schedule is not None:
        try:
            inventory_by_name = {item['filename']: item for item in json.loads(INVENTORY.read_text(encoding='utf-8'))['files']}
            iso = DISC / next(item['name'] for item in manifest['files'] if item['role'] == 'track_1_data')
            files = []
            with iso.open('rb') as stream:
                for name in (f'COM_{pair}.P', f'BTL_{pair}.D'):
                    item = inventory_by_name[name]
                    stream.seek(item['lba'] * manifest['disc']['sector_size'])
                    files.append(stream.read(item['length']))
            boot_validation = verify_boot(
                json.loads((run / wordram['events_file']).read_text(encoding='utf-8')),
                wordram['dropped_events'], *files,
                (run / 'wordram-btl-request-mainram.bin').read_bytes(),
                (run / 'wordram-header-mainram.bin').read_bytes(),
                (run / 'wordram-after-mainram.bin').read_bytes(), com10=com10)
        except (ValueError, OSError, KeyError, StopIteration) as exc:
            boot_validation = {'status': 'UNIFIED_BOOT_NOT_VERIFIED', 'reason': str(exc)}
        boot_validation.update(core_sha256=digest(core), hook_sha256=digest(hook),
                               last_frame=trace['last_frame'], events_sha256=wordram['events_sha256'],
                               event_count=wordram['event_count'],
                               video_samples_sha256=hashlib.sha256(json.dumps(
                                   trace['video_samples'], sort_keys=True).encode()).hexdigest(),
                               input_schedule_sha256=digest(run / 'guided-inputs.json'),
                               trace_hook_sha256=digest(HOOK_SOURCE),
                               trace_core_sha256=digest(WORDRAM_CORE_SOURCE),
                               validation_source_sha256=digest(ROOT / 'tools/verify_boot_trace.py'),
                               captures={path.name: digest(path) for path in run.glob('wordram-*mainram.bin')})
        if boot_validation['status'] == f'UNIFIED_COM_{pair}_BTL_{pair}_BOOT_VERIFIED':
            verify_capture(run, boot_validation, com10=com10)
        (run / 'validated-boot-receipt.json').write_text(
            json.dumps(boot_validation, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    status = ('SUB-CPU SRUN_S TRACE VERIFIED; ALL THREE ROUTINES REACHED'
              if cold_ok else
              'SUB-CPU SRUN_S TRACE VERIFIED; COLD PATH $0113A6 NOT REACHED')
    receipt = {
        'status': status,
        'module_load_base': 0x010000,
        'module_frame': trace['module_frame'],
        'module_memory_raw_sha256': hashlib.sha256(raw).hexdigest(),
        'module_memory_swapped_sha256': hashlib.sha256(bytes(swapped)).hexdigest(),
        'canonical_srun_s_sha256': hashlib.sha256(canonical).hexdigest(),
        'module_exact': True,
        'hit_names': names,
        'hit_counts': trace['hit_counts'],
        'hit_frames': trace['hit_frames'],
        'low_bootstrap_entry_seen': trace['entry_seen'],
        'hot_routines_reached': {
            'srun_entry_010000': frames['srun_entry_010000'],
            'srun_010314': frames['srun_010314'],
            'srun_0112d2': frames['srun_0112d2'],
        },
        'cold_path_reached': cold_ok,
        'cold_path_frame': frames['srun_0113a6'],
        'cold_path_branch_frame': frames['srun_cold_01138a'],
        'input_schedule': input_schedule,
        'input_schedule_sha256': digest(run / 'guided-inputs.json') if schedule is not None else None,
        'observed_inputs': trace['observed_inputs'],
        'overlay_events': trace['overlay_events'],
        'last_frame': trace['last_frame'],
        'max_frames': max_frames,
        'sub_instructions_executed': trace['sub_total'],
        'source_revision': actual,
        'source_archive_sha256': digest(archive),
        'core_sha256': digest(core),
        'hook_sha256': digest(hook),
        'bios_sha256': digest(bios),
        'runner_sha256': digest(RUNNER),
        'hook_source_sha256': digest(HOOK_SOURCE),
        'wordram_core_source_sha256': digest(WORDRAM_CORE_SOURCE),
        'wordram_report_source_sha256': digest(WORDRAM_REPORT_SOURCE),
        'wordram_trace': trace['wordram_trace'],
        'unified_boot_validation': boot_validation,
        'tool_sha256': digest(Path(__file__)),
        'static_gate_receipt_sha256': digest(STATIC_RECEIPT),
        'static_gate_assembly_units': json.loads(STATIC_RECEIPT.read_text(encoding='utf-8')).get('assembly_units', []),
        'media_sha256': {entry['name']: digest(DISC / entry['name']) for entry in manifest['files']},
        'limitations': (
            'The bounded normal-input run reaches $010000, $010314 and $0112D2. '
            'The $0113A6 tile expander is only called from the record expander cold '
            'path at $01138A; that path is not reached by the fixed schedule and '
            'remains runtime-unobserved. Word-RAM events are bounded and may be '
            'unobserved; unresolved mappings and dropped events are reported. '
            'Static exactness for the $13A6 unit is unchanged.'
        ),
    }
    (run / 'receipt.json').write_text(json.dumps(receipt, indent=2, sort_keys=True) + '\n')
    for entry in manifest['files']:
        if digest(DISC / entry['name']) != entry['sha256']:
            raise ValueError('GX media changed during execution')
    if digest(bios) != lock['bios_sha256']:
        raise ValueError('GX BIOS changed during execution')
    print(f"{status}\nmodule_frame={trace['module_frame']} hits={trace['hit_counts']}\nreceipt={run / 'receipt.json'}")
    return receipt


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-frames', type=int, default=40000)
    parser.add_argument('--require-all', action='store_true',
                        help='fail unless the $0113A6 cold path is also observed')
    parser.add_argument('--schedule', type=Path, help='replay a saved input schedule from this repository')
    parser.add_argument('--require-unified', action='store_true', help='fail if the unified boot proof is incomplete')
    parser.add_argument('--com10', action='store_true', help='watch the Scenario 1 COM_10 and BTL_10 requests')
    args = parser.parse_args()
    pair = '10' if args.com10 else '11'
    receipt = run_trace(args.max_frames, args.schedule, com10=args.com10)
    if args.require_unified and (not receipt['unified_boot_validation'] or
                                 receipt['unified_boot_validation']['status'] != f'UNIFIED_COM_{pair}_BTL_{pair}_BOOT_VERIFIED'):
        print('REQUIRED unified boot proof is incomplete', file=sys.stderr)
        return 4
    if args.require_all and not receipt['cold_path_reached']:
        print('REQUIRED cold path $0113A6 was not reached', file=sys.stderr)
        return 3
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
