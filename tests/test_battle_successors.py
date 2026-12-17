"""Only the reviewed COM_11 paths can expand the static map."""
import json
import unittest
from pathlib import Path

from tools import track_f, victory_trace
from tools.function_census import _strict_decoder


class BattleSuccessors(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        root = Path(__file__).resolve().parents[1]
        cls.com, btl, _, _ = track_f.load_inputs(root)
        cls.evidence = json.loads((root / track_f.EVIDENCE).read_bytes())
        track_f.resolve(track_f.COM, cls.com, btl, cls.evidence)
        proof = json.loads((root / victory_trace.PROOF).read_bytes())
        cls.edges = victory_trace.resolve(track_f.COM, cls.com, btl, proof)
        images = json.loads((root / 'reference/code_map.json').read_bytes())['images']
        image = next(i for i in images if i['file'] == track_f.COM)
        cls.starts = {pc - track_f.RAM for pc in image['instruction_starts']}

    def test_bounded_decode(self):
        calls = {}
        for ranges, roots in track_f.contextual_roots(self.com, self.evidence, self.edges):
            decoded, direct = track_f.static_successors(
                self.com, ranges, roots, self.starts, _strict_decoder())
            self.assertTrue(self.starts.issuperset(decoded))
            self.assertEqual(sum(i.size for i in decoded.values()), sum(z-a for a, z in ranges))
            self.assertNotIn(0x4752, decoded)
            calls.update(direct)
        self.assertEqual([calls[pc] for pc in (0x84ee, 0x9334, 0x9386)],
                         [0x8da4, 0x95b6, 0x980e])

    def test_missing_scene_or_resume(self):
        with self.assertRaises(ValueError):
            track_f.contextual_roots(self.com, dict(self.evidence, scripts=[]), self.edges)
        for target in (0xb620, 0xb640, 0x40e4):
            with self.assertRaises(ValueError):
                track_f.contextual_roots(self.com, self.evidence,
                                         [e for e in self.edges if e['target'] != target])

    def test_unmapped_call_or_wrong_extent(self):
        for ranges, known in ((track_f.RESUME_RANGES, self.starts - {0x3efa}),
                              (((0xb620, 0xb68a),), self.starts),
                              (((0xb620, 0xb68e),), self.starts)):
            with self.assertRaises(ValueError):
                track_f.static_successors(self.com, ranges, (0xb620, 0xb640),
                                          known, _strict_decoder())

    def test_claim_inventory_filters_resume_context(self):
        from unittest.mock import patch
        from tools import queue

        rows = [dict(file=name, offset=offset, kind='battle_resume')
                for name in ('COM_11.P', 'COM_10.P')
                for offset in ('0xB620', '0x4752')]
        with patch.object(queue, 'QUEUE') as inventory, patch.object(queue, 'accepted', return_value=set()):
            inventory.read_text.return_value = json.dumps(dict(queue=rows))
            self.assertEqual(queue.candidate_inventory(), rows[:1])
