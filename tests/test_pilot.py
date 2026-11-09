from __future__ import annotations

import json
import shutil
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import pilot


class PilotBuildChecks(unittest.TestCase):
    def isolated_build_paths(self, directory: str, *, mutate_table: bool = False):
        root = Path(directory)
        source = root / "srun_a_controller.asm"
        if mutate_table:
            text = pilot.SOURCE.read_text(encoding="utf-8")
            self.assertEqual(1, text.count("$0132"))
            source.write_text(text.replace("$0132", "$0131"), encoding="utf-8", newline="\n")
        else:
            shutil.copy2(pilot.SOURCE, source)
        output_dir = root / "build"
        return (
            mock.patch.object(pilot, "SOURCE", source),
            mock.patch.object(pilot, "OUTPUT_DIR", output_dir),
            mock.patch.object(pilot, "OUTPUT", output_dir / "srun_a_controller.bin"),
            mock.patch.object(pilot, "LISTING", output_dir / "srun_a_controller.lst"),
            mock.patch.object(pilot, "RECEIPT", output_dir / "receipt.json"),
        )

    def test_source_only_build_does_not_open_reference_inputs(self) -> None:
        unavailable = Path("Z:/intentionally-unavailable-shadowrun-reference")
        with tempfile.TemporaryDirectory() as directory:
            source_patch, output_dir_patch, output_patch, listing_patch, receipt_patch = self.isolated_build_paths(directory)
            with (
                source_patch,
                output_dir_patch,
                output_patch,
                listing_patch,
                receipt_patch,
                mock.patch.object(pilot, "MANIFEST_PATH", unavailable / "manifest.json"),
                mock.patch.object(pilot, "LOCAL_PATHS", unavailable / "local.paths.json"),
            ):
                expected_source_hash = pilot.sha256_file(pilot.SOURCE)
                receipt = pilot.assemble_pilot()
        self.assertEqual(pilot.PILOT_LENGTH, receipt["output_length"])
        self.assertEqual(pilot.PILOT_SHA256, receipt["output_sha256"])
        self.assertEqual(expected_source_hash, receipt["source_sha256"])

    def test_changed_table_word_reaches_exact_canonical_diagnostic(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            source_patch, output_dir_patch, output_patch, listing_patch, receipt_patch = self.isolated_build_paths(
                directory, mutate_table=True
            )
            with source_patch, output_dir_patch, output_patch, listing_patch, receipt_patch:
                receipt = pilot.assemble_pilot()
                self.assertNotEqual(pilot.PILOT_SHA256, receipt["output_sha256"])
                self.assertIn("canonical comparison pending", receipt["status"])
                with self.assertRaisesRegex(
                    ValueError,
                    r"pilot \+0x185 \(file 0x1AF, disc 0x7311AF\): built=0x31, reference=0x32",
                ):
                    pilot.verify_canonical_slice()

    def test_expected_byte_mismatch_reports_first_offset(self) -> None:
        expected = bytes(range(16))
        actual = expected[:7] + bytes([expected[7] ^ 0xFF]) + expected[8:]
        with self.assertRaisesRegex(ValueError, r"pilot \+0x7.*file 0x31"):
            pilot.require_exact(actual, expected, context="test mismatch")

    def test_wrong_pinned_assembler_is_rejected(self) -> None:
        lock = json.loads(pilot.LOCK_PATH.read_text(encoding="utf-8"))
        with tempfile.TemporaryDirectory() as directory:
            fake = Path(directory) / "vasmm68k_mot.exe"
            fake.write_bytes(b"not the pinned assembler")
            lock["vasm"]["executable_path"] = str(fake)
            with self.assertRaisesRegex(ValueError, "hash mismatch"):
                pilot.check_locked_assembler(lock)

    def test_incbin_shortcut_is_rejected(self) -> None:
        with self.assertRaisesRegex(ValueError, "must not include"):
            pilot.reject_source_shortcuts('incbin "SRUN_A.P"\n')


if __name__ == "__main__":
    unittest.main()
