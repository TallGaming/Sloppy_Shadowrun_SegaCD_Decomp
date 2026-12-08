"""Permanent exclusion of the two canonical vendor modules."""

import json
import unittest
from pathlib import Path
from unittest import mock

from tools import assembly_units, baseline, reintegrate


def candidate(name="SRUN_A.P", *, lba=9, start=0, end=2):
    return {
        "id": "candidate",
        "file": name,
        "file_lba": lba,
        "start": start,
        "end_exclusive": end,
        "length": end - start,
        "sha256": "0" * 64,
        "authored_source": "src/candidate.asm",
    }


class VendorPreservationTests(unittest.TestCase):
    def test_vendor_filename_and_relative_paths_are_rejected(self):
        for name in ("MSCDM.BIN", "mscds.bin", "dir/Mscdm.Bin", r"dir\MSCDS.bin"):
            with self.subTest(name=name):
                with self.assertRaisesRegex(ValueError, "vendor module .* permanently protected"):
                    assembly_units.load_units({"assembly_units": [candidate(name)]})

    def test_vendor_disc_extents_reject_spoofed_names_and_crossing_ranges(self):
        for name, start, end in assembly_units.VENDOR_EXTENTS:
            for lo, hi in ((start - 1, start + 1), (start, start + 2),
                           (end - 1, end + 1), (start - 1, end + 1)):
                with self.subTest(name=name, lo=lo, hi=hi):
                    with self.assertRaisesRegex(ValueError, f"overlaps permanently protected vendor module {name}"):
                        assembly_units.load_units({"assembly_units": [candidate(lba=0, start=lo, end=hi)]})

    def test_ranges_touching_vendor_extents_are_not_overlaps(self):
        for name, start, end in assembly_units.VENDOR_EXTENTS:
            for lo, hi in ((start - 2, start), (end, end + 2)):
                with self.subTest(name=name, lo=lo):
                    self.assertEqual(1, len(assembly_units.load_units({
                        "assembly_units": [candidate(lba=0, start=lo, end=hi)]
                    })))

    def test_real_game_entries_remain_valid(self):
        manifest = json.loads(assembly_units.MANIFEST_PATH.read_text(encoding="utf-8"))
        self.assertEqual(len(manifest["assembly_units"]), len(assembly_units.load_units(manifest)))

    def test_pilot_is_guarded_by_name_and_disc_extent(self):
        for pilot in (
            {"file": "modules/mscdm.bin", "file_lba": 9, "start": 0, "end_exclusive": 2},
            {"file": "game.prg", "file_lba": 659, "start": 0, "end_exclusive": 2},
        ):
            with self.subTest(pilot=pilot):
                with self.assertRaisesRegex(ValueError, "permanently protected"):
                    assembly_units.load_units({"pilot": pilot})

    def test_noncanonical_sector_geometry_cannot_bypass_guard(self):
        with self.assertRaisesRegex(ValueError, "canonical sector_size must be 2048"):
            assembly_units.load_units({"disc": {"sector_size": 1}, "assembly_units": [candidate()]})

    def test_identity_validation_rechecks_vendor_guard(self):
        for name in ("MSCDM.BIN", "MSCDS.BIN"):
            with self.subTest(name=name):
                with self.assertRaisesRegex(ValueError, "permanently protected"):
                    assembly_units.validate_canonical_identity(
                        candidate(name), {"disc": {"sector_size": 2048}}, Path("unused.iso"), {"files": []}
                    )

    def test_public_baseline_and_legacy_gate_reject_before_build(self):
        manifest = {"pilot": {"file": "MSCDS.BIN", "file_lba": 9, "start": 0, "end_exclusive": 2}}
        with mock.patch.object(baseline, "load_json", return_value=manifest), \
             mock.patch.object(baseline, "build_and_verify") as build:
            with self.assertRaisesRegex(ValueError, "permanently protected"):
                baseline.build_pilot_and_manifest_units()
            build.assert_not_called()
            with self.assertRaisesRegex(ValueError, "permanently protected"):
                baseline.verify()
        with mock.patch.object(reintegrate, "load_context", return_value=(manifest, Path("unused"))), \
             mock.patch.object(reintegrate, "assemble_pilot") as assemble:
            with self.assertRaisesRegex(ValueError, "permanently protected"):
                reintegrate.prepare_static_disc()
            assemble.assert_not_called()


if __name__ == "__main__":
    unittest.main()
