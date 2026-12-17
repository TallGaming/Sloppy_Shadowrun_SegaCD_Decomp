"""The COM_11 victory capture grants no sibling or unobserved entries."""
import copy
import json
import unittest
from pathlib import Path

from tools import track_f, victory_trace as victory


class VictoryTrace(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        root = Path(__file__).resolve().parents[1]
        cls.com, cls.btl, _, _ = track_f.load_inputs(root)
        cls.proof = json.loads((root / victory.PROOF).read_bytes())

    def test_observed_edges_only(self):
        edges = victory.resolve(track_f.COM, self.com, self.btl, self.proof)
        self.assertEqual(len(edges), 12)
        self.assertEqual({e['selector'] for e in edges if e['site'] == 0x417a},
                         {0, 1, 2, 3, 7})
        self.assertEqual({e['selector'] for e in edges if e['site'] == 0x15d2},
                         {0xe, 0x27, 0x3b})
        self.assertEqual({e['target'] for e in edges if e['site'] == 0x3bb6},
                         {0xb620, 0xb640})
        self.assertEqual([(e['site'], e['target']) for e in edges if e['site'] in victory.RETURNS],
                         [(0xb43e, 0xa502), (0xb4a6, 0xa502)])
        self.assertEqual(dict(self.proof['resumes']), dict(zip(victory.RESUMES, (7, 90, 6, 59, 1, 1))))

    def test_wrong_image_or_receipt(self):
        for args in [('COM_10.P', self.com, self.btl), (track_f.COM, self.com[:-1], self.btl),
                     (track_f.COM, self.com, self.btl[:-1])]:
            with self.assertRaises(ValueError):
                victory.resolve(*args, self.proof)
        for field in ('input_schedule_sha256', 'dropped_events', 'events_sha256',
                      'video_samples_sha256', 'last_frame', 'event_count'):
            proof = copy.deepcopy(self.proof)
            proof['boot'][field] = 1
            with self.assertRaises(ValueError):
                victory.resolve(track_f.COM, self.com, self.btl, proof)

    def test_missing_or_changed_history(self):
        for section in ('writes', 'resumes', 'edges'):
            proof = copy.deepcopy(self.proof)
            proof[section].pop()
            with self.assertRaises(ValueError):
                victory.resolve(track_f.COM, self.com, self.btl, proof)

    def test_missing_jump_or_partial_overwrite(self):
        for row in [dict(kind='combat_pc', address=0xffb43e, main={'a': [0xffd280, 0, 0xffa502]}),
                    dict(kind='record_write', address=0xffd2b9, width=1)]:
            row.update(sequence=0, frame=135506)
            with self.assertRaises(ValueError):
                victory.collect({}, [row, dict(kind='handler_entry', address=0xffa504)])
