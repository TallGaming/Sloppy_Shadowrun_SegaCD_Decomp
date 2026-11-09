from __future__ import annotations

import hashlib
import shutil
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import pilot, reintegrate


class ReintegrationFailureChecks(unittest.TestCase):
    def fixture(self, directory: str) -> tuple[Path, bytes, int, bytes, str]:
        reference = Path(directory) / "reference.iso"
        canonical = bytes(range(64))
        reference.write_bytes(canonical)
        offset = 16
        payload = canonical[offset : offset + 4]
        return reference, canonical, offset, payload, hashlib.sha256(canonical).hexdigest()

    def test_altered_payload_is_inserted_then_fails_whole_comparison(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            reference, _, offset, _, canonical_hash = self.fixture(directory)
            rebuilt = Path(directory) / "rebuilt.iso"
            altered = bytes.fromhex("aabbccdd")
            reintegrate.insert_payload(reference, rebuilt, altered, offset)
            self.assertEqual(altered, rebuilt.read_bytes()[offset : offset + len(altered)])
            with self.assertRaisesRegex(ValueError, r"whole-image mismatch at disc 0x10"):
                reintegrate.verify_exact_reintegration(
                    reference,
                    rebuilt,
                    altered,
                    offset,
                    expected_length=64,
                    expected_whole_sha256=canonical_hash,
                )

    def test_wrong_insertion_offset_fails_non_target_comparison(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            reference, _, offset, payload, canonical_hash = self.fixture(directory)
            rebuilt = Path(directory) / "rebuilt.iso"
            reintegrate.insert_payload(reference, rebuilt, payload, offset + 4)
            with self.assertRaisesRegex(ValueError, r"non-target byte differs at disc 0x14"):
                reintegrate.verify_exact_reintegration(
                    reference,
                    rebuilt,
                    payload,
                    offset,
                    expected_length=64,
                    expected_whole_sha256=canonical_hash,
                )

    def test_truncated_output_fails_length_gate(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            reference, canonical, offset, payload, canonical_hash = self.fixture(directory)
            rebuilt = Path(directory) / "rebuilt.iso"
            reintegrate.insert_payload(reference, rebuilt, payload, offset)
            rebuilt.write_bytes(canonical[:-1])
            with self.assertRaisesRegex(ValueError, r"length mismatch: expected 64, got 63"):
                reintegrate.verify_exact_reintegration(
                    reference,
                    rebuilt,
                    payload,
                    offset,
                    expected_length=64,
                    expected_whole_sha256=canonical_hash,
                )

    def test_changed_canonical_input_is_rejected(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            reference, canonical, _, _, canonical_hash = self.fixture(directory)
            changed = bytearray(canonical)
            changed[3] ^= 0xFF
            reference.write_bytes(changed)
            with self.assertRaisesRegex(ValueError, "canonical input hash changed"):
                reintegrate.verify_reference_identity(
                    reference, expected_length=64, expected_sha256=canonical_hash
                )

    def test_output_inside_reference_tree_is_rejected(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            reference_root = Path(directory) / "reference"
            reference_root.mkdir()
            with self.assertRaisesRegex(ValueError, "refusing to write inside canonical reference tree"):
                reintegrate.validate_output_root(reference_root / "rebuilt", reference_root)

    def test_failed_source_build_invalidates_stale_artifacts(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "broken.asm"
            shutil.copy2(pilot.SOURCE, source)
            source.write_text(
                "        definitely_not_a_68000_instruction\n" + source.read_text(encoding="utf-8"),
                encoding="utf-8",
                newline="\n",
            )
            output_dir = root / "build"
            output_dir.mkdir()
            output = output_dir / "pilot.bin"
            listing = output_dir / "pilot.lst"
            receipt = output_dir / "receipt.json"
            for path in (output, listing, receipt):
                path.write_text("stale matched evidence", encoding="ascii")
            with (
                mock.patch.object(pilot, "SOURCE", source),
                mock.patch.object(pilot, "OUTPUT_DIR", output_dir),
                mock.patch.object(pilot, "OUTPUT", output),
                mock.patch.object(pilot, "LISTING", listing),
                mock.patch.object(pilot, "RECEIPT", receipt),
            ):
                with self.assertRaisesRegex(ValueError, "vasm failed"):
                    pilot.assemble_pilot()
            self.assertFalse(output.exists())
            self.assertFalse(listing.exists())
            self.assertFalse(receipt.exists())

    def test_failed_gate_build_invalidates_stale_gate_receipt(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            gate_receipt = root / "gate_receipt.json"
            gate_receipt.write_text('{"status":"stale matched gate"}\n', encoding="utf-8")
            with (
                mock.patch.object(reintegrate, "OUTPUT_ROOT", root),
                mock.patch.object(reintegrate, "GATE_RECEIPT", gate_receipt),
                mock.patch.object(reintegrate, "load_context", return_value=({}, root / "reference")),
                mock.patch.object(reintegrate, "validate_output_root", return_value=root),
                mock.patch.object(reintegrate, "assemble_pilot", side_effect=ValueError("forced build failure")),
            ):
                with self.assertRaisesRegex(ValueError, "forced build failure"):
                    reintegrate.prepare_static_disc()
            self.assertFalse(gate_receipt.exists())


if __name__ == "__main__":
    unittest.main()
