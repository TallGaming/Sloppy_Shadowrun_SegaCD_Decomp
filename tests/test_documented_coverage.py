"""Guard the hand-maintained match index against the canonical manifest."""
import json
import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class DocumentationIndexTests(unittest.TestCase):
    def test_every_enrolled_function_has_one_correct_index_row(self):
        manifest = json.loads((ROOT / "reference/manifest.json").read_text(encoding="utf-8"))
        units = manifest["assembly_units"]
        index = (ROOT / "agent.md").read_text(encoding="utf-8")
        table = index.split("## Verified functions since the pilot", 1)[1].split("## ", 1)[0]
        rows = re.findall(r"^\| [^|]+ \| (\S+) \+0x([\da-fA-F]+) \| (\d+) \| \[[^\]]+\]\(([^)]+)\) \|$", table, re.M)
        observed = [(file, int(offset, 16), int(size), src) for file, offset, size, src in rows]
        expected = [(u["file"], u["start"], u["length"], u["authored_source"]) for u in units]
        self.assertCountEqual(observed, expected)

    def test_current_coverage_in_status_agrees_with_manifest(self):
        manifest = json.loads((ROOT / "reference/manifest.json").read_text(encoding="utf-8"))
        coverage = sum(u["length"] for u in manifest["assembly_units"])
        pilot = manifest["pilot"]
        coverage += pilot["end_exclusive"] - pilot["start"]
        status = (ROOT / "docs/STATUS.md").read_text(encoding="utf-8")
        match = re.search(r"total authored coverage is ([\d,]+) bytes", status)
        self.assertIsNotNone(match, "update the current coverage statement in STATUS")
        self.assertEqual(int(match[1].replace(",", "")), coverage)
        self.assertIn(f"**{len(manifest['assembly_units']) + 1} total**", status)
