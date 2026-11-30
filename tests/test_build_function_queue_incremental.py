from __future__ import annotations

import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import build_function_queue


class IncrementalQueueCacheTests(unittest.TestCase):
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
