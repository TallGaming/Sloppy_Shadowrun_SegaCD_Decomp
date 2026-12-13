"""Context and fail-closed checks for COM_11 observed dispatches."""
import copy
import json
import unittest
from pathlib import Path

from tools import track_f as f

ROOT = Path(__file__).resolve().parents[1]


class TraceEdges(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.com, cls.btl, _, _ = f.load_inputs(ROOT)
        cls.proof = json.loads((ROOT / f.EVIDENCE).read_bytes())

    def test_extended_combat_capture(self):
        from tools import combat_trace as c
        proof = json.loads((ROOT / c.PROOF).read_bytes())
        edges = c.resolve(f.COM, self.com, self.btl, proof)
        self.assertEqual(len({edge['target'] for edge in edges}), 69)
        self.assertEqual(sum(frame > c.CHECKPOINT for frame in proof['visits_401e']), 70)
        for name, com, btl in [('COM_10.P', self.com, self.btl),
                               (f.COM, self.com[:-1], self.btl), (f.COM, self.com, self.btl[:-1])]:
            with self.assertRaises(ValueError):
                c.resolve(name, com, btl, proof)
        for field in ('input_schedule_sha256', 'dropped_events', 'events_sha256', 'last_frame'):
            altered = copy.deepcopy(proof)
            altered['boot'][field] = 1
            with self.assertRaises(ValueError):
                c.resolve(f.COM, self.com, self.btl, altered)
        proof['calls'][0][3] += 2
        with self.assertRaises(ValueError):
            c.resolve(f.COM, self.com, self.btl, proof)

    def test_scheduler_targets_after_frame_143320(self):
        from tools import combat_trace as c
        proof = json.loads((ROOT / c.PROOF).read_bytes())
        edges = c.resolve(f.COM, self.com, self.btl, proof)
        self.assertEqual({e['target'] for e in edges if e['frame'] > 143320}, {
            0x67f0, 0x42f6, 0x6804, 0x6858, 0x6880, 0x6896, 0x689e, 0x68b4,
            0x68ca, 0x68da, 0x707c, 0x690a, 0x75d2, 0x6a2e, 0x6a90, 0x6a98,
            0x6ab0, 0x6ad2, 0x6afa, 0x6b06, 0x6b5a, 0x6b66, 0x74be, 0x6b8e})
        self.assertTrue(all(e['site'] == 0x3bb6 for e in edges))

    def test_observed_targets(self):
        edges = f.resolve(f.COM, self.com, self.btl, self.proof)
        self.assertEqual(len(edges), 29)
        self.assertEqual({e["target"] for e in edges if e["site"] == 0x3bb6},
                         {0x927e, 0x95c6, 0x9338, 0x8ad2})
        self.assertEqual({e["target"] for e in edges if e["site"] == 0x8a78},
                         {0x8a8c, 0xa4d2, 0xa5e8})
        self.assertIn(dict(site=0x15d2, target=0x2102, selector=33), edges)

    def test_queue_requires_observed_handler_and_exact_hash(self):
        from tools.queue import validate_track_f_claim
        item = dict(file=f.COM, offset='0x8A8C')
        good = f.digest(self.com[0x8a8c:0x8ace])
        validate_track_f_claim(item, good)
        with self.assertRaises(ValueError):
            validate_track_f_claim(item, '0' * 64)
        with self.assertRaises(ValueError):
            validate_track_f_claim(dict(item, file='COM_10.P'), good)

    def test_boot_context(self):
        for name, com, btl in [("COM_10.P", self.com, self.btl),
                               (f.COM, self.com[:-1], self.btl),
                               (f.COM, self.com, self.btl[:-1])]:
            with self.assertRaises(ValueError):
                f.resolve(name, com, btl, self.proof)
        for key in ("dropped_events", "events_sha256", "core_sha256", "input_schedule_sha256"):
            proof = copy.deepcopy(self.proof)
            proof["boot"][key] = 1
            with self.assertRaises(ValueError):
                f.resolve(f.COM, self.com, self.btl, proof)

    def test_missing_or_mutated_fetch_selector_and_record(self):
        for section in ("scripts", "selectors"):
            for index in range(4):
                proof = copy.deepcopy(self.proof)
                proof[section][0][index] ^= 1
                with self.assertRaises(ValueError):
                    f.resolve(f.COM, self.com, self.btl, proof)
            proof = copy.deepcopy(self.proof)
            proof[section].pop()
            with self.assertRaises(ValueError):
                f.resolve(f.COM, self.com, self.btl, proof)
        for field in self.proof["scheduler"]:
            proof = copy.deepcopy(self.proof)
            proof["scheduler"][field] += 1
            with self.assertRaises(ValueError):
                f.resolve(f.COM, self.com, self.btl, proof)

    def test_missing_or_wrong_handler(self):
        for events in ([{}], [{}, dict(kind="handler_entry", address=2)]):
            with self.assertRaises(ValueError):
                f.check_entry(events, dict(sequence=0), 1, 1)
        with self.assertRaises(ValueError):
            f.check_record([])
