from __future__ import annotations

import argparse
import hashlib
import json
import tempfile
import unittest
from contextlib import nullcontext, redirect_stdout
from datetime import date
from io import StringIO
from pathlib import Path
from unittest import mock

from tools import queue, queue_dedupe, queue_priority


class QueuePipelineTests(unittest.TestCase):
    def test_authorized_worker_override_keeps_budget_and_scheduled_ladder(self):
        args = argparse.Namespace(
            function_id='GAME.P:[0x10,extent-pending)', owner='lead', attempt_id='override-01',
            hypothesis='unique game callback', approach='readable assembly', toolchain='pinned vasm',
            target_sha256='a' * 64, evidence_digest='b' * 64, receipt_sha256='c' * 64,
            worker_model='Codex current session', worker_effort='not exposed',
            worker_authorization='2026-11-29 user reply: Use the current Codex model',
        )
        state = {'claims': {}, 'closed': {}}
        with (
            mock.patch.object(queue, 'locked', return_value=nullcontext()),
            mock.patch.object(queue, 'load_state', return_value=state),
            mock.patch.object(queue, 'find', return_value={'file': 'GAME.P', 'offset': '0x10'}),
            mock.patch.object(queue, 'historical_parks', return_value=0),
            mock.patch.object(queue, 'events', return_value=[]),
            mock.patch.object(queue, 'append') as append,
            mock.patch.object(queue, 'save_state'), redirect_stdout(StringIO()),
        ):
            queue.command_claim(args)
        record = append.call_args.args[0]
        self.assertEqual('Codex current session', record['ladder']['model'])
        self.assertEqual(10, record['ladder']['budget_minutes'])
        self.assertEqual(queue.ladder(0), record['scheduled_ladder'])
        self.assertEqual(args.worker_authorization, record['worker_authorization'])

    def test_priority_tiers_follow_uniqueness_rule(self):
        self.assertEqual(1, queue_priority.uniqueness_tier(1, 1, 1))
        self.assertEqual(2, queue_priority.uniqueness_tier(1, 4, 0))
        self.assertEqual(2, queue_priority.uniqueness_tier(1, None, 0))
        self.assertEqual(3, queue_priority.uniqueness_tier(1, 4, 2))
        self.assertEqual(3, queue_priority.uniqueness_tier(2, 1, 0))

    def test_tier_three_prefers_unique_bodies_over_common_tiny_templates(self):
        common_return = {
            "priority_tier": 3, "file": "SRUN_M.PRG", "offset": "0x5A44",
            "kind": "direct_call_target", "extent_basis": "decoded-cfg-terminators",
            "byte_occurrences": 28978, "signature_file_count": 46,
            "signature_occurrences": 28978, "candidate_length": 2,
        }
        unique_template = {
            "priority_tier": 3, "file": "SRUN_M.PRG", "offset": "0x7138",
            "kind": "direct_call_target", "extent_basis": "decoded-cfg-terminators",
            "byte_occurrences": 1, "signature_file_count": 2,
            "signature_occurrences": 2, "candidate_length": 212,
        }
        self.assertLess(
            queue_priority.candidate_sort_key(unique_template),
            queue_priority.candidate_sort_key(common_return),
        )

    def test_tier_three_uniqueness_precedes_module_order(self):
        unique_late_overlay = {
            "priority_tier": 3, "file": "COM_74.P", "offset": "0x200",
            "kind": "direct_call_target", "extent_basis": "decoded-cfg-terminators",
            "byte_occurrences": 1, "signature_file_count": 3,
            "signature_occurrences": 3, "candidate_length": 24,
        }
        common_early_game = {
            "priority_tier": 3, "file": "SRUN_A.P", "offset": "0x200",
            "kind": "direct_call_target", "extent_basis": "decoded-cfg-terminators",
            "byte_occurrences": 35, "signature_file_count": 43,
            "signature_occurrences": 43, "candidate_length": 12,
        }
        self.assertLess(
            queue_priority.candidate_sort_key(unique_late_overlay),
            queue_priority.candidate_sort_key(common_early_game),
        )

    def test_complete_tier_three_candidates_precede_unbounded_roots(self):
        incomplete_root = {
            "priority_tier": 3, "file": "SRUN_A.P", "offset": "0x2A",
            "kind": "post_copy_entry", "extent_basis": "cfg-boundary-incomplete",
            "byte_occurrences": None, "signature_file_count": None,
            "signature_occurrences": None, "candidate_length": None,
        }
        complete_shared_body = {
            "priority_tier": 3, "file": "COM_74.P", "offset": "0x200",
            "kind": "direct_call_target", "extent_basis": "decoded-cfg-terminators",
            "byte_occurrences": 35, "signature_file_count": 43,
            "signature_occurrences": 43, "candidate_length": 12,
        }
        self.assertLess(
            queue_priority.candidate_sort_key(complete_shared_body),
            queue_priority.candidate_sort_key(incomplete_root),
        )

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

    def test_decoded_cfg_stops_safely_at_data_words(self):
        body = bytes.fromhex("00266600ff6a2268003c4ed1")
        extent = queue_priority.decoded_cfg_extent(body, 0)
        self.assertIsNotNone(extent)
        self.assertFalse(extent.complete)
        self.assertEqual("cfg-boundary-incomplete", extent.basis)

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

    def test_legacy_middle_dot_logs_are_screened_as_exact_anchors(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            docs = root / "docs"
            docs.mkdir()
            start = 0x10
            body = b"\x4e\x75"
            digest = hashlib.sha256(body).hexdigest()
            line = (
                "- 2026-11-28T13:47:14-05:00 · BLOCKED · attempt_id old-block · "
                "function_id UNIT.P:[0x10,0x12) · proof SHA-256 " + digest
            )
            (docs / "pre-park-2026-11-28.md").write_text(line + "\n", encoding="utf-8")
            spans = queue_priority.screened_spans(root, {"UNIT.P": bytes(start) + body})
            self.assertEqual(1, len(spans))
            self.assertEqual(("UNIT.P", 0x10, 0x12, "BLOCKED"),
                             (spans[0].file, spans[0].start, spans[0].end, spans[0].result))
            self.assertEqual(digest, spans[0].sha256)

    def test_backtick_wrapped_legacy_identity_is_screened_and_counted(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            docs = root / "docs"
            docs.mkdir()
            body = b"\x4e\x75"
            digest = hashlib.sha256(body).hexdigest()
            tick = chr(96)
            blocked = (
                f"- 2026-11-28T13:47:14-05:00 · {tick}BLOCKED{tick} · "
                f"attempt_id {tick}old-block{tick} · function_id {tick}UNIT.P:[0x10,0x12){tick} · "
                f"proof SHA-256 {digest}"
            )
            partial = (
                f"- 2026-11-28T13:48:00-05:00 · {tick}PARTIAL{tick} · "
                f"attempt_id {tick}old-partial{tick} · function_id {tick}UNIT.P:[0x20,extent-pending){tick} · reason"
            )
            (docs / "pre-park-2026-11-28.md").write_text(
                blocked + "\n" + partial + "\n", encoding="utf-8"
            )
            spans = queue_priority.screened_spans(root, {"UNIT.P": bytes(0x10) + body})
            self.assertEqual(1, len(spans))
            self.assertEqual(("UNIT.P", 0x10, 0x12, "BLOCKED"),
                             (spans[0].file, spans[0].start, spans[0].end, spans[0].result))
            parks = queue_dedupe._attempted_parks(root)
            self.assertEqual({"old-partial"}, parks["UNIT.P:[0x20,extent-pending)"])

    def test_legacy_middle_dot_partial_counts_as_a_park(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            docs = root / "docs"
            docs.mkdir()
            line = (
                "- 2026-11-28T13:47:14-05:00 · PARTIAL · attempt_id old-partial · "
                "function_id UNIT.P:[0x10,extent-pending) · reason earlier review"
            )
            (docs / "pre-park-2026-11-28.md").write_text(line + "\n", encoding="utf-8")
            parks = queue_dedupe._attempted_parks(root)
            self.assertEqual({"old-partial"}, parks["UNIT.P:[0x10,extent-pending)"])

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

    def test_match_close_records_the_final_integrated_gate_receipt(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            reference = root / "reference"
            config = root / "config"
            reference.mkdir()
            config.mkdir()
            function_id = "GAME.P:[0x10,extent-pending)"
            unit_id = "game-unit-0010"
            canonical_sha = "a" * 64
            old_receipt_sha = "b" * 64
            (reference / "manifest.json").write_text(json.dumps({
                "files": [{"role": "track_1_data", "sha256": canonical_sha}],
                "assembly_units": [{"id": unit_id, "file": "GAME.P", "start": 0x10}],
            }), encoding="utf-8")
            (reference / "function_queue.json").write_text(json.dumps({
                "accepted_coverage": [{
                    "file": "GAME.P", "start": "0x10", "status": "enrolled_exclude_from_assignment",
                }],
                "queue": [],
            }), encoding="utf-8")
            receipt = root / "build" / "gate_receipt.json"
            receipt.parent.mkdir()
            receipt.write_text(json.dumps({
                "status": "STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent",
                "assembly_units": [unit_id],
                "iso": {"sha256": canonical_sha},
            }), encoding="utf-8")
            claim = {
                "function_id": function_id,
                "owner": "tallgaming",
                "attempt_id": "attempt-0010",
                "receipt_sha256": old_receipt_sha,
            }
            state_path = config / "state.json"
            state_path.write_text(json.dumps({"schema_version": 1, "claims": {function_id: claim}, "closed": {}}), encoding="utf-8")
            log_path = config / "attempts.jsonl"
            log_path.write_text("", encoding="utf-8")
            args = argparse.Namespace(
                result="MATCH", function_id=function_id, owner="tallgaming",
                attempt_id="attempt-0010", evidence="integrated static gate passed",
                receipt_path=str(receipt),
            )
            with (
                mock.patch.multiple(queue, ROOT=root, QUEUE=reference / "function_queue.json",
                                    STATE=state_path, LOG=log_path),
                redirect_stdout(StringIO()),
            ):
                queue.command_close(args)
                saved = queue.load_state()
                event = saved["closed"][function_id]
            self.assertEqual(old_receipt_sha, event["baseline_receipt_sha256"])
            self.assertEqual(hashlib.sha256(receipt.read_bytes()).hexdigest(), event["receipt_sha256"])
            self.assertEqual(receipt.name, event["receipt_path"])
            self.assertEqual("MATCH", event["result"])

    def test_apply_appends_one_batch_and_updates_state_and_ledger(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            corpus, source = self._fixture(root)
            run_day = date.fromisoformat(queue.now()[:10])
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
                queue_dedupe.run(apply=True, run_date=run_day)
                events = queue.events()
                saved = queue.load_state()
                ledger_path = docs / f"pre-park-{run_day.isoformat()}.md"
                ledger = ledger_path.read_text(encoding="utf-8")
                self.assertIn("deterministic exact-byte dedup batch", ledger)
                self.assertIn("helper calls 0", ledger)
                self.assertEqual(1, sum(e.get("result") == "DEDUP_SKIPPED" for e in events))
                self.assertIn("B.P:[0x10,extent-pending)", saved["closed"])

                # A crash after the journal/state write must be recoverable into the ledger.
                ledger_path.unlink()
                queue_dedupe.run(apply=True, run_date=run_day)
            recovered = ledger_path.read_text(encoding="utf-8")
            self.assertIn("deterministic exact-byte dedup batch", recovered)
            self.assertIn("screened-attempt-1", recovered)


if __name__ == "__main__":
    unittest.main()
