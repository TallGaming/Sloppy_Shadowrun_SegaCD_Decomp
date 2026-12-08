"""Code-map correctness and failure-boundary tests; no executable inputs mutated."""
import copy
import unittest
import json
from pathlib import Path
import tempfile
import sys
from unittest import mock

from tools import code_map as cm


class MappingPrimitives(unittest.TestCase):
    def setUp(self):
        self.md = cm._strict_decoder()

    def test_pc_relative_and_absolute_calls_use_same_file_coordinates(self):
        relative = next(self.md.disasm(bytes.fromhex('6100000a'), 0xff0010))
        absolute = next(self.md.disasm(bytes.fromhex('4eb900ff001c'), 0xff0010))
        self.assertEqual(cm.file_target(relative, 0xff0000), 0x1c)
        self.assertEqual(cm.file_target(absolute, 0xff0000), 0x1c)

    def test_instruction_interior_never_becomes_resume_entry(self):
        self.assertEqual(cm.target_class(1, {0}, {0}, b'\1\1\1\1'), 'instruction_interior')

    def test_partition_is_lossless_and_keeps_unknown_distinct(self):
        rows = cm.partitions(['code', 'code', 'unknown', 'data'], ['body', 'body', 'open', 'name'])
        self.assertEqual([(r['start'], r['end'], r['kind']) for r in rows],
                         [(0, 2, 'code'), (2, 3, 'unknown'), (3, 4, 'data')])

    def fixture(self, prefix='02400001', second=0xff0042):
        raw = bytes.fromhex(prefix + 'e54847f900ff0020267300004ed3')
        image = bytearray(96)
        image[:len(raw)] = raw
        image[32:40] = (0xff0040).to_bytes(4, 'big') + second.to_bytes(4, 'big')
        insns = list(self.md.disasm(raw, 0xff0000))
        return insns, bytes(image)

    def test_bounded_table_resolves_all_slots_not_table_address(self):
        insns, image = self.fixture()
        targets, span, reason = cm.resolve_indirect(insns, len(insns) - 1, image, 0xff0000)
        self.assertEqual(targets, [0xff0040, 0xff0042])
        self.assertEqual(span, (32, 40))
        self.assertIsNone(reason)

    def test_table_base_may_precede_mask_and_mask_hides_older_index_origin(self):
        raw = bytes.fromhex('47f900ff0020424002400001e548267300004ed3')
        image = bytearray(96)
        image[32:40] = bytes.fromhex('00ff004000ff0042')
        insns = list(self.md.disasm(raw, 0xff0000))
        targets, span, reason = cm.resolve_indirect(insns, len(insns) - 1, bytes(image), 0xff0000)
        self.assertEqual(targets, [0xff0040, 0xff0042])
        self.assertEqual(span, (32, 40))
        self.assertIsNone(reason)

    def test_address_register_alias_and_control_displacement(self):
        raw = bytes.fromhex('43f900ff004026494eeb0002')
        insns = list(self.md.disasm(raw, 0xff0000))
        targets, _, reason = cm.resolve_indirect(insns, len(insns) - 1, bytes(96), 0xff0000)
        self.assertEqual(targets, [0xff0042])
        self.assertIsNone(reason)

    def test_bad_slot_or_missing_bound_is_not_guessed(self):
        for prefix, second in [('02400001', 0x1234), ('', 0xff0042)]:
            with self.subTest(prefix=prefix):
                insns, image = self.fixture(prefix, second)
                targets, _, reason = cm.resolve_indirect(insns, len(insns) - 1, image, 0xff0000)
                self.assertFalse(targets)
                self.assertIn('UNRESOLVED', reason)

    def test_disjoint_instruction_ranges_do_not_share_a_slice(self):
        insns, image = self.fixture()
        insns[-1] = next(self.md.disasm(bytes(insns[-1].bytes), insns[-1].address + 8))
        self.assertFalse(cm.resolve_indirect(insns, len(insns) - 1, image, 0xff0000)[0])

    def test_vendor_cfg_terminates_on_loops_and_keeps_invalid_bytes_open(self):
        instructions, _ = cm.vendor_cfg(bytes.fromhex('60fe'), [0])
        self.assertEqual(list(instructions), [0])
        instructions, reasons = cm.vendor_cfg(bytes.fromhex('ffff'), [0])
        self.assertFalse(instructions)
        self.assertIn('UNRESOLVED', reasons[0]['reason'])

    def test_trace_from_another_disc_is_rejected(self):
        with tempfile.TemporaryDirectory() as name:
            root = Path(name)
            (root / 'reference').mkdir()
            (root / 'reference/code_map_trace_evidence.json').write_text(json.dumps({'canonical_iso_sha256': '0' * 64}))
            (root / 'reference/manifest.json').write_text(json.dumps({'files': [{'role': 'track_1_data', 'sha256': '1' * 64}]}))
            with self.assertRaisesRegex(ValueError, 'another canonical ISO'):
                cm.map_traces(root, [], {})

    def test_check_mode_cannot_write_imported_evidence(self):
        with mock.patch.object(sys, 'argv', ['code_map', '--check', '--import-traces']):
            with self.assertRaises(SystemExit) as error:
                cm.main()
        self.assertEqual(error.exception.code, 2)

    def test_recorded_bios_vectors_are_bound_and_do_not_require_a_bios_file(self):
        with tempfile.TemporaryDirectory() as name:
            root = Path(name)
            (root / 'reference').mkdir()
            path = root / 'reference/code_map_bios_vectors.json'
            vectors = {'sha256': 'a' * 64, 'length': 8,
                       'initial_sp_be32': 123, 'reset_pc_be32': 456}
            path.write_text(json.dumps({'schema_version': 1, 'owned_bios': vectors}))
            bindings = {}
            result = cm.recorded_bios_vectors(root, {'bios_sha256': 'a' * 64}, bindings)
            self.assertEqual(result['initial_sp_be32'], 123)
            self.assertIn('not read or reverified', result['evidence'])
            self.assertEqual(bindings['reference/code_map_bios_vectors.json'], cm.sha(path.read_bytes()))
            with self.assertRaisesRegex(ValueError, 'does not match the BIOS lock'):
                cm.recorded_bios_vectors(root, {'bios_sha256': 'b' * 64}, {})
            vectors['reset_pc_be32'] = -1
            path.write_text(json.dumps({'schema_version': 1, 'owned_bios': vectors}))
            with self.assertRaisesRegex(ValueError, 'invalid recorded BIOS vector'):
                cm.recorded_bios_vectors(root, {'bios_sha256': 'a' * 64}, {})


