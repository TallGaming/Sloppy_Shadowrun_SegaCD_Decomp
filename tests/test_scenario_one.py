"""Second battle evidence must not redefine a matched Track D unit."""
import copy
import json
import unittest
from pathlib import Path

from tools import scenario_one as battle, track_d, track_e

ROOT = Path(__file__).resolve().parents[1]


class SecondBattle(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.com, cls.btl, _, cls.proof = battle.load_inputs(ROOT)
        cls.mapped = json.loads((ROOT / 'reference/code_map.json').read_bytes())
        cls.image = next(i for i in cls.mapped['images'] if i['file'] == battle.COM)
        cls.starts = {pc - battle.RAM for pc in cls.image['instruction_starts']}
        units = json.loads((ROOT / 'reference/manifest.json').read_bytes())['assembly_units']
        cls.unit = next(u for u in units if u['file'] == battle.COM and u['start'] == 0x9900)

    def test_internal_resumes(self):
        body = next(b for b in self.image['track_d_bodies'] if b['primary_entry'] == 0x9900)
        self.assertEqual([e['offset'] for e in body['entries']], [0x9900, 0x9910])
        resumes = self.mapped['scenario_one']['internal_resumes']
        self.assertEqual([e['offset'] for e in resumes if e['unit'] == self.unit['id']],
                         [0x9a82, 0x9aac])

    def test_invalid_resume(self):
        for pc, observed in [(0x9a83, {0x9a83}), (0x9aac, set()), (0x9900, {0x9900})]:
            with self.assertRaises(ValueError):
                track_d.internal_resume(self.unit, self.com, pc, observed, self.starts)
        with self.assertRaises(ValueError):
            track_d.internal_resume(self.unit, self.com, 0x9aac, {0x9aac}, set())

    def test_gap_is_not_an_internal_entry(self):
        unit = copy.deepcopy(self.unit)
        pieces = [(0x9900, 0x9a82), (0x9aac, 0x9ae2)]
        unit['ranges'] = [dict(start=a, end_exclusive=b, sha256=track_d.digest(self.com[a:b]))
                          for a, b in pieces]
        data = b''.join(self.com[a:b] for a, b in pieces)
        unit.update(length=len(data), sha256=track_d.digest(data))
        self.assertEqual(track_d.check_hashes(unit, self.com), pieces)
        with self.assertRaises(ValueError):
            track_d.internal_resume(unit, self.com, 0x9a82, {0x9a82}, self.starts)

    def test_dispatches(self):
        edges = battle.resolve(battle.COM, self.com, self.btl, self.proof)
        self.assertEqual(len(edges), 128)
        self.assertIn(dict(site=0x3bb6, target=0x9210, selector=None), edges)
        self.assertIn(dict(site=0x8a78, target=0xb106, selector=4), edges)

    def test_wrong_media(self):
        for name, com, btl in [('COM_11.P', self.com, self.btl),
                               (battle.COM, self.com[:-1], self.btl),
                               (battle.COM, self.com, self.btl[:-1])]:
            with self.assertRaises(ValueError):
                battle.resolve(name, com, btl, self.proof)
        with self.assertRaises(ValueError):
            track_e.for_file('BTL_12.D')

    def test_mutated_capture(self):
        for key in ('input_schedule_sha256', 'dropped_events', 'events_sha256', 'ffcea2', 'ffc40c'):
            proof = copy.deepcopy(self.proof)
            proof['boot'][key] = 1
            with self.assertRaises(ValueError):
                battle.resolve(battle.COM, self.com, self.btl, proof)
        for key in ('scripts', 'selectors', 'calls'):
            proof = copy.deepcopy(self.proof)
            proof[key].pop()
            with self.assertRaises(ValueError):
                battle.resolve(battle.COM, self.com, self.btl, proof)

    def test_vectors(self):
        result = self.mapped['scenario_one']
        self.assertEqual(len(result['bodies']), 9)
        self.assertEqual(result['mapped_body_bytes'], 1600)
        self.assertTrue(all(row['target_file'] == battle.BTL for row in result['edges']))
        body = result['bodies'][0]
        unit = dict(body, file=battle.BTL,
                    track_e=dict(primary_entry=body['start'], receipt_sha256=battle.EVIDENCE_HASH))
        track_e.validate_unit(unit, self.mapped, self.btl)
        unit['track_e']['receipt_sha256'] = track_e.EVIDENCE_HASH
        with self.assertRaises(ValueError):
            track_e.validate_unit(unit, self.mapped, self.btl)
