from __future__ import annotations

import argparse
import hashlib
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import ghidra_discover, ghidra_vendor_compare, queue, queue_discovery


class GhidraDiscoveryTests(unittest.TestCase):
    def test_vendor_inputs_are_hash_verified_and_neutral_base(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            input_dir = root / "extracted" / "full" / "files"
            input_dir.mkdir(parents=True)
            blobs = {
                "MSCDM.BIN": bytes.fromhex("4e754e71"),
                "MSCDS.BIN": bytes.fromhex("4e754e75"),
            }
            for name, data in blobs.items():
                (input_dir / name).write_bytes(data)
            inventory = {
                "files": [{
                    "filename": name, "classification": "suspected_vendor",
                    "length": len(data), "sha256": hashlib.sha256(data).hexdigest(),
                } for name, data in blobs.items()]
            }
            (root / "reference").mkdir()
            (root / "reference" / "inventory.json").write_text(json.dumps(inventory), encoding="utf-8")
            found = ghidra_vendor_compare.load_vendor_inputs(root)
            self.assertEqual(["MSCDM.BIN", "MSCDS.BIN"], [item.name for item in found])
            self.assertTrue(all((item.image_base, item.code_start) == (0, 0) for item in found))

            (input_dir / "MSCDS.BIN").write_bytes(bytes.fromhex("4e754e74"))
            with self.assertRaisesRegex(ValueError, "differs from verified inventory"):
                ghidra_vendor_compare.load_vendor_inputs(root)

    def test_vendor_span_comparison_is_exact_and_never_generates_candidates(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            reference = root / "reference"
            reference.mkdir()
            vendor = b"\x4e\x75\x4e\x71"
            game = b"\x00\x00" + vendor + b"\x00\x00"
            catalog = {"files": [{
                "file": "SRUN_X.P", "input_sha256": hashlib.sha256(game).hexdigest(),
                "functions": [{
                    "file_start": 2, "file_end": 6, "function_name": "game_fn",
                    "incoming_xref_count": 2,
                }],
            }]}
            catalog_path = reference / "ghidra_function_discovery.json"
            catalog_path.write_text(json.dumps(catalog), encoding="utf-8")
            report = root / "MSCDM.BIN.json"
            report.write_text(json.dumps({
                "file": "MSCDM.BIN", "input_sha256": hashlib.sha256(vendor).hexdigest(),
                "file_length": len(vendor), "processor": ghidra_discover.PROCESSOR,
                "ghidra_version": "test-version", "functions": [{
                    "file_start": 0, "file_end": 4, "function_name": "vendor_fn",
                    "incoming_xref_count": 1,
                }],
            }), encoding="utf-8")
            with mock.patch.object(ghidra_vendor_compare.queue_priority, "load_corpus",
                                   return_value={"SRUN_X.P": game, "MSCDM.BIN": vendor}):
                result = ghidra_vendor_compare._compare_function_spans(root, [report])
            self.assertFalse(result["candidate_generation"])
            self.assertEqual(1, result["exact_function_span_matches"])
            self.assertEqual("vendor_fn", result["vendor_function_maps"][0]["functions"][0]["function_name"])
            self.assertEqual("SRUN_X.P", result["matches"][0]["game_file"])
            self.assertEqual("MSCDM.BIN", result["matches"][0]["vendor_file"])
            self.assertIn("supplier or author", result["attribution_limit"])

    def test_candidate_inputs_use_the_requested_main_and_sub_bases(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            input_dir = root / "extracted" / "full" / "files"
            input_dir.mkdir(parents=True)
            main = bytearray(64)
            main[4:14] = ghidra_discover.COPY_HEADER_SIGNATURE
            sub = bytes.fromhex("4e754e714e75") + bytes(58)
            (input_dir / "SRUN_X.P").write_bytes(main)
            (input_dir / "SRUN_S.PRG").write_bytes(sub)
            records = [
                {"filename": "SRUN_X.P", "length": len(main), "sha256": hashlib.sha256(main).hexdigest()},
                {"filename": "SRUN_S.PRG", "length": len(sub), "sha256": hashlib.sha256(sub).hexdigest()},
            ]
            with mock.patch.object(ghidra_discover, "_inventory_candidates", return_value=records):
                found = ghidra_discover.load_inputs(root)
            self.assertEqual(["SRUN_S.PRG", "SRUN_X.P"], [item.name for item in found])
            self.assertEqual((ghidra_discover.SUB_BASE, 0),
                             (found[0].image_base, found[0].code_start))
            self.assertEqual((ghidra_discover.MAIN_BASE, 0x2A),
                             (found[1].image_base, found[1].code_start))

    def test_input_hash_must_match_verified_inventory(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            folder = root / "files"
            folder.mkdir()
            data = bytearray(64)
            data[4:14] = ghidra_discover.COPY_HEADER_SIGNATURE
            (folder / "SRUN_X.P").write_bytes(data)
            record = {"filename": "SRUN_X.P", "length": len(data), "sha256": "0" * 64}
            with mock.patch.object(ghidra_discover, "_inventory_candidates", return_value=[record]):
                with self.assertRaisesRegex(ValueError, "differs from verified inventory"):
                    ghidra_discover.load_inputs(root, folder)

    def test_import_reports_validates_bytes_and_preserves_xrefs(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            report_dir = root / "reports"
            report_dir.mkdir()
            data_hash = "a" * 64
            record = {"filename": "COM_22.P", "length": 0x100, "sha256": data_hash}
            report = {
                "schema_version": 1,
                "file": "COM_22.P",
                "processor": ghidra_discover.PROCESSOR,
                "ghidra_version": "test-version",
                "image_base": "0x00FF0000",
                "code_start_file_offset": "0x2A",
                "file_length": 0x100,
                "input_sha256": data_hash,
                "functions": [{
                    "file_start": 0x40,
                    "file_end": 0x4A,
                    "entry_file_offset": 0x40,
                    "entry_address": "0x00FF0040",
                    "function_name": "handler",
                    "incoming_xref_count": 1,
                    "reached_via_switch_or_jump_table": True,
                    "switch_or_jump_table_evidence": ["pointer_table_file_offset=0x30"],
                    "callers": [{"source_address": "0x00FF0030", "reference_type": "COMPUTED_JUMP"}],
                }],
            }
            (report_dir / "COM_22.P.json").write_text(json.dumps(report), encoding="utf-8")
            destination = root / "reference" / "ghidra_function_discovery.json"
            with mock.patch.object(ghidra_discover, "_inventory_candidates", return_value=[record]):
                summary = ghidra_discover.import_reports(root, report_dir, destination)
            saved = json.loads(destination.read_text(encoding="utf-8"))
            function = saved["files"][0]["functions"][0]
            self.assertEqual(1, summary["imported_files"])
            self.assertEqual(1, summary["imported_functions"])
            self.assertTrue(function["reached_via_switch_or_jump_table"])
            self.assertEqual("COMPUTED_JUMP", function["callers"][0]["reference_type"])

    def test_report_with_wrong_inventory_hash_is_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            report_dir = root / "reports"
            report_dir.mkdir()
            record = {"filename": "SRUN_S.PRG", "length": 0x80, "sha256": "b" * 64}
            report = {
                "file": "SRUN_S.PRG", "processor": ghidra_discover.PROCESSOR,
                "image_base": "0x10000", "code_start_file_offset": 0,
                "file_length": 0x80, "input_sha256": "c" * 64, "functions": [],
            }
            (report_dir / "SRUN_S.PRG.json").write_text(json.dumps(report), encoding="utf-8")
            with mock.patch.object(ghidra_discover, "_inventory_candidates", return_value=[record]):
                with self.assertRaisesRegex(ValueError, "verified inventory bytes"):
                    ghidra_discover.import_reports(root, report_dir)

    def test_wsl_install_root_resolves_to_headless_launcher(self):
        path, mode = ghidra_discover._resolve_install(Path("."), "/opt/ghidra")
        self.assertEqual("/opt/ghidra/support/analyzeHeadless", path)
        self.assertEqual("wsl", mode)

    def test_imported_candidates_preserve_existing_kind_and_closed_state(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            reference = root / "reference"
            reference.mkdir()
            data = bytes(0x20) + bytes.fromhex("4e754e71") + bytes(0x20)
            source = {"file": "SRUN_S.PRG", "processor": ghidra_discover.PROCESSOR,
                      "image_base": "0x00010000", "code_start_file_offset": 0,
                      "input_sha256": hashlib.sha256(data).hexdigest(),
                      "functions": [{"file_start": 0x20, "file_end": 0x22,
                                     "function_name": "known_entry", "incoming_xref_count": 3,
                                     "reached_via_switch_or_jump_table": True,
                                     "switch_or_jump_table_evidence": ["computed_jump@0x8"]}]}
            (reference / "ghidra_function_discovery.json").write_text(
                json.dumps({"schema_version": 1, "processor": ghidra_discover.PROCESSOR,
                            "files": [source]}), encoding="utf-8")
            item = {"file": "SRUN_S.PRG", "offset": "0x20", "kind": "direct_call_target",
                    "ownership": "unknown", "evidence": ["direct call"]}
            items = {("SRUN_S.PRG", 0x20): item}
            by_file = {"SRUN_S.PRG": {0x20}}
            output = {"accepted_coverage": []}
            with mock.patch.object(queue_discovery, "_first_instruction", return_value="rts"):
                result = queue_discovery._merge_ghidra_functions(
                    root, output, items, by_file, {"SRUN_S.PRG": data})
            self.assertEqual("direct_call_target", item["kind"])
            self.assertTrue(item["ghidra"]["reached_via_switch_or_jump_table"])
            self.assertEqual(3, item["ghidra"]["incoming_xref_count"])
            self.assertEqual(1, result["merged_existing_candidates"])

    def test_accepted_coverage_uses_body_ranges_and_preserves_gap_mask(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            reference = root / "reference"
            reference.mkdir()
            data = bytes(0x100)
            function = {
                "file_start": 0x40,
                "file_end": 0x80,
                "body_ranges": [
                    {"file_start": 0x2A, "file_end": 0x2E},
                    {"file_start": 0x40, "file_end": 0x60},
                    {"file_start": 0x62, "file_end": 0x90},
                ],
                "function_name": "disjoint_body",
            }
            file_record = {
                "file": "SRUN_A.P",
                "processor": "68000:BE:32:default",
                "image_base": "0x00FF0000",
                "code_start_file_offset": 42,
                "input_sha256": hashlib.sha256(data).hexdigest(),
                "functions": [function],
            }
            (reference / "ghidra_function_discovery.json").write_text(json.dumps({
                "schema_version": 2,
                "processor": "68000:BE:32:default",
                "files": [file_record],
            }), encoding="utf-8")
            for start, end, skipped in ((0x60, 0x62, False), (0x2A, 0x2E, True)):
                with self.subTest(start=start, end=end):
                    output = {"accepted_coverage": [{
                        "file": "SRUN_A.P", "start": hex(start), "end_exclusive": hex(end),
                        "status": "enrolled_exclude_from_assignment",
                    }]}
                    items, ranges_by_file = {}, {}
                    with mock.patch.object(queue_discovery, "_first_instruction", return_value="move"):
                        summary = queue_discovery._merge_ghidra_functions(
                            root, output, items, {"SRUN_A.P": set()},
                            {"SRUN_A.P": data}, ranges_by_file)
                    self.assertEqual(int(skipped), summary["skipped_accepted_overlap"])
                    self.assertEqual(not skipped, ("SRUN_A.P", 0x40) in items)
                    self.assertEqual([(0x2A, 0x2E), (0x40, 0x60), (0x62, 0x90)],
                                     ranges_by_file["SRUN_A.P"])

    def test_catalog_load_metadata_is_revalidated_before_queue_merge(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            reference = root / "reference"
            reference.mkdir()
            data = bytes.fromhex("4e754e714e75") + bytes(0x20)
            source = {"file": "SRUN_S.PRG", "processor": ghidra_discover.PROCESSOR,
                      "image_base": "0x00FF0000", "code_start_file_offset": 0,
                      "input_sha256": hashlib.sha256(data).hexdigest(), "functions": []}
            (reference / "ghidra_function_discovery.json").write_text(
                json.dumps({"schema_version": 1, "processor": ghidra_discover.PROCESSOR,
                            "files": [source]}), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "incorrect processor/base/code start"):
                queue_discovery._merge_ghidra_functions(root, {"accepted_coverage": []},
                    {}, {"SRUN_S.PRG": set()}, {"SRUN_S.PRG": data})

    def test_priority_and_dedupe_accept_ghidra_span_only_when_cfg_agrees(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            reference = root / "reference"
            reference.mkdir()
            (reference / "inventory.json").write_text(json.dumps({"files": [
                {"filename": "SRUN_S.PRG", "classification": "game_candidate"},
            ]}), encoding="utf-8")
            data = bytes.fromhex("4e754e71")
            item = {"file": "SRUN_S.PRG", "offset": "0x0", "kind": "ghidra_function",
                    "ghidra": {"file_end": "0x2"}}
            (reference / "function_queue.json").write_text(json.dumps({
                "queue": [item], "accepted_coverage": [],
            }), encoding="utf-8")
            confirmed = queue_discovery.queue_priority.candidate_slices(
                [item], {"SRUN_S.PRG": data}, [], root)[0]
            self.assertEqual(2, confirmed[2])
            self.assertTrue(confirmed[4].startswith("ghidra-span-confirmed:"))

            item["ghidra"]["file_end"] = "0x4"
            mismatched = queue_discovery.queue_priority.candidate_slices(
                [item], {"SRUN_S.PRG": data}, [], root)[0]
            self.assertIsNone(mismatched[2])
            self.assertEqual("ghidra-span-cfg-disagreement", mismatched[4])

    def test_queue_ghidra_import_leaves_attempt_state_bytes_unchanged(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            state_path = root / "state.json"
            queue_path = root / "queue.json"
            state_bytes = b'{"schema_version":1,"claims":{},"closed":{"X:[0x1,extent-pending)":{"result":"BLOCKED"}}}\n'
            state_path.write_bytes(state_bytes)
            args = argparse.Namespace(report_dir=root / "reports")
            new_queue = {"queue": [{"file": "X.P", "offset": "0x10", "kind": "ghidra_function"}]}
            with (
                mock.patch.multiple(queue, ROOT=root, STATE=state_path, QUEUE=queue_path),
                mock.patch("tools.ghidra_discover.import_reports", return_value={"imported_files": 1}),
                mock.patch("tools.build_function_queue.build", return_value=new_queue),
                mock.patch.object(queue, "candidates", return_value=[{"priority_tier": 1}]),
            ):
                queue.command_ghidra_import(args)
            self.assertEqual(state_bytes, state_path.read_bytes())
            saved = json.loads(queue_path.read_text(encoding="utf-8"))
            self.assertEqual("ghidra_function", saved["queue"][0]["kind"])


if __name__ == "__main__":
    unittest.main()
