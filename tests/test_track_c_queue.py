"""Track C2 proof, queue, and assembly round-trip regressions."""
from __future__ import annotations

import argparse
import copy
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import assembly_units, build_function_queue, code_map, queue, track_d
from tools.function_census import _strict_decoder


ROOT = Path(__file__).resolve().parents[1]


def json_bytes(value):
    return (json.dumps(value, indent=2) + "\n").encode("utf-8")


class TrackC2QueueTests(unittest.TestCase):
    def setUp(self):
        scratch = ROOT / "build/tmp"
        scratch.mkdir(parents=True, exist_ok=True)
        self.temp = tempfile.TemporaryDirectory(dir=scratch)
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        for path in ("reference", "config", "docs", "tools", "src", "extracted/full/files"):
            (self.root / path).mkdir(parents=True, exist_ok=True)
        self.vasm = assembly_units._assembler()
        self.make_fixture()

    def put(self, path, data):
        (self.root / path).write_bytes(data)

    def make_fixture(self):
        layout = code_map.RECORD_CALLBACK_LAYOUTS[0]
        base, pool = 0xFF0000, 0x100
        blob = bytearray(0x300)
        blob[0x20:0x24] = bytes.fromhex("70014e75")
        blob[0x40:0x46] = bytes.fromhex("660870024e75")
        blob[0x46:0x4A] = bytes.fromhex("11223344")
        blob[0x4A:0x4E] = bytes.fromhex("70034e75")
        for offset, value in ((pool, layout['scheduler']),
                              (pool + layout['primary_offset'], layout['primary']),
                              (pool + layout['secondary_offset'], layout['secondary'])):
            blob[offset:offset + len(value)] = value
        helper = pool + layout['primary_offset']
        producers = []
        for offset, target in ((0x80, 0x20), (0x90, 0x40)):
            lea = bytes.fromhex("43f9") + (base + target).to_bytes(4, "big")
            call_offset = offset + len(lea)
            call = bytes.fromhex("6100") + (helper - call_offset - 2).to_bytes(2, "big", signed=True)
            blob[offset:call_offset + len(call)] = lea + call
            producers.append((offset, call_offset, lea, call))
        self.blob = bytes(blob)
        image_hash = track_d.digest(self.blob)
        binding = dict(id="fixture-pool", image_sha256=image_hash, pool_address=layout['pool'],
            scheduler_pool_file_offset=pool, scheduler_call_file_offset=pool + layout['call_offset'],
            scheduler_instruction_bytes=layout['scheduler'].hex(),
            primary_helper_file_offset=helper, primary_instruction_bytes=layout['primary'].hex(), primary_verified=True,
            secondary_helper_file_offset=pool + layout['secondary_offset'],
            secondary_instruction_bytes=layout['secondary'].hex(), secondary_verified=True,
            status="REGISTRATION_PATHS_VERIFIED")
        ranges = [[[0x20, 0x24]], [[0x40, 0x46], [0x4A, 0x4E]]]
        edges, entries = [], []
        for index, (target, producer, cfg) in enumerate(zip((0x20, 0x40), producers, ranges)):
            pos, call_pos, lea, call = producer
            edge_id = f"fixture-edge-{index}"
            edges.append(dict(id=edge_id, binding_id=binding['id'], image_sha256=image_hash,
                target_file_offset=target, producer_file_offset=pos, producer_instruction_bytes=lea.hex(),
                call_file_offset=call_pos, call_instruction_bytes=call.hex(), helper_file_offset=helper,
                scheduler_call_file_offset=binding['scheduler_call_file_offset'], cfg_ranges=cfg,
                status="POSSIBLE_TARGET_CFG_VERIFIED"))
            entries.append(dict(file_offset=target, kinds=['indirect_target'], record_callback_edge_ids=[edge_id]))
        starts = {0x20, 0x22, 0x40, 0x42, 0x44, 0x4A, 0x4C, 0x80, 0x86, 0x90, 0x96}
        md = _strict_decoder()
        for offset, value in ((pool, layout['scheduler']), (helper, layout['primary']),
                              (pool + layout['secondary_offset'], layout['secondary'])):
            for insn in code_map.strict_block(self.blob, offset, offset + len(value), base, md):
                starts.add(insn.address - base)
        self.image = dict(file="TEST.P", sha256=image_hash, load_base=base,
            instruction_starts=sorted(base + pos for pos in starts), entries=entries,
            regions=[dict(start=0, end=len(blob), kind='code')],
            record_callback_resolution=dict(bindings=[binding], possible_edges=edges))
        self.catalog_record = dict(file="TEST.P", input_sha256=image_hash, file_length=len(blob), functions=[])
        self.catalog = {"files": [self.catalog_record]}
        iso = bytes(4096) + self.blob
        self.iso = self.root / "fixture.iso"
        self.iso.write_bytes(iso)
        self.inventory = {"files": [dict(filename="TEST.P", lba=2, offset=4096,
                                          length=len(blob), sha256=image_hash)]}
        self.manifest = dict(disc={"sector_size": 2048}, files=[dict(role="track_1_data", sha256=track_d.digest(iso))],
                             assembly_units=[])
        self.put("extracted/full/files/TEST.P", self.blob)
        self.put("reference/inventory.json", json_bytes(self.inventory))
        self.put("reference/ghidra_function_discovery.json", json_bytes(self.catalog))
        self.put("reference/function_census.json", json_bytes({}))
        self.put("reference/manifest.json", json_bytes(self.manifest))
        self.put("tools/code_map.py", b"fixture map tool\n")
        self.put("tools/track_d.py", b"fixture track d tool\n")
        paths = ("reference/inventory.json", "reference/ghidra_function_discovery.json",
                 "reference/function_census.json", "reference/manifest.json", "tools/code_map.py", "tools/track_d.py")
        self.map = dict(images=[self.image], inputs={path: track_d.digest((self.root / path).read_bytes()) for path in paths})
        self.put("reference/code_map.json", json_bytes(self.map))
        self.result = {"queue": [], "accepted_coverage": [], "method": "fixture"}
        build_function_queue.attach_track_c2(self.result, {"TEST.P": self.blob}, self.root)
        self.put("reference/function_queue.json", json_bytes(self.result))

    def context(self, image=None, blob=None, catalog=None, manifest=None):
        return build_function_queue.TrackC2Image(image or self.image, blob or self.blob,
                                                 catalog or self.catalog_record, manifest or self.manifest)

    def test_deterministic_proved_callbacks_and_historical_counts(self):
        again = {"queue": [], "accepted_coverage": [], "method": "fixture"}
        build_function_queue.attach_track_c2(again, {"TEST.P": self.blob}, self.root)
        self.assertEqual(self.result, again)
        self.assertEqual(["0x20", "0x40"], [item['offset'] for item in again['queue']])
        self.assertEqual([1, 2], [len(item['track_c2']['ranges']) for item in again['queue']])
        current = json.loads((ROOT / "reference/code_map.json").read_text(encoding="utf-8"))
        self.assertEqual(current['baseline_expected'], current['baseline'])
        self.assertEqual(21479, current['baseline']['catalog_entries'])
        self.assertEqual(3320, current['baseline']['exact_distinct_bodies'])

    def test_legacy_map_stage_keeps_its_catalog_only_baseline(self):
        # Earlier stages intentionally omit callback evidence, even when a
        # later-stage manifest contains a verified callback unit.
        catalog = dict(self.catalog, schema_version=2)
        self.put('reference/ghidra_function_discovery.json', json_bytes(catalog))
        manifest = dict(self.manifest, assembly_units=[dict(file='TEST.P', track_c2={'callback_edge_ids': ['fixture-edge-0']})])
        self.put('reference/manifest.json', json_bytes(manifest))
        inv_hash = track_d.digest((self.root / 'reference/inventory.json').read_bytes())
        catalog_hash = track_d.digest((self.root / 'reference/ghidra_function_discovery.json').read_bytes())
        manifest_hash = track_d.digest((self.root / 'reference/manifest.json').read_bytes())
        census = {'inputs': {'inventory_sha256': inv_hash, 'ghidra_catalog_sha256': catalog_hash,
                             'manifest_sha256': manifest_hash}}
        self.put('reference/function_census.json', json_bytes(census))
        audit_path = self.root / code_map.INPUTS[4]
        audit_path.parent.mkdir(parents=True, exist_ok=True)
        audit_path.write_bytes(json_bytes({'inputs': {code_map.INPUTS[0]: inv_hash, code_map.INPUTS[1]: catalog_hash}}))
        with mock.patch.object(code_map, '_canonical_game_bytes', return_value=({'TEST.P': self.blob}, {}, manifest)), \
             mock.patch.object(code_map, 'EXPECTED', {}):
            report = code_map.build(self.root, stage='baseline')
        self.assertEqual(0, report['baseline'].get('catalog_entries', 0))
        self.assertNotIn('record_callback_resolution', report['images'][0])

    def test_claim_assemble_patch_and_close_both_callback_shapes(self):
        items = self.result['queue']
        queue_paths = dict(ROOT=self.root, QUEUE=self.root / 'reference/function_queue.json',
                           STATE=self.root / 'config/state.json', LOG=self.root / 'config/attempts.jsonl',
                           DOCS=self.root / 'docs')
        sources = ["        org $ff0020\nstart:  moveq #1,d0\n        rts\n",
                   "        org $ff0040\nstart:  bne.b other\n        moveq #2,d0\n        rts\n"
                   "        ds.b 4\nother:  moveq #3,d0\n        rts\n"]
        claims = [dict(function_id=queue.fid(item), owner="fixture", attempt_id=f"fixture-{index}",
                       hypothesis="proved callback", approach="native assembly", toolchain="pinned vasm",
                       target_sha256=item['track_c2']['sha256'], evidence_digest="b" * 64,
                       receipt_sha256="c" * 64) for index, item in enumerate(items)]
        spec = self.root / 'config/batch.json'
        spec.write_bytes(json_bytes(claims))
        with mock.patch.multiple(queue, **queue_paths), \
             mock.patch.object(assembly_units, 'REPO_ROOT', self.root), \
             mock.patch.object(assembly_units, 'OUTPUT_ROOT', self.root / 'build/units'), \
             mock.patch.object(assembly_units, '_assembler', return_value=self.vasm):
            queue.command_claim_batch(argparse.Namespace(spec=str(spec)))
            units = []
            for index, (item, source) in enumerate(zip(items, sources)):
                b = item['track_c2']
                source_name = f"src/fixture_{index}.asm"
                self.put(source_name, source.encode('utf-8'))
                unit = dict(id=f"fixture-{index}", file="TEST.P", file_lba=2,
                    start=b['ranges'][0]['start'], end_exclusive=b['ranges'][-1]['end_exclusive'],
                    primary_entry=b['primary_entry'], image_sha256=b['image_sha256'], length=b['length'],
                    sha256=b['sha256'], authored_source=source_name,
                    track_c2={'callback_edge_ids': b['callback_edge_ids']})
                if len(b['ranges']) > 1 or len(b['entries']) > 1:
                    unit.update(ranges=b['ranges'], entries=b['entries'], cross_range_edges=b['cross_range_edges'])
                units.append(unit)
            self.manifest['assembly_units'] = units
            self.put('reference/manifest.json', json_bytes(self.manifest))
            loaded = assembly_units.load_units(self.manifest)
            for unit in loaded:
                assembly_units.assemble_unit(unit)
                receipt = assembly_units.verify_unit(unit, self.manifest, self.iso, self.inventory)
                self.assertIn('MATCH VERIFIED', receipt['status'])
            damaged = bytearray(self.iso.read_bytes())
            for unit in loaded:
                parts = unit.get('ranges', [dict(start=unit['start'], end_exclusive=unit['end_exclusive'])])
                for part in parts:
                    for n in range(part['start'], part['end_exclusive']):
                        damaged[4096 + n] ^= 0xFF
            original, rebuilt = self.root / 'damaged.iso', self.root / 'rebuilt.iso'
            original.write_bytes(damaged)
            assembly_units.insert_units(original, rebuilt, [dict(u, disc_offset=4096 + u['start']) for u in loaded])
            self.assertEqual(self.iso.read_bytes(), rebuilt.read_bytes())
            gate = self.root / 'gate.json'
            gate.write_bytes(json_bytes(dict(status="STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent",
                assembly_units=[u['id'] for u in units], iso={'sha256': self.manifest['files'][0]['sha256']})))
            closes = [dict(function_id=row['function_id'], owner=row['owner'], attempt_id=row['attempt_id'],
                           result='MATCH', evidence='fixture bytes verified', receipt_path=str(gate)) for row in claims]
            spec.write_bytes(json_bytes(closes))
            queue.command_close_batch(argparse.Namespace(spec=str(spec)))
            self.assertEqual({}, queue.load_state()['claims'])
            self.assertEqual(2, len(queue.load_state()['closed']))

    def test_direct_jump_to_authenticated_alternate_entry(self):
        blob = self.blob[:0x20] + bytes.fromhex('4efa002a') + self.blob[0x24:]
        image = copy.deepcopy(self.image)
        digest = image['sha256'] = track_d.digest(blob)
        catalog = dict(self.catalog_record, input_sha256=digest)
        for rows in image['record_callback_resolution'].values():
            for row in rows:
                row['image_sha256'] = digest
        sha = track_d.digest(blob[0x4a:0x4e])
        unit = dict(id='tail', file='TEST.P', start=0x4a, end_exclusive=0x4e, length=4,
                    entries=[0x4a, 0x4c], primary_entry=0x4a, sha256=sha, image_sha256=digest,
                    ranges=[dict(start=0x4a, end_exclusive=0x4e, sha256=sha)])
        manifest = dict(assembly_units=[unit])

        def body(**kwargs):
            return self.context(image, blob, catalog, manifest).body(0x20, **kwargs)

        self.assertEqual(4, body()['length'])
        with self.assertRaises(build_function_queue.TrackC2Rejected):
            body(ignore_unit_id='tail')
        unit['sha256'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'SHA-256'):
            body()
        unit['sha256'] = sha
        image['instruction_starts'].remove(image['load_base'] + 0x4c)
        with self.assertRaisesRegex(build_function_queue.TrackC2Rejected, 'mapped'):
            body()

    def test_unproved_unmapped_and_overlapping_targets_are_rejected(self):
        with self.assertRaises(build_function_queue.TrackC2Rejected):
            self.context().body(0x22)
        image = copy.deepcopy(self.image)
        image['instruction_starts'].remove(image['load_base'] + 0x20)
        with self.assertRaises(build_function_queue.TrackC2Rejected):
            self.context(image=image).body(0x20)
        manifest = {'assembly_units': [dict(id='prior', file='TEST.P', start=0x46, end_exclusive=0x48)]}
        # The helper fits in the reservation. Moving it onto the entry
        # instruction must still fail before enrollment.
        body = self.context(manifest=manifest).body(0x40)
        self.assertEqual(body['primary_entry'], 0x40)
        manifest['assembly_units'][0].update(start=0x40, end_exclusive=0x42)
        with self.assertRaisesRegex(build_function_queue.TrackC2Rejected, 'overlaps'):
            self.context(manifest=manifest).body(0x40)

    def test_stale_map_hash_and_bad_producer_are_rejected(self):
        item = self.result['queue'][0]
        with mock.patch.object(queue, 'ROOT', self.root):
            self.put('reference/code_map.json', json_bytes(dict(self.map, extra='stale')))
            with self.assertRaisesRegex(ValueError, 'stale Track C2'):
                queue.validate_track_c2_claim(item, item['track_c2']['sha256'])
        image = copy.deepcopy(self.image)
        image['record_callback_resolution']['possible_edges'][0]['target_file_offset'] = 0x40
        with self.assertRaises(ValueError):
            self.context(image=image).body(0x20)

    def test_invalid_decode_gap_write_and_vendor_are_rejected(self):
        blob = bytearray(self.blob)
        blob[0x20:0x22] = bytes.fromhex('4afc')
        blob = bytes(blob)
        digest = track_d.digest(blob)
        image, catalog = copy.deepcopy(self.image), dict(self.catalog_record, input_sha256=digest)
        image['sha256'] = digest
        for edge in image['record_callback_resolution']['possible_edges']:
            edge['image_sha256'] = digest
        for binding in image['record_callback_resolution']['bindings']:
            binding['image_sha256'] = digest
        with self.assertRaises(build_function_queue.TrackC2Rejected):
            self.context(image=image, blob=blob, catalog=catalog).body(0x20)
        body = self.context().body(0x40)
        unit = dict(file='TEST.P', start=0x40, end_exclusive=0x4E, primary_entry=0x40,
                    length=body['length'], sha256=body['sha256'], image_sha256=body['image_sha256'],
                    ranges=body['ranges'], entries=body['entries'])
        with self.assertRaisesRegex(ValueError, 'gap'):
            track_d.validate_placeholder(unit, self.blob[0x40:0x4E])
        vendor = dict(self.image, file='MSCDM.BIN')
        with self.assertRaisesRegex(ValueError, 'vendor'):
            self.context(image=vendor).body(0x20)
        vendor = dict(self.image, file='MSCDS.BIN')
        with self.assertRaisesRegex(ValueError, 'vendor'):
            self.context(image=vendor).body(0x20)


if __name__ == '__main__':
    unittest.main()
