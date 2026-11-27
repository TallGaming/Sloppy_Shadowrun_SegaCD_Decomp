import unittest
from tools.compare_vendor_bios import maximal_matches


class BiosMatchTests(unittest.TestCase):
    def test_odd_offset_full_run_expands_and_deduplicates(self):
        data = b'XYZabcdefghiJKLMN'
        reference = b'?' + data + b'!'
        runs, _, skipped = maximal_matches(data, reference, 6)
        self.assertEqual([(0, 1, len(data))], runs)
        self.assertEqual(0, skipped)

    def test_low_complexity_seed_is_counted_as_skipped(self):
        runs, searched, skipped = maximal_matches(b'AAAAAAAA', b'AAAAAAAA', 4)
        self.assertEqual(([], 0, 5), (runs, searched, skipped))

    def test_distinct_occurrences_are_both_retained(self):
        runs, _, _ = maximal_matches(b'ABCDEFGH', b'xABCDEFGHyABCDEFGHz', 6)
        self.assertEqual([(0, 1, 8), (0, 10, 8)], runs)

    def test_invalid_minimum(self):
        with self.assertRaises(ValueError):
            maximal_matches(b'abc', b'abc', 0)


if __name__ == '__main__':
    unittest.main()
