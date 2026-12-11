"""Track E is limited to a hash-bound, contextual BTL_11 boot observation."""
import hashlib
import json
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from tools import assembly_units, queue, track_e

ROOT = Path(__file__).resolve().parents[1]


@unittest.skipUnless((ROOT / 'extracted/full/files/BTL_11.D').is_file(), 'canonical extracts unavailable')
class TrackETests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.com, cls.btl, cls.srun, cls.evidence = track_e.load_inputs(ROOT)
        cls.code_map = json.loads((ROOT / 'reference/code_map.json').read_text(encoding='utf-8'))
        catalog = json.loads((ROOT / 'reference/ghidra_function_discovery.json').read_text(encoding='utf-8'))
        manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
        image = next(x for x in cls.code_map['images'] if x['file'] == track_e.COM)
        record = next(x for x in catalog['files'] if x['file'] == track_e.COM)
        cls.mapped = track_e.build_map(ROOT, image, record, manifest)

    def binding(self, com=None, btl=None, srun=None, evidence=None, name=track_e.BTL):
        return track_e.validate_binding(track_e.COM, self.com if com is None else com,
                                        name, self.btl if btl is None else btl,
                                        self.srun if srun is None else srun,
                                        self.evidence if evidence is None else evidence)

    def test_observed_binding_and_contextual_vector_slots(self):
        binding = self.binding()
        self.assertEqual(binding['table_pc'], 0x21079a)
        self.assertEqual([s['slot'] for s in binding['slots']], list(range(0, 0x2c, 4)))
        self.assertEqual(len(self.mapped['edges']), 10)
        self.assertEqual(len(self.mapped['bodies']), 9)
        self.assertEqual(self.mapped['mapped_body_bytes'], 1600)
        siblings = self.mapped['sibling_audit']
        self.assertEqual(len(siblings), 30)
        self.assertEqual(sum(item['startup_matches'] for item in siblings), 25)
        self.assertTrue(all(item['status'].startswith('EXCLUDED:') for item in siblings))
        self.assertNotIn(0x4bb6, {edge['site'] for edge in self.mapped['edges']})
        self.assertNotIn(0x4bc6, {edge['site'] for edge in self.mapped['edges']})
        self.assertEqual({row['site'] for row in self.mapped['excluded_sites']}, {0x4bb6, 0x4bc6})

    def test_wrong_file_vendor_or_hash_fail_closed(self):
        for name in ('BTL_10.D', 'BTL_68.D', 'E54_WK.G', 'MSCDM.BIN', 'MSCDS.BIN'):
            with self.subTest(name=name), self.assertRaises(ValueError):
                self.binding(name=name)
        with self.assertRaises(ValueError):
            self.binding(com=self.com[:-1] + bytes([self.com[-1] ^ 1]))
        with self.assertRaises(ValueError):
            self.binding(evidence=self.evidence + b' ')

    def test_device_write_or_wrong_bank_cannot_be_promoted(self):
        for writer in ('cdc', 'cd_graphics'):
            receipt = json.loads(self.evidence)
            receipt['intervening_region_writes'][writer] = 1
            raw = (json.dumps(receipt, sort_keys=True) + '\n').encode()
            with patch.object(track_e, 'EVIDENCE_HASH', hashlib.sha256(raw).hexdigest()):
                with self.subTest(writer=writer), self.assertRaisesRegex(ValueError, 'receipt is incomplete'):
                    self.binding(evidence=raw)
        receipt = json.loads(self.evidence)
        receipt['com_interval_bank_states']['0102a8'] = [['1M', 5, 0]]
        raw = (json.dumps(receipt, sort_keys=True) + '\n').encode()
        with patch.object(track_e, 'EVIDENCE_HASH', hashlib.sha256(raw).hexdigest()):
            with self.assertRaisesRegex(ValueError, 'mode mismatch'):
                self.binding(evidence=raw)

    def test_short_header_and_out_of_bounds_pointer_fail(self):
        with self.assertRaises(ValueError):
            track_e.inspect_header(bytes(39))
        invalid = bytearray(self.btl)
        invalid[:4] = (0x21ffff).to_bytes(4, 'big')
        with self.assertRaises(ValueError):
            track_e.inspect_header(invalid)
        invalid = bytearray(self.btl)
        invalid[0x79a:0x79e] = (0x21ffff).to_bytes(4, 'big')
        changed_hash = hashlib.sha256(invalid).hexdigest()
        receipt = json.loads(self.evidence)
        receipt['btl_sha256'] = changed_hash
        raw = (json.dumps(receipt, sort_keys=True) + '\n').encode()
        with patch.object(track_e, 'BTL_HASH', changed_hash), \
             patch.object(track_e, 'EVIDENCE_HASH', hashlib.sha256(raw).hexdigest()):
            with self.assertRaisesRegex(ValueError, 'vector target outside'):
                self.binding(btl=bytes(invalid), evidence=raw)

    def test_btl_68_header_is_descriptive_only(self):
        path = ROOT / 'extracted/full/files/BTL_68.D'
        if not path.is_file():
            self.skipTest('BTL_68 extract unavailable')
        self.assertEqual(track_e.inspect_header(path.read_bytes())['script_offset'], 0x24)
        with self.assertRaises(ValueError):
            self.binding(btl=path.read_bytes(), name='BTL_68.D')

    def test_claim_assemble_patch_close_round_trip(self):
        current_map = json.loads((ROOT / 'reference/code_map.json').read_text(encoding='utf-8'))
        self.assertIn('track_e', current_map)
        body = next(item for item in current_map['track_e']['bodies'] if item['start'] == 0x8b8)
        raw_map = (ROOT / 'reference/code_map.json').read_bytes()
        item = {'file': track_e.BTL, 'offset': '0x8B8', 'kind': 'track_e_battle_vector',
                'track_e': dict(body, code_map_sha256=hashlib.sha256(raw_map).hexdigest())}
        queue.validate_track_e_claim(item, body['sha256'])
        state = {'claims': {}, 'closed': {}}
        fid = 'BTL_11.D:[0x8B8,extent-pending)'
        args = SimpleNamespace(function_id=fid, owner='test', attempt_id='track-e-test',
                               hypothesis='verified fixture', approach='assembly', toolchain='vasm',
                               target_sha256=body['sha256'], evidence_digest='a' * 64,
                               receipt_sha256='b' * 64, worker_model=None, worker_authorization=None)
        queue.claim_transition(args, state, item, [], [])
        with tempfile.TemporaryDirectory(prefix='track-e-', dir=ROOT / 'build/tmp') as directory:
            temp = Path(directory)
            source = temp / 'vector.asm'
            source.write_text('    org $2108b8\n    bsr.w $210aa6\n    addq.w #1,d1\n'
                              '    move.w #1,$ffcfa6.l\n    bsr.w $2107ea\n    rts\n', encoding='utf-8')
            unit = {'id': 'track-e-fixture', 'file': track_e.BTL, 'file_lba': 42,
                    'start': body['start'], 'end_exclusive': body['end_exclusive'],
                    'length': body['length'], 'sha256': body['sha256'], 'source_path': source,
                    'track_e': {'primary_entry': body['start'], 'receipt_sha256': track_e.EVIDENCE_HASH}}
            track_e.validate_unit(unit, current_map, self.btl)
            with patch.object(assembly_units, 'OUTPUT_ROOT', temp / 'units'):
                assembly_units.assemble_unit(unit)
                payload = assembly_units.output_path_for(unit).read_bytes()
                self.assertEqual(payload, self.btl[body['start']:body['end_exclusive']])
                canonical = bytearray(42 * 2048) + bytearray(self.btl)
                modified = bytearray(canonical)
                offset = 42 * 2048 + body['start']
                modified[offset:offset + len(payload)] = bytes(len(payload))
                source_iso, output_iso = temp / 'input.iso', temp / 'output.iso'
                source_iso.write_bytes(modified)
                unit['disc_offset'] = offset
                assembly_units.insert_units(source_iso, output_iso, [unit])
                self.assertEqual(output_iso.read_bytes(), bytes(canonical))
            iso_hash = hashlib.sha256(canonical).hexdigest()
            manifest = {'files': [{'role': 'track_1_data', 'sha256': iso_hash}]}
            receipt = {'iso': {'sha256': iso_hash}, 'assembly_units': [unit['id']]}
            context = ({(track_e.BTL, body['start'])}, temp / 'gate.json', 'c' * 64,
                       receipt, manifest, {(track_e.BTL, body['start']): unit})
            close = SimpleNamespace(function_id=fid, owner='test', attempt_id='track-e-test',
                                    result='MATCH', evidence='fixture verified', receipt_path=None)
            event = queue.close_transition(close, state, context)
            self.assertEqual(event['result'], 'MATCH')
            self.assertFalse(state['claims'])


if __name__ == '__main__':
    unittest.main()
