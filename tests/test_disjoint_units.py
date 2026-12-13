"""Track D guards and the canonical SRUN_A.P disjoint-body regression."""
from __future__ import annotations

import copy
import json
import tempfile
import unittest
from datetime import datetime, timezone
from pathlib import Path
from unittest import mock

from capstone import m68k_const as m68k

from tools import assembly_units, build_function_queue, queue, queue_dedupe, queue_priority, reintegrate, track_d
from tools.function_census import _canonical_game_bytes, _strict_decoder


ROOT = Path(__file__).resolve().parents[1]
RANGES = [(0x5966, 0x5AA6), (0x5AAC, 0x5B0A), (0x5B10, 0x5B44)]
IMAGE_HASH = "0e6b024d7a77ed1b3ea54bf26b6a5c789f5df0313b008266f33e3572cf40a639"
CODE_HASH = "a14067e3c72089db00a1c839f2c843c26ded8961759377b7502a13d19586bab9"


class TrackDTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.blobs, cls.inventory_by_name, cls.manifest = _canonical_game_bytes(ROOT)
        cls.blob = cls.blobs["SRUN_A.P"]
        cls.map = json.loads((ROOT / "reference/code_map.json").read_text(encoding="utf-8"))
        cls.image = next(x for x in cls.map["images"] if x["file"] == "SRUN_A.P")
        cls.body = next(x for x in cls.image["track_d_bodies"] if x["primary_entry"] == 0x5966)
        cls.starts = {pc - cls.image["load_base"] for pc in cls.image["instruction_starts"]}
        cls.kinds = [None] * len(cls.blob)
        for region in cls.image["regions"]:
            cls.kinds[region["start"]:region["end"]] = [region["kind"]] * (region["end"] - region["start"])
        cls.scratch = ROOT / "build" / "test-tmp"
        cls.scratch.mkdir(parents=True, exist_ok=True)

    def unit(self):
        return {"id": "track-d-anchor", "file": "SRUN_A.P",
                "file_lba": self.inventory_by_name["SRUN_A.P"]["lba"],
                "start": RANGES[0][0], "end_exclusive": RANGES[-1][1],
                "primary_entry": 0x5966,
                "length": 466, "sha256": CODE_HASH, "image_sha256": IMAGE_HASH,
                "ranges": copy.deepcopy(self.body["ranges"]),
                "entries": [entry["offset"] for entry in self.body["entries"]],
                "cross_range_edges": copy.deepcopy(self.body["cross_range_edges"]),
                "authored_source": "src/track_d_fixture.asm"}

    def assembly_source(self):
        # This test-only source is reconstructed as actual instructions, not
        # opcode directives.  Every intra-body branch uses a native label.
        lines = ["        org $ff5966"]
        decoder = _strict_decoder()
        base = self.image["load_base"]
        for index, (start, end) in enumerate(RANGES):
            if index:
                lines.append("        ds.b 6")
            for insn in decoder.disasm(self.blob[start:end], base + start):
                offset = insn.address - base
                operand = insn.op_str.replace(" ", "")
                if insn.operands and insn.operands[-1].type == m68k.M68K_OP_BR_DISP:
                    target = track_d._target(insn, base)
                    if any(a <= target < b for a, b in RANGES):
                        operand = f"L_{target:04x}"
                lines.extend((f"L_{offset:04x}:", f"        {insn.mnemonic} {operand}"))
        return "\n".join(lines) + "\n"

    def test_anchor_native_assembly_hashes_branches_and_gap_safe_patching(self):
        unit = self.unit()
        self.assertEqual(IMAGE_HASH, track_d.digest(self.blob))
        self.assertEqual(RANGES, track_d.check_hashes(unit, self.blob))
        self.assertEqual(466, sum(b - a for a, b in RANGES))
        self.assertEqual(bytes.fromhex("6100d7a84e75"), self.blob[0x5AA6:0x5AAC])
        self.assertEqual(bytes.fromhex("6100d7444e75"), self.blob[0x5B0A:0x5B10])
        edges = track_d.inspect_body(self.blob, RANGES, unit["entries"], self.image["load_base"],
                                     self.starts, code_kinds=self.kinds)
        self.assertEqual(edges, unit["cross_range_edges"])
        self.assertIn({"source": 0x5A62, "target": 0x5ABC, "kind": "branch"}, edges)
        self.assertIn({"source": 0x5AA2, "target": 0x5B26, "kind": "branch"}, edges)
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            root = Path(name)
            source = root / "anchor.asm"
            source.write_text(self.assembly_source(), encoding="utf-8", newline="\n")
            unit["source_path"] = source
            with mock.patch.object(assembly_units, "OUTPUT_ROOT", root / "units"):
                assembly_units.assemble_unit(unit)
                built = assembly_units.output_path_for(unit).read_bytes()
                track_d.validate_payload(unit, built)
                local = json.loads((ROOT / "config/local.paths.json").read_text(encoding="utf-8"))
                track = next(f for f in self.manifest["files"] if f["role"] == "track_1_data")
                iso = Path(local["reference_root"]) / track["name"]
                inventory = json.loads((ROOT / "reference/inventory.json").read_text(encoding="utf-8"))
                receipt = assembly_units.verify_unit(unit, self.manifest, iso, inventory)
                self.assertIn("MATCH VERIFIED", receipt["status"])
                real_sha256 = assembly_units.sha256_file
                def stale_sha256(path):
                    return "0" * 64 if path.name == "track_d.py" else real_sha256(path)
                with mock.patch.object(assembly_units, "sha256_file", side_effect=stale_sha256):
                    with self.assertRaisesRegex(ValueError, "stale Track D code-map input"):
                        assembly_units._verify_disjoint_unit(unit, self.manifest, iso, inventory, built,
                            receipt, root / "receipt.json", unit["file_lba"] * 2048 + unit["start"])
                for start, end in RANGES:
                    self.assertEqual(self.blob[start:end], built[start - unit["start"]:end - unit["start"]])
                changed = bytearray(self.blob)
                for start, end in RANGES:
                    changed[start:end] = bytes(x ^ 1 for x in changed[start:end])
                original, rebuilt = root / "input.bin", root / "output.bin"
                original.write_bytes(changed)
                patched_unit = dict(unit, file_lba=0, disc_offset=unit["start"])
                assembly_units.insert_units(original, rebuilt, [patched_unit])
                self.assertEqual(self.blob, rebuilt.read_bytes())
                context = {"units": [patched_unit], "source_iso": original, "rebuilt_iso": rebuilt,
                           "iso_entry": {"length": len(self.blob), "sha256": IMAGE_HASH}}
                result = reintegrate.verify_manifest_reintegration(context)
                self.assertEqual(466, result["authored_rebuilt_iso_bytes"])
                broken = bytearray(rebuilt.read_bytes())
                broken[0x5AA6] ^= 1
                rebuilt.write_bytes(broken)
                with self.assertRaisesRegex(ValueError, "non-target byte differs"):
                    reintegrate.verify_manifest_reintegration(context)

    def test_multi_entry_queue_metadata_and_historical_baseline(self):
        item = {"file": "SRUN_A.P", "offset": "0x5966", "kind": "ghidra_function"}
        legacy = {"file": "SRUN_A.P", "offset": "0x308", "kind": "legacy"}
        other = {"file": "COM_42.P", "offset": "0x476E", "kind": "ghidra_function"}
        result = {"queue": [item, legacy, other]}
        build_function_queue.attach_track_d(result, self.blobs, ROOT)
        self.assertEqual([0x5966, 0x5A54], [entry["offset"] for entry in item["track_d"]["entries"]])
        self.assertIn("pointer", " ".join(item["track_d"]["entries"][0]["evidence"]))
        self.assertTrue(item["track_d"]["entries"][1]["callback_edge_ids"])
        incoming = [edge for entry in other["track_d"]["entries"] for edge in entry["incoming"]]
        self.assertIn({"kind": "call", "source": 0x8472}, incoming)
        self.assertIn({"kind": "branch", "source": 0x475C}, incoming)
        self.assertNotIn("track_d", legacy)
        self.assertEqual(self.map["baseline_expected"], self.map["baseline"])
        sliced = queue_priority.candidate_slices([item], self.blobs, [], ROOT)[0]
        self.assertEqual(466, len(sliced[3]))
        self.assertEqual(CODE_HASH, track_d.digest(sliced[3]))
        self.assertEqual("track-d-strict-mapped-cfg", sliced[4])
        with mock.patch.object(queue_priority, "load_corpus", return_value={"SRUN_A.P": self.blob}), \
             mock.patch.object(queue_priority, "screened_spans", return_value=[]), \
             mock.patch.object(queue_priority, "_instruction_index", return_value=({}, {}, {})):
            ranked = queue_priority.rank_candidates([item], ROOT)[0]
        self.assertEqual((466, CODE_HASH, 1),
                         (ranked["candidate_length"], ranked["candidate_sha256"], ranked["byte_occurrences"]))

    def test_queue_blocks_only_declared_range_overlap(self):
        item = {"file": "SRUN_A.P", "offset": "0x5966", "kind": "ghidra_function"}
        result = {"queue": [item], "accepted_coverage": [{"file": "SRUN_A.P", "start": "0x5AA6",
                  "end_exclusive": "0x5AAC", "status": "enrolled_exclude_from_assignment"}]}
        build_function_queue.attach_track_d(result, self.blobs, ROOT)
        self.assertEqual("PROVENANCE_REVIEW_REQUIRED", item["track_d"]["eligibility"])
        result["accepted_coverage"][0]["start"] = "0x5AA4"
        build_function_queue.attach_track_d(result, self.blobs, ROOT)
        self.assertEqual("BLOCKED_ENROLLED_RANGE_OVERLAP", item["track_d"]["eligibility"])
        sliced = queue_priority.candidate_slices([item], self.blobs, [], ROOT)[0]
        self.assertIsNone(sliced[2])
        self.assertEqual("track-d-enrolled-range-overlap", sliced[4])
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            path = Path(name) / "queue.json"
            path.write_text(json.dumps(result), encoding="utf-8")
            with mock.patch.object(queue, "QUEUE", path):
                self.assertEqual([], queue.candidate_inventory())

    def test_queue_and_incremental_cache_reject_stale_map_bindings(self):
        stale = copy.deepcopy(self.map)
        stale["inputs"]["reference/manifest.json"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "stale Track D code-map input"):
            build_function_queue._check_code_map_bindings(ROOT, stale)
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            root = Path(name)
            (root / "reference").mkdir()
            (root / "reference/code_map.json").write_text("{}", encoding="utf-8")
            output, cache = root / "queue.json", root / "cache.json"
            output.write_bytes(b"{}")
            cache.write_text(json.dumps({"schema_version": build_function_queue.INCREMENTAL_SCHEMA,
                "output_sha256": track_d.digest(b"{}"), "context_sha256": "test"}), encoding="utf-8")
            with mock.patch.object(build_function_queue, "_incremental_context_sha256", return_value="test"), \
                 mock.patch.object(build_function_queue, "_check_code_map_bindings", side_effect=ValueError("stale")):
                self.assertIsNone(build_function_queue._read_incremental_cache(output, cache, root, {}))

    def test_static_gate_accepts_only_an_exact_append_to_mapped_manifest(self):
        encode = lambda data: (json.dumps(data, indent=2) + "\n").encode("utf-8")
        current = copy.deepcopy(self.manifest)
        self.assertTrue(assembly_units._track_d_manifest_binding(encode(current), self.map))
        current["assembly_units"].append(self.unit())
        self.assertTrue(assembly_units._track_d_manifest_binding(encode(current), self.map))
        changed = copy.deepcopy(current)
        changed["assembly_units"][0]["length"] += 2
        self.assertFalse(assembly_units._track_d_manifest_binding(encode(changed), self.map))
        changed = copy.deepcopy(current)
        changed["assembly_units"].insert(0, changed["assembly_units"].pop())
        self.assertFalse(assembly_units._track_d_manifest_binding(encode(changed), self.map))
        changed = copy.deepcopy(current)
        changed["assembly_units"][-1]["authored_source"] = current["assembly_units"][0]["authored_source"]
        self.assertTrue(assembly_units._track_d_manifest_binding(encode(changed), self.map))
        changed["assembly_units"].append(self.unit())
        self.assertTrue(assembly_units._track_d_manifest_binding(encode(changed), self.map))
        changed["assembly_units"][0]["authored_source"] += ".changed"
        self.assertFalse(assembly_units._track_d_manifest_binding(encode(changed), self.map))
        changed = copy.deepcopy(current)
        changed["title"] += " changed"
        self.assertFalse(assembly_units._track_d_manifest_binding(encode(changed), self.map))
        self.assertFalse(assembly_units._track_d_manifest_binding(json.dumps(current).encode("utf-8"), self.map))

    def test_history_uses_code_ranges_and_match_close_uses_primary_entry(self):
        item = {"file": "SRUN_A.P", "offset": "0x5966", "candidate_length": 466, "track_d": self.body}
        at = datetime.now(timezone.utc)
        self.assertIsNone(queue._candidate_outcome(item, [("srun_a.p", 0x5AA6, 0x5AAC, at, 1, "BLOCKED")]))
        self.assertEqual("BLOCKED", queue._candidate_outcome(item, [("srun_a.p", 0x5AAC, 0x5AB0, at, 1, "BLOCKED")]))
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            root = Path(name)
            (root / "reference").mkdir()
            unit = dict(self.unit(), start=0x5900, primary_entry=0x5966)
            (root / "reference/manifest.json").write_text(json.dumps({"assembly_units": [unit]}), encoding="utf-8")
            receipt = root / "receipt.json"
            receipt.write_text(json.dumps({"status": "STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent"}), encoding="utf-8")
            with mock.patch.object(queue, "ROOT", root):
                enrolled, _, _, _, _, units = queue.match_evidence(receipt)
            self.assertIn(("SRUN_A.P", 0x5966), enrolled)
            self.assertEqual(unit, units[("SRUN_A.P", 0x5966)])

    def test_legacy_contiguous_dedupe_never_closes_a_track_d_body(self):
        item = {"file": "SRUN_A.P", "offset": "0x5966", "track_d": self.body}
        with mock.patch.object(queue_dedupe, "known_function_entries", return_value={}), \
             mock.patch.object(queue_dedupe, "decoded_cfg_extent") as decode:
            found = queue_dedupe._batch_candidates(ROOT, [item], self.blobs, [],
                        {"claims": {}, "closed": {}}, {}, "batch", "time", "queue", "inventory")
        self.assertEqual([], found)
        decode.assert_not_called()

    def test_entry_in_gap_or_instruction_is_rejected(self):
        for offset in (0x5AA8, 0x5968):
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError, "instruction boundary"):
                track_d.inspect_body(self.blob, RANGES, [0x5966, offset], self.image["load_base"], self.starts)
        unit = self.unit()
        unit["entries"] = [0x5966, 0x5AA8]
        with self.assertRaisesRegex(ValueError, "entries must be sorted code offsets"):
            assembly_units.load_units({"assembly_units": [unit]})

    def test_primary_entry_can_follow_the_first_range_start(self):
        data = bytes.fromhex("4e7560fc00004e75")
        ranges = [(0, 4), (6, 8)]
        unit = {"file": "GAME.P", "start": 0, "end_exclusive": 8, "primary_entry": 2,
                "length": 6, "entries": [2, 6], "image_sha256": track_d.digest(data),
                "sha256": track_d.digest(data[:4] + data[6:8]),
                "ranges": [{"start": a, "end_exclusive": b, "sha256": track_d.digest(data[a:b])}
                           for a, b in ranges]}
        self.assertEqual(ranges, track_d.check_hashes(unit, data))
        self.assertEqual([], track_d.inspect_body(data, ranges, [2, 6], 0, {0, 2, 6}))

    def test_branch_to_gap_is_rejected(self):
        data = bytearray(self.blob)
        data[0x5AA2:0x5AA6] = bytes.fromhex("60000004")
        with self.assertRaisesRegex(ValueError, "gap or instruction"):
            track_d.inspect_body(data, RANGES, [0x5966, 0x5A54], self.image["load_base"], self.starts)

    def test_incomplete_decode_and_unresolved_jump_are_rejected(self):
        bad_ranges = [(0x5966, 0x5AA4), *RANGES[1:]]
        with self.assertRaisesRegex(ValueError, "incomplete Track D decode"):
            track_d.inspect_body(self.blob, bad_ranges, [0x5966, 0x5A54], self.image["load_base"], self.starts)
        data = bytes.fromhex("4ed0000000004e75")
        with self.assertRaisesRegex(ValueError, "unresolved Track D jmp"):
            track_d.inspect_body(data, [(0, 2), (6, 8)], [0, 6], 0, {0, 6})
        data = bytes.fromhex("4e90000000004e75")
        with self.assertRaisesRegex(ValueError, "unresolved Track D call"):
            track_d.inspect_body(data, [(0, 2), (6, 8)], [0, 6], 0, {0, 6})
        target = next(offset for offset in range(0x5800, 0x5900, 2) if offset not in self.starts)
        data = bytearray(self.blob)
        data[0x5AA2:0x5AA6] = b"\x60\x00" + (target - 0x5AA4).to_bytes(2, "big", signed=True)
        with self.assertRaisesRegex(ValueError, "unresolved Track D branch target"):
            track_d.inspect_body(data, RANGES, [0x5966, 0x5A54], self.image["load_base"], self.starts)

    def test_overlapping_unsorted_empty_and_existing_ranges_are_rejected(self):
        for mode in ("overlap", "unsorted", "empty"):
            unit = self.unit()
            if mode == "overlap": unit["ranges"][1]["start"] = 0x5AA4
            if mode == "unsorted": unit["ranges"].reverse()
            if mode == "empty": unit["ranges"] = []
            with self.subTest(mode=mode), self.assertRaises(ValueError):
                assembly_units.load_units({"assembly_units": [unit]})
        unit = self.unit()
        other = {"id": "other", "file": unit["file"], "file_lba": unit["file_lba"],
                 "start": 0x5AA6, "end_exclusive": 0x5AAC, "length": 6,
                 "sha256": "0" * 64, "authored_source": "src/other.asm"}
        self.assertEqual(len(assembly_units.load_units({"assembly_units": [unit, other]})), 2)
        other.update(start=0x5AA4, length=8)
        with self.assertRaisesRegex(ValueError, "overlaps track-d-anchor"):
            assembly_units.load_units({"assembly_units": [unit, other]})

    def test_nested_patch_order_and_gap_identity(self):
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            folder = Path(name)
            source, output = folder / "original", folder / "patched"
            source.write_bytes(self.blob)
            outer = dict(self.unit(), file_lba=0, disc_offset=0x5966, output_path=folder / "outer")
            built = bytearray(outer["end_exclusive"] - outer["start"])
            for a, b in RANGES:
                built[a-outer["start"]:b-outer["start"]] = self.blob[a:b]
            outer["output_path"].write_bytes(built)
            inner = dict(id="helper", disc_offset=0x5AA6, length=6, output_path=folder / "helper")
            inner["output_path"].write_bytes(self.blob[0x5AA6:0x5AAC])
            for units in ([inner, outer], [outer, inner]):
                assembly_units.insert_units(source, output, units)
                self.assertEqual(output.read_bytes(), self.blob)
                context = dict(source_iso=source, rebuilt_iso=output, units=units,
                               iso_entry=dict(length=len(self.blob), sha256=IMAGE_HASH))
                result = reintegrate.verify_manifest_reintegration(context)
                self.assertEqual(result["authored_rebuilt_iso_bytes"], 472)
            with self.assertRaisesRegex(ValueError, "overlaps"):
                assembly_units.insert_units(source, output, [outer, dict(inner, disc_offset=0x5AA4)])
            inner["output_path"].write_bytes(bytes(6))
            with self.assertRaisesRegex(ValueError, "preserved gap changed"):
                assembly_units.insert_units(source, output, [outer, inner])
            self.assertEqual(output.read_bytes(), self.blob)
            changed = bytearray(self.blob)
            changed[0x5AA6:0x5AAC] = bytes(6)
            output.write_bytes(changed)
            with self.assertRaisesRegex(ValueError, "non-target byte differs"):
                reintegrate.verify_manifest_reintegration(context)

    def test_gap_tail_requires_a_mapped_matched_entry(self):
        ranges = [(0, 2), (6, 8)]
        blob = bytes.fromhex("60024e714e754e75")
        for mapped, enrolled in [({4}, set()), (set(), {4}), ({4}, {2})]:
            with self.assertRaisesRegex(ValueError, "gap or instruction"):
                track_d.inspect_body(blob, ranges, [0, 6], 0, mapped, gap_entries=enrolled)
        self.assertEqual([], track_d.inspect_body(blob, ranges, [0, 6], 0, {4}, gap_entries={4}))

    def test_gap_tail_rejects_conditional_jump_and_interior(self):
        for code, target, end in [("66024e714e754e75", 4, 2), ("4efa00024e754e75", 4, 4),
                                  ("600000004e754e75", 2, 4)]:
            with self.subTest(code=code), self.assertRaisesRegex(ValueError, "gap or instruction"):
                track_d.inspect_body(bytes.fromhex(code), [(0, end), (6, 8)], [0, 6],
                                     0, {target}, gap_entries={target})

    def test_disjoint_sequential_exit_requires_two_independent_entries(self):
        blob = bytes.fromhex("70014e7570024e75")
        ranges = [(0, 2), (4, 6)]
        for mapped, enrolled in [({2}, {2, 6}), ({2, 6}, {6}), ({2, 6}, {2, 4})]:
            with self.assertRaisesRegex(ValueError, "fallthrough"):
                track_d.inspect_body(blob, ranges, [0, 4], 0, mapped, gap_entries=enrolled)
        self.assertEqual([], track_d.inspect_body(blob, ranges, [0, 4], 0, {2, 6}, gap_entries={2, 6}))
        with self.assertRaisesRegex(ValueError, "unreachable"):
            track_d.inspect_body(blob, ranges, [0], 0, {2, 6}, gap_entries={2, 6})

    def test_sequential_exit_does_not_truncate_a_call_or_single_range(self):
        with self.assertRaisesRegex(ValueError, "fallthrough"):
            track_d.inspect_body(bytes.fromhex("70014e75"), [(0, 2)], [0], 0, {2}, gap_entries={2})
        with self.assertRaisesRegex(ValueError, "fallthrough"):
            track_d.inspect_body(bytes.fromhex("61024e754e75"), [(0, 2), (4, 6)],
                                 [0], 0, {2}, gap_entries={2})

    def test_gap_call_requires_a_mapped_matched_entry(self):
        blob = bytes.fromhex("610460044e714e754e75")
        ranges = [(0, 4), (8, 10)]
        for mapped, enrolled in [({6}, set()), (set(), {6}), ({6}, {4})]:
            with self.assertRaisesRegex(ValueError, "gap or instruction"):
                track_d.inspect_body(blob, ranges, [0], 0, mapped, gap_entries=enrolled)
        self.assertEqual([dict(source=2, target=8, kind="branch")],
                         track_d.inspect_body(blob, ranges, [0], 0, {6}, gap_entries={6}))

    def test_bad_image_range_and_combined_hashes_are_rejected(self):
        for field in ("image", "range", "combined"):
            unit = self.unit()
            if field == "image": unit["image_sha256"] = "0" * 64
            if field == "range": unit["ranges"][0]["sha256"] = "0" * 64
            if field == "combined": unit["sha256"] = "0" * 64
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, "SHA-256 mismatch"):
                track_d.check_hashes(unit, self.blob)

    def test_assembled_length_and_gap_writes_are_rejected_before_patching(self):
        unit = self.unit()
        built = bytearray(self.blob[unit["start"]:unit["end_exclusive"]])
        for (_, left), (right, _) in zip(RANGES, RANGES[1:]):
            built[left-unit["start"]:right-unit["start"]] = bytes(right-left)
        with self.assertRaisesRegex(ValueError, "length mismatch"):
            track_d.validate_payload(unit, built[:-2])
        corrupted = bytearray(built)
        corrupted[0] ^= 1
        with self.assertRaisesRegex(ValueError, "assembled range SHA-256 mismatch"):
            track_d.validate_payload(unit, corrupted)
        built[0x5AA6-unit["start"]] = 1
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            root = Path(name)
            source, payload, output = root / "source.bin", root / "unit.bin", root / "output.bin"
            source.write_bytes(self.blob)
            payload.write_bytes(built)
            unit.update(file_lba=0, disc_offset=unit["start"], output_path=str(payload))
            with self.assertRaisesRegex(ValueError, "gap is not a zero reservation"):
                assembly_units.insert_units(source, output, [unit])
            self.assertFalse(output.exists())

    def test_source_rejects_raw_bytes_and_binary_inclusion(self):
        for directive in ("dc.b $12", "dcb.b 6,0", "ds.w 3", 'incbin "image.bin"', 'include "other.s"'):
            with self.subTest(directive=directive), self.assertRaisesRegex(ValueError, "directive"):
                track_d.validate_source("label: nop\n        " + directive)
        track_d.validate_source("        org $ff5966\n        ds.b 6\n        rts\n")

    def test_reintegration_does_not_reuse_a_different_units_payload(self):
        with tempfile.TemporaryDirectory(dir=self.scratch) as name:
            root = Path(name)
            data = bytes(range(32))
            source, rebuilt = root / "source.bin", root / "rebuilt.bin"
            source.write_bytes(data)
            rebuilt.write_bytes(data)
            first, second = root / "first.bin", root / "second.bin"
            first.write_bytes(data[4:8])
            second.write_bytes(data[20:24])
            units = [{"id": "legacy-pilot", "disc_offset": 4, "length": 4, "output_path": str(first)},
                     {"id": "legacy-pilot", "disc_offset": 20, "length": 4, "output_path": str(second)}]
            result = reintegrate.verify_manifest_reintegration({"units": units, "source_iso": source,
                     "rebuilt_iso": rebuilt, "iso_entry": {"length": len(data), "sha256": track_d.digest(data)}})
            self.assertEqual(8, result["authored_rebuilt_iso_bytes"])

    def test_vendor_targets_and_spoofed_vendor_extents_are_rejected(self):
        for vendor in ("MSCDM.BIN", "MSCDS.BIN"):
            unit = self.unit()
            unit["file"] = vendor
            with self.subTest(vendor=vendor), self.assertRaisesRegex(ValueError, "vendor module"):
                assembly_units.load_units({"assembly_units": [unit]})
            with self.assertRaisesRegex(ValueError, "vendor target"):
                track_d.check_hashes(unit, self.blob)
        unit = self.unit()
        unit["file_lba"] = 655
        unit["start"] = 0
        unit["end_exclusive"] = 8
        unit["length"] = 4
        unit["ranges"] = [{"start": 0, "end_exclusive": 2, "sha256": "0"*64},
                          {"start": 6, "end_exclusive": 8, "sha256": "0"*64}]
        unit["entries"] = [0]
        unit["primary_entry"] = 0
        with self.assertRaisesRegex(ValueError, "protected vendor"):
            assembly_units.load_units({"assembly_units": [unit]})


if __name__ == "__main__":
    unittest.main()
