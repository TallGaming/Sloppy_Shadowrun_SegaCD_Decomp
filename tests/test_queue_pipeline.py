from __future__ import annotations

import hashlib
import json
import tempfile
import unittest
from contextlib import redirect_stdout
from datetime import date
from io import StringIO
from pathlib import Path
from unittest import mock

from tools import queue, queue_dedupe, queue_priority


class QueuePipelineTests(unittest.TestCase):
    def test_priority_tiers_follow_uniqueness_rule(self):
        self.assertEqual(1, queue_priority.uniqueness_tier(1, 1, 1))
        self.assertEqual(2, queue_priority.uniqueness_tier(1, 4, 0))
        self.assertEqual(2, queue_priority.uniqueness_tier(1, None, 0))
        self.assertEqual(3, queue_priority.uniqueness_tier(1, 4, 2))
        self.assertEqual(3, queue_priority.uniqueness_tier(2, 1, 0))

    def test_decoded_cfg_extent_follows_conditional_paths_to_returns(self):
        body = bytes.fromhex(
            "4a3900ffc414670000044e75423900ffc415207900ffc40c"
            "3218301823c800ffc40ce549207b100e4e904a3900ffc41567e04e75"
        )
        extent = queue_priority.decoded_cfg_extent(body, 0)
        self.assertIsNotNone(extent)
        self.assertTrue(extent.complete)
        self.assertEqual(len(body), extent.end)
        self.assertEqual("decoded-cfg-terminators", extent.basis)

    def test_decoded_cfg_stops_at_next_known_entry(self):
        body = bytes.fromhex("67024e754e714e75")
        extent = queue_priority.decoded_cfg_extent(body, 0, {4})
        self.assertIsNotNone(extent)
        self.assertTrue(extent.complete)
        self.assertEqual(4, extent.end)
        self.assertEqual("decoded-cfg-next-entry", extent.basis)

    def test_decoded_cfg_treats_direct_calls_as_external_callees(self):
        body = bytes.fromhex("61024e754e714e714e75")
        extent = queue_priority.decoded_cfg_extent(body, 0)
        self.assertIsNotNone(extent)
        self.assertTrue(extent.complete)
        self.assertEqual(4, extent.end)

    def test_corpus_loader_checks_inventory_hashes_and_vendor_files(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            inventory = root / "reference" / "inventory.json"
            folder = root / "extracted" / "full" / "files"
            inventory.parent.mkdir(parents=True)
            folder.mkdir(parents=True)
            records = []
            expected = {"GAME.P": (b"\x4e\x75", "game_candidate"),
                        "MSCDS.BIN": (b"\x4e\x71", "suspected_vendor")}
            for name, (data, classification) in expected.items():
                (folder / name).write_bytes(data)
                records.append({
                    "filename": name,
                    "length": len(data),
                    "sha256": hashlib.sha256(data).hexdigest(),
                    "classification": classification,
                })
            inventory.write_text(json.dumps({"files": records}), encoding="utf-8")
            self.assertEqual(set(expected), set(queue_priority.load_corpus(root, expected_count=2)))
            (folder / "MSCDS.BIN").write_bytes(b"\x4e\x75")
            with self.assertRaisesRegex(ValueError, "differs from verified inventory"):
                queue_priority.load_corpus(root, expected_count=2)

    def _fixture(self, root: Path):
        body = b"\x4e\x75"
        data = {
            "A.P": bytes(0x10) + body + b"\x4e\x71\x4e\x71",
            "B.P": bytes(0x10) + body + b"\x4e\x71",
            "C.P": bytes(0x10) + b"\x4e\x71\x4e\x71",
        }
        queue_items = []
        for name, offsets in (("A.P", [0x10]), ("B.P", [0x10, 0x12]), ("C.P", [0x10, 0x12])):
            for offset in offsets:
                queue_items.append({
                    "file": name,
                    "offset": f"0x{offset:X}",
                    "kind": "direct_call_target",
                    "ownership": "unknown",
                    "priority": 70,
                    "evidence": ["direct call"],
                })
        (root / "reference").mkdir(parents=True)
        (root / "docs").mkdir()
        (root / "config").mkdir()
        (root / "reference" / "function_queue.json").write_text(
            json.dumps({"accepted_coverage": [], "queue": queue_items}), encoding="utf-8"
        )
        (root / "reference" / "inventory.json").write_text(
            json.dumps({"files": []}), encoding="utf-8"
        )
        source = queue_priority.ScreenedSpan(
            "A.P", 0x10, 0x12, hashlib.sha256(body).hexdigest(),
            "screened-attempt-1", "PARTIAL", "pre-park-2026-11-29.md",
        )
        return data, source

    def test_batch_plan_skips_exact_alias_but_keeps_near_match(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            corpus, source = self._fixture(root)
            state = {"schema_version": 1, "claims": {}, "closed": {}}
            with (
                mock.patch.object(queue_dedupe, "load_corpus", return_value=corpus),
                mock.patch.object(queue_dedupe, "screened_spans", return_value=[source]),
            ):
                plan = queue_dedupe.build_plan(
                    root, state, date(2026, 11, 29), "2026-11-29T12:00:00-05:00"
                )
            skipped = plan["planned_skips"]
            self.assertEqual(5, plan["queue_entries"])
            self.assertEqual(1, len(skipped))
            self.assertEqual("B.P:[0x10,extent-pending)", skipped[0]["function_id"])
            self.assertEqual("screened-attempt-1", skipped[0]["source_attempt_id"])
            self.assertEqual("DEDUP_SKIPPED", skipped[0]["result"])
            self.assertEqual(0, skipped[0]["parks_after"])

    def test_batch_does_not_use_prior_dedup_as_a_source(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            corpus, source = self._fixture(root)
            alias = queue_priority.ScreenedSpan(
                source.file, source.start, source.end, source.sha256,
                "alias-attempt", "DEDUP_SKIPPED", "prior batch",
            )
            with (
                mock.patch.object(queue_dedupe, "load_corpus", return_value=corpus),
                mock.patch.object(queue_dedupe, "screened_spans", return_value=[alias]),
            ):
                plan = queue_dedupe.build_plan(
                    root, {"schema_version": 1, "claims": {}, "closed": {}},
                    date(2026, 11, 29), "2026-11-29T12:00:00-05:00",
                )
            self.assertEqual([], plan["planned_skips"])

    def test_reopen_journal_event_clears_a_prior_dedup_close(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            log = root / "attempts.jsonl"
            state_path = root / "state.json"
            function_id = "GAME.P:[0x10,extent-pending)"
            log.write_text(
                json.dumps({"event": "CLOSE", "result": "DEDUP_SKIPPED", "function_id": function_id}) + "\n"
                + json.dumps({"event": "REOPEN", "function_id": function_id}) + "\n",
                encoding="utf-8",
            )
            state_path.write_text(
                json.dumps({"schema_version": 1, "claims": {}, "closed": {function_id: {"result": "DEDUP_SKIPPED"}}}),
                encoding="utf-8",
            )
            with mock.patch.multiple(queue, ROOT=root, STATE=state_path, LOG=log):
                restored = queue.load_state()
            self.assertNotIn(function_id, restored["closed"])

    def test_reconcile_reopens_alias_without_direct_partial_or_blocked_anchor(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            docs = root / "docs"
            docs.mkdir()
            function_id = "GAME.P:[0x10,extent-pending)"
            body = b"\x4e\x75"
            previous = {
                "event": "CLOSE",
                "result": "DEDUP_SKIPPED",
                "batch_id": "old-batch",
                "attempt_id": "old-dedup-attempt",
                "function_id": function_id,
                "candidate_start": 0x10,
                "candidate_end": 0x12,
                "canonical_target_sha256": hashlib.sha256(body).hexdigest(),
                "source_result": "DEDUP_SKIPPED",
                "source_attempt_id": "earlier-alias",
            }
            state = {"schema_version": 1, "claims": {}, "closed": {function_id: previous}}
            log = root / "attempts.jsonl"
            with (
                mock.patch.multiple(queue, ROOT=root, STATE=root / "state.json", LOG=log),
                mock.patch.object(queue, "events", return_value=[previous]),
                mock.patch.object(queue_dedupe, "load_corpus", return_value={"GAME.P": bytes(0x10) + body}),
                mock.patch.object(queue_dedupe, "_dedup_anchors", return_value=[]),
            ):
                result = queue_dedupe.reconcile_batch(root, state, "2026-11-29T12:00:00-05:00")
                written = json.loads(log.read_text(encoding="utf-8").splitlines()[0])
            self.assertEqual(1, result["reopened"])
            self.assertNotIn(function_id, state["closed"])
            self.assertEqual("REOPEN", written["event"])
            self.assertIn("REOPENED", (docs / "pre-park-2026-11-29.md").read_text(encoding="utf-8"))

    def test_apply_appends_one_batch_and_updates_state_and_ledger(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            corpus, source = self._fixture(root)
            state_path = root / "config" / "queue_state.json"
            log_path = root / "config" / "attempts.jsonl"
            docs = root / "docs"
            (root / "config").mkdir(parents=True, exist_ok=True)
            with (
                mock.patch.multiple(
                    queue,
                    ROOT=root,
                    STATE=state_path,
                    LOG=log_path,
                    DOCS=docs,
                ),
                mock.patch.object(queue_dedupe, "load_corpus", return_value=corpus),
                mock.patch.object(queue_dedupe, "screened_spans", return_value=[source]),
                redirect_stdout(StringIO()),
            ):
                queue_dedupe.run(apply=True, run_date=date(2026, 11, 29))
                events = queue.events()
                saved = queue.load_state()
                ledger_path = docs / "pre-park-2026-11-29.md"
                ledger = ledger_path.read_text(encoding="utf-8")
                self.assertIn("deterministic exact-byte dedup batch", ledger)
                self.assertIn("helper calls 0", ledger)
                self.assertEqual(1, sum(e.get("result") == "DEDUP_SKIPPED" for e in events))
                self.assertIn("B.P:[0x10,extent-pending)", saved["closed"])

                # A crash after the journal/state write must be recoverable into the ledger.
                ledger_path.unlink()
                queue_dedupe.run(apply=True, run_date=date(2026, 11, 29))
            recovered = ledger_path.read_text(encoding="utf-8")
            self.assertIn("deterministic exact-byte dedup batch", recovered)
            self.assertIn("screened-attempt-1", recovered)


if __name__ == "__main__":
    unittest.main()
