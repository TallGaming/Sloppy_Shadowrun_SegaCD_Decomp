import unittest
from tools.compare_final_fight_cd import decode_mode1


class FinalFightTrackTests(unittest.TestCase):
    def test_wrong_or_truncated_track_is_rejected(self):
        with self.assertRaisesRegex(ValueError, 'track size or hash mismatch'):
            decode_mode1(b'')


if __name__ == '__main__':
    unittest.main()
