"""Import existing pinned normal-input GX evidence, without launching an emulator."""
from pathlib import Path
import json
import hashlib
from tools.function_census import _canonical_game_bytes, _strict_decoder
from tools.qualify_genesis_plus_gx import verify_capture
ROOT = Path(__file__).resolve().parents[1]

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def load(p):
    return json.loads(p.read_text(encoding='utf-8'))

def collect(root=ROOT):
    """Recheck receipts, loaded image bytes and delivered inputs; import positives only."""
    blobs, _, manifest = _canonical_game_bytes(root)
    lock = load(root / 'config/genesis_plus_gx.lock.json')
    iso = next((x['sha256'] for x in manifest['files'] if x['role'] == 'track_1_data'))
    md = _strict_decoder()
    captures = []
    excluded = []

    def instruction(name, pc):
        base = 0x10000 if name == 'SRUN_S.PRG' else 0xff0000
        off = pc - base
        i = next(md.disasm(blobs[name][off:off + 12], pc, count=1), None)
        if i is None or i.mnemonic == 'dc.w':
            raise ValueError('trace PC cannot be strictly decoded')
        return [pc, bytes(i.bytes).hex()]
    for p in sorted((root / 'build/runtime/genesis-plus-gx').glob('*/receipt.json')):
        try:
            receipt = load(p)
            h = receipt['hashes']
            folder = p.parent
            if receipt['source_revision'] != lock['source_revision']:
                raise ValueError('source revision is not current pinned GX')
            for basename, key in [('hook.dll', 'hook_sha256'), ('genesis_plus_gx_libretro.dll', 'core_sha256'), ('bios_CD_J.bin', 'bios_sha256')]:
                original = next((Path(k) for k in h if Path(k).name == basename))
                if h[str(original)] != lock[key] or sha(original) != lock[key]:
                    raise ValueError('core/hook differs from pinned lock')
            for file in ['trace.json', 'ram.bin']:
                original = next((k for k in h if Path(k).name == file))
                if sha(folder / file) != h[original]:
                    raise ValueError('trace/RAM receipt hash mismatch')
            media = next((v for k, v in h.items() if k.endswith('.iso')))
            if media != iso:
                raise ValueError('media not canonical ISO')
            for entry in manifest['files']:
                if next((value for key, value in h.items() if Path(key).name == entry['name']), None) != entry['sha256']:
                    raise ValueError('media companion binding differs from manifest')
            trace = load(folder / 'trace.json')
            overlay = blobs['SRUN_A.P']
            pilot = overlay[manifest['pilot']['start']:manifest['pilot']['end_exclusive']]
            verify_capture((folder / 'ram.bin').read_bytes(), trace, overlay, pilot)
            rows = sorted({pc for pc, opcode in trace['trace']})
            captures.append(dict(file='SRUN_A.P', image_sha256=hashlib.sha256(overlay).hexdigest(), receipt=p.relative_to(root).as_posix(), receipt_sha256=sha(p), trace_sha256=sha(folder / 'trace.json'), ram_sha256=sha(folder / 'ram.bin'), core_sha256=lock['core_sha256'], hook_sha256=lock['hook_sha256'], input_schedule=receipt['input_schedule'], entry_pcs=[16711722], instructions=[instruction('SRUN_A.P', pc) for pc in rows], limit='Positive filtered main-CPU pilot capture only; canonical instruction extension bytes inferred from byte-exact loaded overlay, trace records opcode words'))
        except (KeyError, ValueError, StopIteration, FileNotFoundError) as e:
            excluded.append(dict(receipt=p.relative_to(root).as_posix(), reason=str(e)))
    for p in sorted((root / 'build/runtime/subcpu-trace').glob('*/receipt.json')):
        try:
            q = load(p)
            folder = p.parent
            t = load(folder / 'trace.json')
            if q['source_revision'] != lock['source_revision'] or q['tool_sha256'] != sha(root / 'tools/trace_subcpu_gx.py') or q['hook_source_sha256'] != sha(root / 'tools/gx_subcpu_trace_hook.c'):
                raise ValueError('Sub hook/tool/revision binding differs')
            if sha(folder / 'source/genesis_plus_gx_libretro.dll') != q['core_sha256'] or sha(folder / 'hook.dll') != q['hook_sha256']:
                raise ValueError('Sub capture core/hook hashes differ')
            if iso not in q['media_sha256'].values():
                raise ValueError('Sub media not canonical')
            if q['bios_sha256'] != lock['bios_sha256'] or q['source_archive_sha256'] != lock['source_archive_sha256']:
                raise ValueError('Sub BIOS/source archive binding differs')
            if any(q['media_sha256'].get(entry['name']) != entry['sha256'] for entry in manifest['files']):
                raise ValueError('Sub media companion binding differs')
            raw = (folder / 'subram-module.bin').read_bytes()
            segment = raw[0x10000:0x14000]
            guest = bytearray(segment)
            guest[::2], guest[1::2] = (segment[1::2], segment[::2])
            if bytes(guest) != blobs['SRUN_S.PRG'] or hashlib.sha256(segment).hexdigest() != q['module_memory_raw_sha256'] or sha(folder / 'subram-module.bin') != t['module_subram_sha256']:
                raise ValueError('Sub module RAM mismatch')
            expected = {(f, b) for start, b in ((300, 3), (500, 8), (17700, 3), (18600, 1)) for f in range(start, start + 6)}
            if {tuple(x) for x in t['observed_inputs']} != expected:
                raise ValueError('Sub normal-input schedule differs')
            pcs = [pc for index, pc in [(4, 65536), (5, 66324), (6, 70354), (7, 70566)] if t['hit_counts'][index] > 0]
            captures.append(dict(file='SRUN_S.PRG', image_sha256=hashlib.sha256(blobs['SRUN_S.PRG']).hexdigest(), receipt=p.relative_to(root).as_posix(), receipt_sha256=sha(p), trace_sha256=sha(folder / 'trace.json'), ram_sha256=sha(folder / 'subram-module.bin'), core_sha256=q['core_sha256'], hook_sha256=q['hook_sha256'], input_schedule=q['input_schedule'], entry_pcs=[65536], unattributed_bootstrap_pcs=t['initial_pcs'], instructions=[instruction('SRUN_S.PRG', pc) for pc in pcs], limit='Only explicitly instrumented SRUN_S hits with byte-exact module snapshot; low bootstrap hits are not attributed to SRUN_S'))
        except (KeyError, ValueError, StopIteration, FileNotFoundError) as e:
            excluded.append(dict(receipt=p.relative_to(root).as_posix(), reason=str(e)))
    return dict(schema_version=1, canonical_iso_sha256=iso, importer_sha256=sha(root / 'tools/code_map_runtime.py'), pinned_lock_sha256=sha(root / 'config/genesis_plus_gx.lock.json'), captures=captures, excluded_captures=excluded, policy='Positive evidence only. No unobserved-PC absence claim; no new runtime execution performed by this importer.')
if __name__ == '__main__':
    destination = ROOT / 'reference/code_map_trace_evidence.json'
    j = collect()
    destination.write_text(json.dumps(j, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    print('VALIDATED CAPTURES', len(j['captures']), 'EXCLUDED', len(j['excluded_captures']))
    print([(x['file'], len(x['instructions'])) for x in j['captures']])
