import unittest
from tools.compare_robo_aleste import decode_mode1, scan
from tools.compare_vendor_bios import maximal_matches


class CrossTitleScanTests(unittest.TestCase):
    def test_seed_index_agrees_with_naive_scan_for_odd_and_even_matches(self):
        source = bytes(range(80))
        target = b'X' + source[3:60] + b'YY' + source[10:70] + b'Z'
        actual, coverage = scan({'candidate': source}, target)
        expected, searched, skipped = maximal_matches(source, target, 24)
        self.assertEqual(expected, actual['candidate'])
        self.assertEqual({'searched_seeds': searched, 'skipped_low_complexity': skipped}, coverage['candidate'])

    def test_repeated_and_overlapping_matches_agree_with_naive(self):
        source = (b'abcdefgh' * 8) + b'xy'
        target = b'Q' + (b'abcdefgh' * 10) + b'Z'
        actual, _ = scan({'candidate': source}, target)
        expected, _, _ = maximal_matches(source, target, 24)
        self.assertEqual(expected, actual['candidate'])

    def test_low_complexity_seeds_are_counted(self):
        actual, coverage = scan({'candidate': b'A' * 30}, b'A' * 50)
        self.assertEqual([], actual['candidate'])
        self.assertEqual({'searched_seeds': 0, 'skipped_low_complexity': 7}, coverage['candidate'])

    def test_wrong_or_truncated_track_is_rejected(self):
        with self.assertRaisesRegex(ValueError, 'track size or hash mismatch'):
            decode_mode1(b'')


if __name__ == '__main__':
    unittest.main()
