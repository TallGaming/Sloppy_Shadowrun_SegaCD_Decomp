"""Code-map correctness and failure-boundary tests; no executable inputs mutated."""
import copy
import unittest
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


if __name__ == '__main__':
    unittest.main()
