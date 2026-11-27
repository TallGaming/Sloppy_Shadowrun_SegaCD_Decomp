import unittest
from tools.compare_shining_force_cd import decode_mode1


class ShiningTrackTests(unittest.TestCase):
    def test_missing_or_wrong_track_rejected(self):
        with self.assertRaisesRegex(ValueError, 'track size or hash mismatch'):
            decode_mode1(b'')


if __name__ == '__main__':
    unittest.main()
