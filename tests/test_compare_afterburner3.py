import unittest
from tools.compare_afterburner3 import decode_mode1


class AfterBurnerThreeTrackTests(unittest.TestCase):
    def test_wrong_or_truncated_track_rejected(self):
        with self.assertRaisesRegex(ValueError, 'track size or hash mismatch'):
            decode_mode1(b'')


if __name__ == '__main__':
    unittest.main()
