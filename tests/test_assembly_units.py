from __future__ import annotations

import hashlib
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import assembly_units


def unit(unit_id: str, start: int, end: int, *, file_name: str = "UNIT.P") -> dict:
    return {
        "id": unit_id, "file": file_name, "file_lba": 9, "start": start,
        "end_exclusive": end, "length": end - start, "sha256": "0" * 64,
        "authored_source": f"src/{unit_id}.asm",
    }


class AssemblyUnitManifestChecks(unittest.TestCase):
    def test_overlay_units_can_share_one_source(self) -> None:
        first = unit("first", 0, 8, file_name="A.P")
        second = unit("second", 16, 24, file_name="M.PRG")
        second["file_lba"] = 10
        second["authored_source"] = first["authored_source"]
        loaded = assembly_units.load_units({"assembly_units": [first, second]})
        self.assertEqual(len(loaded), 2)
        self.assertEqual(loaded[0]["source_path"], loaded[1]["source_path"])

    def test_overlapping_units_are_rejected_before_any_build(self) -> None:
        with self.assertRaisesRegex(ValueError, r"second: overlaps first"):
            assembly_units.load_units({"assembly_units": [unit("first", 0, 8), unit("second", 7, 12)]})

    def test_unit_overlap_with_legacy_pilot_is_rejected(self) -> None:
        manifest = {"pilot": {"file_lba": 9, "start": 2, "end_exclusive": 8}, "assembly_units": [unit("new", 6, 12)]}
        with self.assertRaisesRegex(ValueError, r"new: overlaps legacy pilot"):
            assembly_units.load_units(manifest)

    def test_canonical_identity_rejects_wrong_lba(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            inventory_path = root / "reference" / "inventory.json"
            inventory_path.parent.mkdir()
            inventory_path.write_text(json.dumps({"files": [{"filename": "UNIT.P", "lba": 10, "length": 16, "offset": 20480}]}), encoding="utf-8")
            iso = root / "canonical.iso"
            iso.write_bytes(bytes(32768))
            with mock.patch.object(assembly_units, "REPO_ROOT", root):
                checked = assembly_units.load_units({"assembly_units": [unit("identity", 0, 4)]})[0]
                with self.assertRaisesRegex(ValueError, r"file_lba does not identify canonical UNIT.P"):
                    assembly_units.validate_canonical_identity(
                        checked, {"disc": {"sector_size": 2048}}, iso,
                        {"files": [{"filename": "UNIT.P", "lba": 10, "length": 16, "offset": 20480}]},
                    )

    def test_exact_reintegration_rejects_a_gap_mutation(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            reference = root / "reference.iso"
            rebuilt = root / "rebuilt.iso"
            reference.write_bytes(bytes(range(64)))
            rebuilt.write_bytes(bytes(range(64)))
            payload = b"\x10\x11\x12\x13"
            built_root = root / "build" / "units" / "one"
            built_root.mkdir(parents=True)
            (built_root / "unit.bin").write_bytes(payload)
            data = bytearray(rebuilt.read_bytes())
            data[20:24] = payload
            data[8] ^= 0xFF  # outside the declared replacement
            rebuilt.write_bytes(data)
            context = {"units": [{"id": "one", "disc_offset": 20, "length": 4}], "source_iso": reference,
                       "rebuilt_iso": rebuilt, "iso_entry": {"length": 64, "sha256": hashlib.sha256(reference.read_bytes()).hexdigest()}}
            with mock.patch.object(assembly_units, "REPO_ROOT", root), mock.patch("tools.reintegrate.REPO_ROOT", root):
                from tools import reintegrate
                with self.assertRaisesRegex(ValueError, r"non-target byte differs at disc 0x8"):
                    reintegrate.verify_manifest_reintegration(context)

    def test_exact_reintegration_checks_legacy_pilot_and_new_unit_individually(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            reference, rebuilt = root / "reference.iso", root / "rebuilt.iso"
            canonical = bytes(range(64))
            reference.write_bytes(canonical)
            pilot_output, unit_output = root / "pilot.bin", root / "unit.bin"
            pilot_output.write_bytes(canonical[8:12])
            unit_output.write_bytes(canonical[20:24])
            context = {"units": [
                {"id": "legacy-pilot", "disc_offset": 8, "length": 4, "output_path": str(pilot_output)},
                {"id": "new", "disc_offset": 20, "length": 4, "output_path": str(unit_output)},
            ], "source_iso": reference, "rebuilt_iso": rebuilt,
            "iso_entry": {"length": 64, "sha256": hashlib.sha256(canonical).hexdigest()}}
            for broken_offset, expression in ((8, r"legacy-pilot: rebuilt target differs"), (20, r"new: rebuilt target differs")):
                data = bytearray(canonical)
                data[broken_offset] ^= 0xFF
                rebuilt.write_bytes(data)
                from tools import reintegrate
                with self.assertRaisesRegex(ValueError, expression):
                    reintegrate.verify_manifest_reintegration(context)

    def test_insert_units_writes_pilot_and_new_unit_ranges(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source, destination = root / "source.iso", root / "rebuilt.iso"
            source.write_bytes(bytes(range(32)))
            pilot, new = root / "pilot.bin", root / "new.bin"
            pilot.write_bytes(b"PIL!")
            new.write_bytes(b"NEW?")
            units = [
                {"id": "legacy-pilot", "disc_offset": 4, "length": 4, "output_path": str(pilot)},
                {"id": "new", "disc_offset": 20, "length": 4, "output_path": str(new)},
            ]
            assembly_units.insert_units(source, destination, units)
            self.assertEqual(b"PIL!", destination.read_bytes()[4:8])
            self.assertEqual(b"NEW?", destination.read_bytes()[20:24])


if __name__ == "__main__":
    unittest.main()
