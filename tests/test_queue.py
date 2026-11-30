from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
import tempfile
import time
import unittest
from pathlib import Path
from unittest import mock

from tools import queue


class QueueTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        root = Path(self.temp.name)
        self.queue_path, self.state, self.log, self.docs = root / "queue.json", root / "state.json", root / "attempts.jsonl", root / "docs"
        self.docs.mkdir()
        self.queue_path.write_text(json.dumps({"accepted_coverage": [], "queue": [{"file": "UNIT.P", "offset": "0x10", "kind": "direct_call_target", "ownership": "unknown", "priority": 1, "evidence": ["direct call"]}]}), encoding="utf-8")
        self.patch = mock.patch.multiple(queue, QUEUE=self.queue_path, STATE=self.state, LOG=self.log, DOCS=self.docs)
        self.patch.start()
    def tearDown(self): self.patch.stop(); self.temp.cleanup()
    @property
    def fid(self): return "UNIT.P:[0x10,extent-pending)"
    def claim(self, attempt="one", evidence="e1"):
        return queue.command_claim(argparse.Namespace(function_id=self.fid, owner="worker", attempt_id=attempt, hypothesis="test", approach="direct", toolchain="vasm", target_sha256="a" * 64, evidence_digest=(evidence * 64)[:64], receipt_sha256="b" * 64))
    def test_collision_rejects_second_claim(self):
        self.claim()
        with self.assertRaisesRegex(ValueError, "already claimed"):
            self.claim("two", "e2")
    def test_release_recovers_claim(self):
        self.claim()
        queue.command_release(argparse.Namespace(function_id=self.fid, owner="worker", attempt_id="one", reason="worker stopped"))
        self.claim("two", "e2")
        self.assertEqual(queue.load_state()["claims"][self.fid]["attempt_id"], "two")
    def test_completed_identical_attempt_is_deduplicated(self):
        self.claim()
        queue.command_close(argparse.Namespace(function_id=self.fid, owner="worker", attempt_id="one", result="NO_MATCH", evidence="mismatch"))
        with self.assertRaisesRegex(ValueError, "dedup_skipped"):
            self.claim("two")
        self.claim("three", "c3")
    def test_ladder_uses_revision_three_escalation(self):
        for number in range(3):
            queue.append({"function_id": self.fid, "result": "PARTIAL", "attempt_id": f"attempt-{number}", "dedup_key": str(number)})
        parks = queue.historical_parks(self.fid)
        assignment = queue.ladder(parks)
        self.assertEqual(assignment["model"], "GPT-6 Luna")
        self.assertEqual(assignment["effort"], "max")
        self.assertEqual(assignment["budget_minutes"], 30)
        for number in range(3, 6):
            queue.append({"function_id": self.fid, "result": "PARTIAL", "attempt_id": f"attempt-{number}", "dedup_key": str(number)})
        assignment = queue.ladder(queue.historical_parks(self.fid))
        self.assertEqual(assignment["model"], "GPT-6.1 Terra")
        self.assertEqual(assignment["effort"], "max")
        self.assertEqual(assignment["budget_minutes"], 30)

    def test_next_skips_an_overlapping_legacy_block_with_a_different_start(self):
        later = {"file": "OTHER.P", "offset": "0x20"}
        (self.docs / "pre-park-2026-11-27.md").write_text(
            "- 2026-11-27T09:15:29-05:00 | `BLOCKED` | attempt_id `old` | function_id `UNIT.P:[0x08,0x18)` | reason `shared template`\n",
            encoding="utf-8",
        )
        with mock.patch.object(queue, "candidates", return_value=[{"file": "UNIT.P", "offset": "0x10"}, later]):
            selected = queue.next_item({"claims": {}, "closed": {}})
        self.assertEqual("OTHER.P:[0x20,extent-pending)", queue.fid(selected))

    def test_queue_start_reopens_a_legacy_block_after_new_evidence(self):
        later = {"file": "OTHER.P", "offset": "0x20"}
        (self.docs / "pre-park-2026-11-27.md").write_text(
            "- 2026-11-27T09:15:29-05:00 | `BLOCKED` | attempt_id `old` | function_id `UNIT.P:[0x08,0x18)` | reason `shared template`\n",
            encoding="utf-8",
        )
        queue.append({"event": "START", "function_id": self.fid, "attempt_id": "new", "claimed_at": "2026-11-29T18:00:00-05:00"})
        with mock.patch.object(queue, "candidates", return_value=[{"file": "UNIT.P", "offset": "0x10"}, later]):
            selected = queue.next_item({"claims": {}, "closed": {}})
        self.assertEqual(self.fid, queue.fid(selected))

    def test_candidate_inventory_keeps_bra_with_uncataloged_destination(self):
        self.queue_path.write_text(json.dumps({"accepted_coverage": [], "queue": [
            {"file": "UNIT.P", "offset": "0x0", "kind": "entry_root", "ownership": "game_candidate"},
        ]}), encoding="utf-8")
        data = bytes.fromhex("6000000e") + bytes(32)
        with mock.patch("tools.queue_priority.load_corpus", return_value={"UNIT.P": data}):
            items = queue.candidate_inventory()
        self.assertEqual([("UNIT.P", "0x0")], [(item["file"], item["offset"]) for item in items])

    def test_candidate_inventory_omits_file_entry_bra_transfer_stub(self):
        self.queue_path.write_text(json.dumps({"accepted_coverage": [], "queue": [
            {"file": "UNIT.P", "offset": "0x0", "kind": "entry_root", "ownership": "game_candidate"},
            {"file": "UNIT.P", "offset": "0x10", "kind": "direct_call_target", "ownership": "game_candidate"},
        ]}), encoding="utf-8")
        data = bytes.fromhex("6000000e") + bytes(32)
        with mock.patch("tools.queue_priority.load_corpus", return_value={"UNIT.P": data}):
            items = queue.candidate_inventory()
        self.assertEqual([("UNIT.P", "0x10")], [(item["file"], item["offset"]) for item in items])

    def test_journal_recovers_when_state_replace_fails(self):
        with mock.patch.object(queue, "save_state", side_effect=OSError("simulated disk failure")):
            with self.assertRaisesRegex(OSError, "simulated"):
                self.claim()
        recovered = queue.load_state()
        self.assertEqual(recovered["claims"][self.fid]["attempt_id"], "one")

    def test_two_live_processes_lock_the_same_byte(self):
        trace = Path(self.temp.name) / "trace.txt"
        code = """
from pathlib import Path
from tools import queue
import sys, time
queue.STATE = Path(sys.argv[1])
trace = Path(sys.argv[2])
tag = sys.argv[3]
with queue.locked():
    with trace.open('a', encoding='utf-8') as f: f.write(tag + ':start\\n'); f.flush()
    time.sleep(.25)
    with trace.open('a', encoding='utf-8') as f: f.write(tag + ':end\\n'); f.flush()
"""
        env = dict(os.environ)
        env["PYTHONPATH"] = str(Path(__file__).resolve().parents[1])
        first = subprocess.Popen([sys.executable, "-c", code, str(self.state), str(trace), "one"], env=env)
        time.sleep(.05)
        second = subprocess.Popen([sys.executable, "-c", code, str(self.state), str(trace), "two"], env=env)
        self.assertEqual(first.wait(timeout=10), 0)
        self.assertEqual(second.wait(timeout=10), 0)
        lines = trace.read_text(encoding="utf-8").splitlines()
        self.assertIn(lines, (["one:start", "one:end", "two:start", "two:end"], ["two:start", "two:end", "one:start", "one:end"]))

    def test_match_rejects_invented_receipt_digest(self):
        raw = json.loads(self.queue_path.read_text(encoding="utf-8"))
        self.claim()
        raw["accepted_coverage"] = [{"file": "UNIT.P", "start": "0x10", "end_exclusive": "0x12", "status": "enrolled_exclude_from_assignment"}]
        self.queue_path.write_text(json.dumps(raw), encoding="utf-8")
        receipt = Path(self.temp.name) / "receipt.json"
        receipt.write_text("not the claimed digest", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "receipt SHA-256"):
            queue.command_close(argparse.Namespace(function_id=self.fid, owner="worker", attempt_id="one", result="MATCH", evidence="claimed", receipt_path=str(receipt)))


if __name__ == "__main__": unittest.main()