class CanonicalBaseline(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.report = cm.build(stage='baseline')

    def test_measured_user_baseline(self):
        for key, value in cm.EXPECTED.items():
            self.assertEqual(self.report['baseline'][key], value, key)
        self.assertEqual(self.report['byte_identical_game_images'], [
            ['COM_23.P', 'COM_24.P'], ['COM_42.P', 'COM_43.P', 'COM_44.P'],
            ['COM_53.P', 'COM_54.P', 'COM_74.P']])

    def test_every_byte_has_exactly_one_region(self):
        for image in self.report['images']:
            cursor = 0
            for region in image['regions']:
                self.assertEqual(region['start'], cursor)
                self.assertGreater(region['end'], cursor)
                self.assertTrue(region['evidence'])
                cursor = region['end']
            self.assertEqual(cursor, image['length'])

    def test_input_drift_is_rejected_before_mapping(self):
        original = cm.read_json
        def read(path):
            value = original(path)
            if path.name == 'function_census.json':
                value = copy.deepcopy(value)
                value['inputs']['manifest_sha256'] = '0' * 64
            return value
        with mock.patch.object(cm, 'read_json', side_effect=read):
            with self.assertRaisesRegex(ValueError, 'census input hash mismatch'):
                cm.build(stage='baseline')


class TypedSourceMapping(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.report = cm.build(stage='d')

    def test_typed_pilot_data_is_not_exported_as_instructions(self):
        image = next(i for i in self.report['images'] if i['file'] == 'SRUN_A.P')
        exported = next(i for i in cm.exports(self.report)['images'] if i['file'] == image['file'])
        manifest = cm.read_json(cm.ROOT / 'reference/manifest.json')
        for span in manifest['pilot']['spans']:
            if not span['kind'].startswith('code'):
                for pc in exported['instruction_pc_list'] + exported['pc_list']:
                    self.assertFalse(span['start'] <= pc - image['load_base'] < span['end_exclusive'])
        self.assertTrue(image['catalog_instruction_offsets_reclassified_by_typed_source'])

    def test_maintained_source_inputs_are_bound_and_baseline_stays_separate(self):
        manifest = cm.read_json(cm.ROOT / 'reference/manifest.json')
        for unit in manifest['assembly_units']:
            self.assertEqual(self.report['inputs'][unit['authored_source']],
                             cm.sha((cm.ROOT / unit['authored_source']).read_bytes()))
        self.assertEqual(self.report['baseline']['distinct_instruction_keys'], 72543)
        self.assertGreater(self.report['mapped_distinct_instruction_keys'], 72543)

    def test_layout_families_and_unknowns_have_review_evidence(self):
        for image in self.report['images']:
            for entry in image['entries']:
                if entry['root_status'].startswith('SUPPORTED'):
                    self.assertNotIn('unresolved_reason', entry)
                    self.assertNotIn('retry_trigger', entry)
        self.assertEqual({f['size_routine_file_offset'] for f in self.report['overlay_layout_families']},
                         {0x2d12, 0x2fb6, 0x34a8, 0x3a4a})
        for image in self.report['images']:
            for region in image['regions']:
                if region['kind'] == 'unknown':
                    self.assertEqual(region['status'], 'UNRESOLVED')
                    self.assertTrue(region['retry_trigger'])
            for target in image['unresolved_direct_targets']:
                self.assertTrue(target['reason'])
                self.assertTrue(target['retry_trigger'])
        self.assertEqual(sum(self.report['summary']['original_unrooted_entry_dispositions'].values()), 4222)

    def test_copy_size_routines_are_proven_code_and_not_residual_gaps(self):
        for family in self.report['overlay_layout_families']:
            image = next(i for i in self.report['images'] if i['file'] == family['representative'])
            pc = image['load_base'] + family['size_routine_file_offset']
            self.assertIn(pc, image['instruction_starts'])
            self.assertTrue(any(e['pc'] == pc and 'function' in e['kinds'] for e in image['entries']))

    def test_recipe_pc_lists_match_upstream_root_field_contract(self):
        for row in cm.exports(self.report)['images']:
            fields = row['instruction_recipe_root_fields']
            self.assertEqual(fields['roots_encoding'], 'pc_list')
            self.assertEqual(fields['required_entries'], len(set(fields['roots'])))
            self.assertTrue(all(not pc & 1 and row['load_base'] <= pc for pc in fields['roots']))


if __name__ == '__main__':
    unittest.main()
