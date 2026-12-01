from __future__ import annotations

import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import build_function_queue


class IncrementalQueueCacheTests(unittest.TestCase):
    def test_manifest_enrollment_checks_disjoint_bodies_instead_of_envelopes(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            reference = root / "reference"
            reference.mkdir()
            (reference / "ghidra_function_discovery.json").write_text(json.dumps({
                "files": [{"file": "COM_33.P", "functions": [
                    {"file_start": 0x10, "file_end": 0x60, "body_ranges": [
                        {"file_start": "0x10", "file_end": "0x20"},
                        {"file_start": "0x40", "file_end": "0x60"},
                    ]},
                    {"file_start": 0x28, "file_end": 0x30},
                ]}],
            }), encoding="utf-8")
            for start, end, retained in ((0x28, 0x30, "0x10"), (0x48, 0x50, "0x28")):
                with self.subTest(start=start, end=end):
                    result = {
                        "queue": [{"file": "COM_33.P", "offset": offset,
                                   "kind": "ghidra_function"} for offset in ("0x10", "0x28")],
                        "accepted_coverage": [],
                        "discovery": {"ghidra_function_discovery": {}},
                    }
                    build_function_queue._apply_manifest_additions(result, [{
                        "id": "accepted", "file": "COM_33.P",
                        "start": start, "end_exclusive": end,
                    }], root)
                    self.assertEqual([retained], [item["offset"] for item in result["queue"]])
                    counters = result["discovery"]["ghidra_function_discovery"]
                    self.assertEqual(1, counters["new_queue_candidates"])
                    self.assertEqual(1, counters["skipped_accepted_overlap"])

    def _snapshot(self, root: Path, current_files: dict, old_manifest=()):
        output = root / "function_queue.json"
        cache_path = root / "cache.json"
        manifest = root / "reference" / "manifest.json"
        manifest.parent.mkdir(parents=True, exist_ok=True)
        manifest.write_text('{"assembly_units": []}', encoding="utf-8")
        (root / "reference" / "ghidra_function_discovery.json").write_text(
            '{"files":[{"file":"SRUN_A.P","functions":['
            '{"file_start":16,"file_end":24},'
            '{"file_start":12,"file_end":20}]}]}',
            encoding="utf-8",
        )
        result = {
            "queue": [{"file": "SRUN_A.P", "offset": "0x10", "kind": "ghidra_function"}],
            "accepted_coverage": [],
            "discovery": {
                "ghidra_function_discovery": {
                    "new_queue_candidates": 1,
                    "skipped_accepted_overlap": 0,
                },
            },
        }
        output.write_bytes(build_function_queue._json_bytes(result))
        cache = {
            "schema_version": build_function_queue.INCREMENTAL_SCHEMA,
            "context_sha256": "context",
            "manifest_units": list(old_manifest),
            "files": current_files,
            "output_sha256": build_function_queue.sha(output.read_bytes()),
        }
        cache_path.write_text(__import__("json").dumps(cache), encoding="utf-8")
        return output, cache_path, result

    def test_manifest_snapshot_retains_source_path_for_incremental_parity(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            manifest = root / "reference" / "manifest.json"
            manifest.parent.mkdir(parents=True)
            manifest.write_text(
                '{"assembly_units":[{"id":"accepted","file":"SRUN_A.P",'
                '"start":16,"end_exclusive":24,"sha256":"abc",'
                '"authored_source":"src/units/accepted.asm"}]}',
                encoding="utf-8",
            )

            self.assertEqual(
                "src/units/accepted.asm",
                build_function_queue._manifest_snapshot(root)[0]["authored_source"],
            )

    def test_additive_manifest_reuses_hash_stable_file_metadata(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            fingerprint = {
                "SRUN_A.P": {
                    "mtime_ns": 20, "size": 8, "sha256": "a" * 64,
                    "binary_metadata": {"marker": "preserve"},
                }
            }
            output, cache_path, _ = self._snapshot(root, {
                "SRUN_A.P": {
                    "mtime_ns": 10, "size": 8, "sha256": "a" * 64,
                    "binary_metadata": {"marker": "preserve"},
                }
            })
            (root / "reference" / "manifest.json").write_text(
                '{"assembly_units": [{"id":"u1","file":"SRUN_A.P","start":16,"end_exclusive":24,"sha256":"b"}]}',
                encoding="utf-8",
            )
            with (
                mock.patch.object(build_function_queue, "_incremental_context_sha256", return_value="context"),
                mock.patch.object(build_function_queue, "_binary_fingerprints", return_value=fingerprint),
            ):
                result, cache, additions = build_function_queue._read_incremental_cache(output, cache_path, root)
            self.assertEqual(1, additions)
            self.assertEqual([], result["queue"])
            self.assertEqual("preserve", cache["files"]["SRUN_A.P"]["binary_metadata"]["marker"])
            self.assertEqual(20, cache["files"]["SRUN_A.P"]["mtime_ns"])
            self.assertEqual("0x10", result["accepted_coverage"][0]["start"])
            ghidra = result["discovery"]["ghidra_function_discovery"]
            self.assertEqual(0, ghidra["new_queue_candidates"])
            self.assertEqual(2, ghidra["skipped_accepted_overlap"])

    def test_additive_coverage_preserves_prior_order_and_appends_new_unit(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            manifest = root / "reference" / "manifest.json"
            manifest.parent.mkdir(parents=True)
            manifest.write_text(
                '{"assembly_units":['
                '{"id":"unit-b","authored_source":"src/units/b.asm"},'
                '{"id":"unit-a","authored_source":"src/units/a.asm"}]}',
                encoding="utf-8",
            )
            result = {
                "queue": [],
                "accepted_coverage": [
                    {"file":"SRUN_A.P","start":"0x2a","end_exclusive":"0x30",
                     "status":"already_matched_not_a_new_queue_target","evidence":"pilot"},
                    {"file":"SRUN_A.P","start":"0x20","end_exclusive":"0x24",
                     "status":"enrolled_exclude_from_assignment","evidence":"src/units/b.asm"},
                ],
            }
            build_function_queue._apply_manifest_additions(result, [{
                "id":"unit-a","authored_source":"src/units/a.asm","file":"SRUN_A.P",
                "start":16,"end_exclusive":20,
            }], root)
            self.assertEqual(
                ["pilot", "src/units/b.asm", "src/units/a.asm"],
                [item["evidence"] for item in result["accepted_coverage"]],
            )

    def test_changed_binary_hash_invalidates_reuse(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            output, cache_path, _ = self._snapshot(root, {
                "SRUN_A.P": {"mtime_ns": 10, "size": 8, "sha256": "a" * 64,
                             "binary_metadata": {"marker": "old"}}
            })
            changed = {"SRUN_A.P": {"mtime_ns": 11, "size": 8, "sha256": "c" * 64,
                                    "binary_metadata": {"marker": "new"}}}
            with (
                mock.patch.object(build_function_queue, "_incremental_context_sha256", return_value="context"),
                mock.patch.object(build_function_queue, "_binary_fingerprints", return_value=changed),
            ):
                self.assertIsNone(build_function_queue._read_incremental_cache(output, cache_path, root))

    def test_manifest_addition_refreshes_code_gap_snapshot_for_affected_file(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            extracted = root / "extracted" / "full" / "files"
            extracted.mkdir(parents=True)
            (extracted / "SRUN_A.P").write_bytes(b"\x4e\x71" * 32)
            metadata = root / "reference" / "ghidra_function_discovery.json"
            metadata.parent.mkdir(parents=True, exist_ok=True)
            (root / "reference" / "manifest.json").write_text(
                '{"assembly_units":[]}', encoding="utf-8",
            )
            metadata.write_text(
                '{"files":[{"file":"SRUN_A.P","functions":['
                '{"file_start":16,"file_end":24}]}]}', encoding="utf-8",
            )
            result = {
                "queue": [
                    {"file": "SRUN_A.P", "offset": "0x10", "kind": "ghidra_function"},
                    {"file": "SRUN_A.P", "offset": "0x8", "kind": "unclaimed_code_gap"},
                ],
                "accepted_coverage": [],
                "discovery": {
                    "pointer_tables": [],
                    "new_gap_candidates": 1,
                    "new_pointer_candidates": 0,
                    "ghidra_function_discovery": {
                        "new_queue_candidates": 1,
                        "skipped_accepted_overlap": 0,
                    },
                    "code_gaps": {
                        "SRUN_A.P": {
                            "uncovered_intervals": 1,
                            "uncovered_bytes": 32,
                            "even_offsets_scanned": 8,
                            "candidate_entries_added": 1,
                        },
                    },
                },
            }
            candidate = {
                "start": 32, "end": 40, "score": 3, "length": 8,
                "first_instruction": "move", "gap_start": 24, "gap_end": 48,
                "call_sites": (), "table_root": True, "instruction_count": 3,
            }
            unit = {
                "id": "accepted", "file": "SRUN_A.P", "start": 16,
                "end_exclusive": 24, "authored_source": "src/units/accepted.asm",
            }
            with (
                mock.patch("tools.queue_priority.screened_spans", return_value=[]),
                mock.patch("tools.queue_priority.decoded_cfg_extent", return_value=None),
                mock.patch("tools.queue_discovery._uncovered_intervals",
                           return_value=[(0, 16), (24, 64)]),
                mock.patch("tools.queue_discovery._gap_candidates",
                           return_value=([candidate], 16)) as gap_mock,
            ):
                build_function_queue._apply_manifest_additions(result, [unit], root)

            self.assertEqual(
                "src/units/accepted.asm",
                result["accepted_coverage"][0]["evidence"],
            )

            queue = result["queue"]
            self.assertEqual([("SRUN_A.P", "0x20", "unclaimed_code_gap")], [
                (item["file"], item["offset"], item["kind"])
                for item in queue if item.get("kind") == "unclaimed_code_gap"
            ])
            self.assertFalse(any(item.get("kind") == "ghidra_function" for item in queue))
            self.assertNotIn(16, gap_mock.call_args.args[3])
            stats = result["discovery"]["code_gaps"]["SRUN_A.P"]
            self.assertEqual({
                "uncovered_intervals": 2,
                "uncovered_bytes": 56,
                "even_offsets_scanned": 16,
                "candidate_entries_added": 1,
            }, stats)
            ghidra = result["discovery"]["ghidra_function_discovery"]
            self.assertEqual(0, ghidra["new_queue_candidates"])
            self.assertEqual(1, ghidra["skipped_accepted_overlap"])

    def test_manifest_removal_invalidates_reuse(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            prior = [{"id": "u1", "file": "SRUN_A.P", "start": 16,
                      "end_exclusive": 24, "sha256": "b"}]
            output, cache_path, _ = self._snapshot(root, {
                "SRUN_A.P": {"mtime_ns": 10, "size": 8, "sha256": "a" * 64,
                             "binary_metadata": {"marker": "same"}}
            }, old_manifest=prior)
            with (
                mock.patch.object(build_function_queue, "_incremental_context_sha256", return_value="context"),
                mock.patch.object(build_function_queue, "_binary_fingerprints", return_value={
                    "SRUN_A.P": {"mtime_ns": 10, "size": 8, "sha256": "a" * 64,
                                 "binary_metadata": {"marker": "same"}}
                }),
            ):
                self.assertIsNone(build_function_queue._read_incremental_cache(output, cache_path, root))


if __name__ == "__main__":
    unittest.main()
