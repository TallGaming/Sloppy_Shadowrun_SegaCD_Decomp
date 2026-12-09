from __future__ import annotations

import argparse
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import queue


class BatchQueueTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        self.docs = self.root / "docs"
        self.docs.mkdir()
        (self.root / "reference").mkdir()
        self.state = self.root / "state.json"
        self.log = self.root / "attempts.jsonl"
        self.inventory = self.root / "queue.json"
        self.spec = self.root / "batch.json"
        self.patch = mock.patch.multiple(queue, ROOT=self.root, QUEUE=self.inventory,
                                         STATE=self.state, LOG=self.log, DOCS=self.docs)
        self.patch.start()
        self.time_patch = mock.patch.object(queue, "now", return_value="2026-12-09T12:00:00-05:00")
        self.time_patch.start()
        self.addCleanup(self.temp.cleanup)
        self.addCleanup(self.patch.stop)
        self.addCleanup(self.time_patch.stop)
        self.items = [{"file": "UNIT.P", "offset": f"0x{offset:X}",
                       "kind": "direct_call_target", "ownership": "unknown"}
                      for offset in (0x10, 0x20)]
        self.inventory.write_text(json.dumps({"queue": self.items, "accepted_coverage": []}), encoding="utf-8")

    def claims(self):
        return [{"function_id": queue.fid(item), "owner": "worker", "attempt_id": f"attempt-{i}",
                 "hypothesis": "test", "approach": "direct", "toolchain": "vasm",
                 "target_sha256": "a" * 64, "evidence_digest": "b" * 64,
                 "receipt_sha256": "c" * 64} for i, item in enumerate(self.items)]

    def run_batch(self, command, rows):
        self.spec.write_text(json.dumps(rows), encoding="utf-8")
        command(argparse.Namespace(spec=str(self.spec)))

    def enroll_and_receipt(self):
        raw = json.loads(self.inventory.read_text(encoding="utf-8"))
        raw["accepted_coverage"] = [{"file": "UNIT.P", "start": item["offset"],
                                     "status": "enrolled_exclude_from_assignment"} for item in self.items]
        self.inventory.write_text(json.dumps(raw), encoding="utf-8")
        manifest = {"assembly_units": [{"id": f"unit-{i}", "file": "UNIT.P",
                                         "start": int(item["offset"], 16)}
                                        for i, item in enumerate(self.items)],
                    "files": [{"role": "track_1_data", "sha256": "d" * 64}]}
        (self.root / "reference" / "manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
        receipt = self.root / "receipt.json"
        receipt.write_text(json.dumps({"status": "STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent",
                                       "assembly_units": ["unit-0", "unit-1"],
                                       "iso": {"sha256": "d" * 64}}), encoding="utf-8")
        return receipt

    def closes(self, receipt):
        return [{"function_id": row["function_id"], "owner": row["owner"],
                 "attempt_id": row["attempt_id"], "result": "MATCH", "evidence": "verified",
                 "receipt_path": str(receipt)} for row in self.claims()]

    def test_batch_matches_single_claim_and_match_close(self):
        claims = self.claims()
        for row in claims:
            queue.command_claim(argparse.Namespace(**row))
        receipt = self.enroll_and_receipt()
        closes = self.closes(receipt)
        for row in closes:
            queue.command_close(argparse.Namespace(**row))
        expected_state, expected_log = self.state.read_bytes(), self.log.read_bytes()
        self.state.unlink()
        self.log.unlink()
        raw = json.loads(self.inventory.read_text(encoding="utf-8"))
        raw["accepted_coverage"] = []
        self.inventory.write_text(json.dumps(raw), encoding="utf-8")
        with mock.patch.object(queue, "save_state", wraps=queue.save_state) as save:
            self.run_batch(queue.command_claim_batch, claims)
            self.assertEqual(save.call_count, 1)
        receipt = self.enroll_and_receipt()
        with mock.patch.object(queue, "save_state", wraps=queue.save_state) as save:
            self.run_batch(queue.command_close_batch, self.closes(receipt))
            self.assertEqual(save.call_count, 1)
        self.assertEqual(self.state.read_bytes(), expected_state)
        self.assertEqual(self.log.read_bytes(), expected_log)

    def test_match_closes_before_the_derived_queue_is_rebuilt(self):
        self.run_batch(queue.command_claim_batch, self.claims())
        receipt = self.enroll_and_receipt()
        raw = json.loads(self.inventory.read_text(encoding="utf-8"))
        raw["accepted_coverage"] = []
        self.inventory.write_text(json.dumps(raw), encoding="utf-8")
        self.run_batch(queue.command_close_batch, self.closes(receipt))
        state = queue.load_state()
        self.assertFalse(state["claims"])
        self.assertEqual(len(state["closed"]), 2)

    def test_queue_coverage_cannot_replace_a_manifest_unit(self):
        self.run_batch(queue.command_claim_batch, self.claims())
        receipt = self.enroll_and_receipt()
        path = self.root / "reference" / "manifest.json"
        manifest = json.loads(path.read_text(encoding="utf-8"))
        manifest["assembly_units"].pop()
        path.write_text(json.dumps(manifest), encoding="utf-8")
        before = self.state.read_bytes(), self.log.read_bytes()
        with self.assertRaisesRegex(ValueError, "enrolled canonical identity"):
            self.run_batch(queue.command_close_batch, self.closes(receipt))
        self.assertEqual((self.state.read_bytes(), self.log.read_bytes()), before)

    def test_invalid_or_duplicate_claim_rejects_the_entire_batch(self):
        claims = self.claims()
        for invalid in (claims[0], {**claims[1], "attempt_id": claims[0]["attempt_id"]},
                        {**claims[1], "target_sha256": "bad"},
                        {**claims[1], "function_id": "MISSING:[0x10,extent-pending)"}):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                self.run_batch(queue.command_claim_batch, [claims[0], invalid])
            self.assertFalse(self.state.exists())
            self.assertFalse(self.log.exists())

    def test_invalid_close_rejects_the_entire_batch(self):
        self.run_batch(queue.command_claim_batch, self.claims())
        receipt = self.enroll_and_receipt()
        closes = self.closes(receipt)
        before = self.state.read_bytes(), self.log.read_bytes()
        for invalid in (closes[0], {**closes[1], "owner": "wrong"},
                        {**closes[1], "result": "invalid"}):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                self.run_batch(queue.command_close_batch, [closes[0], invalid])
            self.assertEqual((self.state.read_bytes(), self.log.read_bytes()), before)

    def test_journal_replays_whole_batch_if_state_replace_fails(self):
        with mock.patch.object(queue, "save_state", side_effect=OSError("disk failure")):
            with self.assertRaisesRegex(OSError, "disk failure"):
                self.run_batch(queue.command_claim_batch, self.claims())
        self.assertEqual(set(queue.load_state()["claims"]), {row["function_id"] for row in self.claims()})
        self.assertEqual(len(queue.events()), 2)

    def test_failed_journal_publish_leaves_no_partial_batch(self):
        with mock.patch.object(queue.os, "replace", side_effect=OSError("disk failure")):
            with self.assertRaisesRegex(OSError, "disk failure"):
                self.run_batch(queue.command_claim_batch, self.claims())
        self.assertFalse(self.state.exists())
        self.assertFalse(self.log.exists())
        self.assertFalse(self.log.with_suffix(".jsonl.tmp").exists())


if __name__ == "__main__":
    unittest.main()
