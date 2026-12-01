from __future__ import annotations

import tempfile
import unittest
from pathlib import Path

from tools.sync_workspaces import sync_workspaces


class SyncWorkspaceTests(unittest.TestCase):
    def _fixtures(self, root: Path):
        source = root / "canonical"
        destination = root / "shared"
        (source / "src" / "units").mkdir(parents=True)
        (source / "docs" / "nested").mkdir(parents=True)
        (source / "reference").mkdir()
        (destination / ".git").mkdir(parents=True)
        (destination / "config").mkdir()
        (source / "src" / "units" / "unit.asm").write_text("rts\n", encoding="utf-8")
        (source / "docs" / "nested" / "guide.md").write_text("guide\n", encoding="utf-8")
        (source / "agent.md").write_text("project index\n", encoding="utf-8")
        for name in ("manifest.json", "function_queue.json", "function_census.json"):
            (source / "reference" / name).write_text(name, encoding="utf-8")
        (destination / "config" / "function_queue_attempts.jsonl").write_text("append-only\n", encoding="utf-8")
        (destination / ".git" / "HEAD").write_text("git-metadata\n", encoding="utf-8")
        return source, destination

    def test_sync_is_hash_verified_atomic_scope_and_idempotent(self):
        with tempfile.TemporaryDirectory() as temporary:
            source, destination = self._fixtures(Path(temporary))
            first = sync_workspaces(source, destination, require_git=True)
            self.assertTrue(first["verified"])
            self.assertEqual(6, first["copied"])
            self.assertEqual("project index\n", (destination / "agent.md").read_text(encoding="utf-8"))
            self.assertEqual("append-only\n", (destination / "config" / "function_queue_attempts.jsonl").read_text())
            self.assertEqual("git-metadata\n", (destination / ".git" / "HEAD").read_text())

            second = sync_workspaces(source, destination, require_git=True)
            self.assertEqual(0, second["copied"])
            self.assertEqual(6, second["unchanged"])
            checked = sync_workspaces(source, destination, check=True, require_git=True)
            self.assertTrue(checked["verified"])
            self.assertEqual(6, checked["unchanged"])

    def test_prune_is_limited_to_managed_source_and_docs(self):
        with tempfile.TemporaryDirectory() as temporary:
            source, destination = self._fixtures(Path(temporary))
            (destination / "src").mkdir()
            (destination / "src" / "stale.asm").write_text("stale", encoding="utf-8")
            (destination / "docs").mkdir()
            (destination / "docs" / "stale.md").write_text("stale", encoding="utf-8")
            append_only = destination / "docs" / "pre-park-2026-11-27.md"
            append_only.write_text("historical ledger\n", encoding="utf-8")
            result = sync_workspaces(source, destination, prune=True, require_git=True)
            self.assertTrue(result["verified"])
            self.assertFalse((destination / "src" / "stale.asm").exists())
            self.assertFalse((destination / "docs" / "stale.md").exists())
            self.assertTrue(append_only.exists())
            self.assertIn("docs/pre-park-2026-11-27.md", result["preserved_extra_managed_files"])
            self.assertTrue((destination / "config" / "function_queue_attempts.jsonl").exists())
            self.assertTrue((destination / ".git" / "HEAD").exists())

    def test_sync_refuses_to_replace_divergent_append_only_ledger(self):
        with tempfile.TemporaryDirectory() as temporary:
            source, destination = self._fixtures(Path(temporary))
            source_ledger = source / "docs" / "pre-park-2026-11-30.md"
            destination_ledger = destination / "docs" / "pre-park-2026-11-30.md"
            source_ledger.write_text("old attempt\nnew canonical attempt\n", encoding="utf-8")
            destination_ledger.parent.mkdir(parents=True, exist_ok=True)
            destination_ledger.write_text("old attempt\nunique shared attempt\n", encoding="utf-8")

            with self.assertRaisesRegex(ValueError, "append-only ledger"):
                sync_workspaces(source, destination, require_git=True)

            self.assertEqual(
                "old attempt\nunique shared attempt\n",
                destination_ledger.read_text(encoding="utf-8"),
            )

    def test_sync_allows_appending_to_shared_ledger_prefix(self):
        with tempfile.TemporaryDirectory() as temporary:
            source, destination = self._fixtures(Path(temporary))
            source_ledger = source / "docs" / "pre-park-2026-11-30.md"
            destination_ledger = destination / "docs" / "pre-park-2026-11-30.md"
            source_ledger.write_text("old attempt\nnew canonical attempt\n", encoding="utf-8")
            destination_ledger.parent.mkdir(parents=True, exist_ok=True)
            destination_ledger.write_text("old attempt\n", encoding="utf-8")

            result = sync_workspaces(source, destination, require_git=True)

            self.assertTrue(result["verified"])
            self.assertEqual(source_ledger.read_bytes(), destination_ledger.read_bytes())


if __name__ == "__main__":
    unittest.main()
