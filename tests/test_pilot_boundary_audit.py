import unittest
from tools.audit_pilot_boundary import all_offsets


class OccurrenceTests(unittest.TestCase):
    def test_odd_first_occurrence_does_not_hide_later_even_occurrence(self):
        self.assertEqual([1, 6], all_offsets(b'xABCDxABCD', b'ABCD'))

    def test_overlapping_occurrences_are_reported(self):
        self.assertEqual([0, 1, 2], all_offsets(b'AAAA', b'AA'))

    def test_empty_window_is_rejected(self):
        with self.assertRaisesRegex(ValueError, 'empty search window'):
            all_offsets(b'abc', b'')


if __name__ == '__main__':
    unittest.main()
