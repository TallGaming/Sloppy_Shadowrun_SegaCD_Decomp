from __future__ import annotations

import hashlib
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import verify_receipts


HEAD = "a" * 40
UNIT = {"id": "unit", "file": "X.P", "file_lba": 1, "start": 2, "end_exclusive": 4, "length": 2, "sha256": "b" * 64, "authored_source": "src/units/unit.asm"}
MANIFEST = {"assembly_units": [UNIT], "files": [{"role": "track_1_data", "sha256": "c" * 64}]}
MANIFEST_SHA = hashlib.sha256(json.dumps(MANIFEST).encode()).hexdigest()


class ReceiptChecks(unittest.TestCase):
    def receipt(self) -> dict:
        return {"schema_version": 1, "kind": "assembly_unit", "git_head": HEAD, "manifest_sha256": MANIFEST_SHA, "unit": UNIT, "source_sha256": "d" * 64, "verification": {"component_exact": True, "canonical_sha256": UNIT["sha256"]}}

    def test_unit_receipt_accepts_historical_bindings(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "unit.json"
            path.write_text(json.dumps(self.receipt()), encoding="utf-8")
            with mock.patch.object(verify_receipts, "historical_manifest", return_value=(MANIFEST, MANIFEST_SHA)), mock.patch.object(verify_receipts, "source_hash_at", return_value="d" * 64):
                verify_receipts.verify_receipt(path)

    def test_manifest_hash_tamper_is_rejected(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "unit.json"
            data = self.receipt()
            data["manifest_sha256"] = "0" * 64
            path.write_text(json.dumps(data), encoding="utf-8")
            with mock.patch.object(verify_receipts, "historical_manifest", return_value=(MANIFEST, MANIFEST_SHA)):
                with self.assertRaisesRegex(ValueError, "manifest SHA-256"):
                    verify_receipts.verify_receipt(path)

    def test_source_hash_tamper_is_rejected(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "unit.json"
            path.write_text(json.dumps(self.receipt()), encoding="utf-8")
            with mock.patch.object(verify_receipts, "historical_manifest", return_value=(MANIFEST, MANIFEST_SHA)), mock.patch.object(verify_receipts, "source_hash_at", return_value="0" * 64):
                with self.assertRaisesRegex(ValueError, "source SHA-256"):
                    verify_receipts.verify_receipt(path)

    def test_full_receipt_rejects_missing_enrolled_unit(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "full.json"
            receipt = {"schema_version": 1, "kind": "full_natural_gate", "git_head": HEAD, "manifest_sha256": MANIFEST_SHA, "assembly_units": ["legacy-pilot"], "static": {"iso_sha256": "c" * 64, "canonical_iso_sha256": "c" * 64, "non_target_bytes_verified": 1}, "runtime": {"first_frame": 1, "last_frame": 2, "instruction_count": 2, "static_receipt_sha256": "e" * 64}}
            path.write_text(json.dumps(receipt), encoding="utf-8")
            with mock.patch.object(verify_receipts, "historical_manifest", return_value=(MANIFEST, MANIFEST_SHA)):
                with self.assertRaisesRegex(ValueError, "unit list"):
                    verify_receipts.verify_receipt(path)


if __name__ == "__main__":
    unittest.main()
