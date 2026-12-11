"""Build a reproducible, explicitly bounded function-census report.

The report distinguishes Ghidra entries from a reconciled function denominator.
It reads canonical ISO bytes only and never changes the ISO or queue state.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
from collections import defaultdict
from pathlib import Path

from .ghidra_discover import PROCESSOR, _inventory_candidates
from .inventory import digest_bytes, read_extent
from .iso9660 import parse_iso

ROOT = Path(__file__).resolve().parents[1]
INVENTORY = ROOT / "reference" / "inventory.json"
LOCAL_PATHS = ROOT / "config" / "local.paths.json"
MANIFEST = ROOT / "reference" / "manifest.json"
GHIDRA_CATALOG = ROOT / "reference" / "ghidra_function_discovery.json"
OUTPUT = ROOT / "reference" / "function_census.json"
EXPECTED_GAME_FILES = 44
VENDOR_FILES = ("MSCDM.BIN", "MSCDS.BIN")


def callback_provenance(code_map: dict, filename: str, file_offset: int) -> list[dict]:
    """Follow a mapped callback entry to its hash-bound producer and scheduler.

    This reads supplied map metadata only. It does not change the historical
    catalog census or imply that an incomplete scheduler writer set is closed.
    """
    if filename.replace("\\", "/").rsplit("/", 1)[-1].upper() in VENDOR_FILES:
        return []
    image = next((item for item in code_map["images"] if item["file"] == filename), None)
    if image is None:
        return []
    entry = next((item for item in image["entries"] if item["file_offset"] == file_offset), None)
    if entry is None or not entry.get("record_callback_edge_ids"):
        return []
    resolution = image["record_callback_resolution"]
    edges = {edge["id"]: edge for edge in resolution["possible_edges"]}
    bindings = {binding["id"]: binding for binding in resolution["bindings"]}
    rows = []
    for edge_id in entry["record_callback_edge_ids"]:
        edge = edges.get(edge_id)
        binding = bindings.get(edge["binding_id"]) if edge else None
        if (not edge or not binding or edge["target_file_offset"] != file_offset or
                edge["image_sha256"] != image["sha256"] or binding["image_sha256"] != image["sha256"] or
                edge["status"] != "POSSIBLE_TARGET_CFG_VERIFIED" or
                binding["status"] != "REGISTRATION_PATHS_VERIFIED" or
                edge["helper_file_offset"] not in (binding["primary_helper_file_offset"],
                                                    binding["secondary_helper_file_offset"]) or
                edge["scheduler_call_file_offset"] != binding["scheduler_call_file_offset"]):
            raise ValueError("callback provenance is incomplete or inconsistent")
        rows.append({"edge": edge, "binding": binding})
    return rows


def _sha256_json(value: object) -> str:
    encoded = json.dumps(value, sort_keys=True, separators=(",", ":")).encode("utf-8")
    return hashlib.sha256(encoded).hexdigest()


def _canonical_game_bytes(root: Path) -> tuple[dict[str, bytes], dict[str, dict], dict]:
    inventory = json.loads((root / "reference" / "inventory.json").read_text(encoding="utf-8"))
    candidates = _inventory_candidates(root)
    inventory_by_name = {item["filename"]: item for item in candidates}
    local_paths = json.loads((root / "config" / "local.paths.json").read_text(encoding="utf-8"))
    manifest = json.loads((root / "reference" / "manifest.json").read_text(encoding="utf-8"))
    data_track = next(item["name"] for item in manifest["files"] if item["role"] == "track_1_data")
    iso_path = Path(local_paths["reference_root"]) / data_track
    records = {item.filename: item for item in parse_iso(iso_path).files}
    data: dict[str, bytes] = {}
    with iso_path.open("rb") as stream:
        for name, item in sorted(inventory_by_name.items()):
            record = records.get(name)
            if record is None:
                raise ValueError(f"candidate executable is absent from canonical ISO: {name}")
            blob = read_extent(stream, record)
            if len(blob) != item["length"] or digest_bytes(blob) != item["sha256"]:
                raise ValueError(f"canonical candidate differs from inventory: {name}")
            data[name] = blob
    if len(data) != EXPECTED_GAME_FILES:
        raise ValueError(f"expected {EXPECTED_GAME_FILES} canonical game files, found {len(data)}")
    return data, inventory_by_name, manifest


def _strict_decoder():
    import capstone

    engine = capstone.Cs(
        capstone.CS_ARCH_M68K,
        capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000,
    )
    engine.detail = True
    return engine


def _entry_decode_ok(data: bytes, offset: int, engine) -> bool:
    instruction = next(engine.disasm(data[offset:min(offset + 12, len(data))], offset, count=1), None)
    return bool(
        instruction is not None
        and instruction.address == offset
        and instruction.size > 0
        and instruction.mnemonic.lower() != "dc.w"
    )


def _read_ranges(function: dict, filename: str, entry: int, data_length: int) -> list[tuple[int, int]] | None:
    raw_ranges = function.get("body_ranges")
    if raw_ranges is None:
        return None
    if not isinstance(raw_ranges, list) or not raw_ranges:
        raise ValueError(f"invalid exact body range list for {filename}+0x{entry:X}")
    ranges: list[tuple[int, int]] = []
    prior_end = -1
    entry_contained = False
    for raw in raw_ranges:
        if not isinstance(raw, dict):
            raise ValueError(f"invalid exact body range for {filename}+0x{entry:X}")
        start, end = int(raw["file_start"]), int(raw["file_end"])
        if (start < 0 or start & 1 or end & 1 or start < prior_end
                or start >= end or end > data_length):
            raise ValueError(f"invalid exact body range {filename}:[0x{start:X},0x{end:X})")
        entry_contained |= start <= entry < end
        ranges.append((start, end))
        prior_end = end
    if not entry_contained:
        raise ValueError(f"entry is outside exact body ranges for {filename}+0x{entry:X}")
    expected_count = function.get("body_address_count")
    if expected_count is not None and int(expected_count) != sum(end - start for start, end in ranges):
        raise ValueError(f"body byte count disagrees with exact ranges for {filename}+0x{entry:X}")
    return ranges


def _decode_ranges(data: bytes, ranges: list[tuple[int, int]], engine) -> tuple[bool, int, str | None]:
    count = 0
    for start, end in ranges:
        cursor = start
        while cursor < end:
            instruction = next(engine.disasm(data[cursor:end], cursor, count=1), None)
            if instruction is None or instruction.address != cursor or instruction.size <= 0:
                return False, count, f"undecodable byte at 0x{cursor:X}"
            if instruction.mnemonic.lower() == "dc.w":
                return False, count, f"data/invalid word at 0x{cursor:X}"
            if cursor + instruction.size > end:
                return False, count, f"instruction crosses range end at 0x{cursor:X}"
            cursor += instruction.size
            count += 1
        if cursor != end:
            return False, count, f"range ended off instruction boundary at 0x{cursor:X}"
    return True, count, None


def _legacy_envelope_overlap(files: list[dict]) -> dict:
    adjacent_pairs = 0
    intersections_with_prior_union = 0
    summed = 0
    union = 0
    for item in files:
        spans = sorted(
            (int(function["file_start"]), int(function["file_end"]))
            for function in item.get("functions", [])
        )
        summed += sum(end - start for start, end in spans)
        merged: list[list[int]] = []
        previous_end = -1
        union_end = -1
        for start, end in spans:
            if start < previous_end:
                adjacent_pairs += 1
            if start < union_end:
                intersections_with_prior_union += 1
            if not merged or start >= merged[-1][1]:
                merged.append([start, end])
            else:
                merged[-1][1] = max(merged[-1][1], end)
            previous_end = end
            union_end = max(union_end, end)
        union += sum(end - start for start, end in merged)
    return {
        "legacy_envelope_adjacent_overlap_pairs": adjacent_pairs,
        "legacy_envelopes_intersecting_prior_union": intersections_with_prior_union,
        "legacy_envelope_summed_bytes_not_code_coverage": summed,
        "legacy_envelope_union_bytes_not_code_coverage": union,
    }


def build_report(root: Path = ROOT) -> dict:
    catalog_path = root / "reference" / "ghidra_function_discovery.json"
    catalog = json.loads(catalog_path.read_text(encoding="utf-8"))
    data, inventory, manifest = _canonical_game_bytes(root)
    if catalog.get("processor") != PROCESSOR:
        raise ValueError(f"unexpected Ghidra catalog processor: {catalog.get('processor')!r}")

    by_name = {item["file"]: item for item in catalog.get("files", [])}
    expected_names = set(inventory)
    if set(by_name) != expected_names:
        missing = sorted(expected_names - set(by_name))
        extra = sorted(set(by_name) - expected_names)
        raise ValueError(f"Ghidra catalog file set differs from candidate inventory: missing={missing}, extra={extra}")

    engine = _strict_decoder()
    all_functions = 0
    xref_total = 0
    table_reached = 0
    thunk_total = 0
    strict_entry_valid = 0
    strict_entry_invalid = 0
    exact_body_ranges = 0
    exact_body_missing = 0
    strict_body_valid = 0
    strict_body_invalid = 0
    strict_body_instruction_total = 0
    body_bytes_total = 0
    exact_body_groups: dict[str, list[str]] = defaultdict(list)
    per_file: list[dict] = []

    for name in sorted(by_name):
        record = by_name[name]
        blob = data[name]
        inventory_record = inventory[name]
        if record.get("input_sha256") != inventory_record["sha256"]:
            raise ValueError(f"Ghidra catalog hash differs from canonical inventory: {name}")
        if int(record.get("file_length", -1)) != len(blob):
            raise ValueError(f"Ghidra catalog length differs from canonical input: {name}")
        if record.get("processor") != PROCESSOR:
            raise ValueError(f"Ghidra per-file processor differs from catalog: {name}")
        functions = record.get("functions", [])
        if int(record.get("function_count", len(functions))) != len(functions):
            raise ValueError(f"Ghidra function count mismatch in metadata: {name}")
        seen: set[int] = set()
        file_entry_valid = 0
        file_entry_invalid = 0
        file_body_complete = 0
        file_body_valid = 0
        file_body_invalid = 0
        file_xrefs = 0
        file_table_targets = 0
        file_thunks = 0
        file_body_instruction_count = 0
        file_body_bytes = 0
        entry_issues: list[dict] = []
        body_issues: list[dict] = []
        for function in functions:
            entry = int(function["file_start"])
            all_functions += 1
            if entry in seen:
                raise ValueError(f"duplicate function entry in catalog: {name}+0x{entry:X}")
            seen.add(entry)
            xrefs = int(function.get("incoming_xref_count", 0))
            file_xrefs += xrefs
            file_table_targets += int(bool(function.get("reached_via_switch_or_jump_table", False)))
            file_thunks += int(bool(function.get("is_thunk", False)))
            if _entry_decode_ok(blob, entry, engine):
                strict_entry_valid += 1
                file_entry_valid += 1
            else:
                strict_entry_invalid += 1
                file_entry_invalid += 1
                entry_issues.append({"entry": f"0x{entry:X}", "issue": "strict M68000 decode failed at entry"})

            ranges = _read_ranges(function, name, entry, len(blob))
            if ranges is None:
                exact_body_missing += 1
                continue
            exact_body_ranges += 1
            file_body_complete += 1
            byte_count = sum(end - start for start, end in ranges)
            file_body_bytes += byte_count
            decoded, instruction_count, issue = _decode_ranges(blob, ranges, engine)
            expected_instructions = function.get("body_instruction_count")
            if expected_instructions is not None and instruction_count != int(expected_instructions):
                decoded = False
                issue = (issue + "; " if issue else "") + (
                    f"Capstone instruction count {instruction_count} != Ghidra count {expected_instructions}"
                )
            if decoded:
                strict_body_valid += 1
                file_body_valid += 1
                strict_body_instruction_total += instruction_count
                file_body_instruction_count += instruction_count
                body_digest = hashlib.sha256()
                body_digest.update(b"shadowrun-function-body-exact-v1\0")
                for start, end in ranges:
                    body_digest.update((end - start).to_bytes(8, "big"))
                    body_digest.update(blob[start:end])
                exact_body_groups[body_digest.hexdigest()].append(f"{name}+0x{entry:X}")
            else:
                strict_body_invalid += 1
                file_body_invalid += 1
                body_issues.append({"entry": f"0x{entry:X}", "issue": issue or "strict decode failed"})

        xref_total += file_xrefs
        table_reached += file_table_targets
        thunk_total += file_thunks
        body_bytes_total += file_body_bytes
        per_file.append({
            "file": name,
            "input_sha256": inventory_record["sha256"],
            "file_length": len(blob),
            "ghidra_function_entries": len(functions),
            "strict_m68000_entry_valid": file_entry_valid,
            "strict_m68000_entry_invalid": file_entry_invalid,
            "exact_body_ranges_exported": file_body_complete,
            "strict_m68000_full_body_valid": file_body_valid,
            "strict_m68000_full_body_invalid": file_body_invalid,
            "body_range_bytes": file_body_bytes if file_body_complete == len(functions) else None,
            "body_instruction_count": file_body_instruction_count if file_body_complete == len(functions) else None,
            "incoming_xrefs": file_xrefs,
            "table_or_computed_targets": file_table_targets,
            "thunks": file_thunks,
            "entry_issues": entry_issues,
            "body_issues": body_issues,
        })

    actual_body_group_count = (
        len(exact_body_groups)
        if exact_body_missing == 0 and strict_entry_invalid == 0 and strict_body_invalid == 0
        else None
    )
    duplicate_group_count = (
        sum(1 for group in exact_body_groups.values() if len(group) > 1)
        if actual_body_group_count is not None else None
    )
    duplicate_instance_count = (
        sum(len(group) - 1 for group in exact_body_groups.values() if len(group) > 1)
        if actual_body_group_count is not None else None
    )
    # Validate enrolled envelopes and count only declared code bytes.  The
    # historical catalog measurements above are independent of this schema.
    from .assembly_units import load_units
    from .track_d import check_hashes
    assembly_units = load_units(manifest)
    for unit in assembly_units:
        if "ranges" in unit:
            if unit["file"] not in data:
                raise ValueError(f"Track D census target is not a game image: {unit['file']}")
            check_hashes(unit, data[unit["file"]])
    pilot = manifest.get("pilot", {})
    authored_matches = len(assembly_units) + int(bool(pilot))
    authored_bytes = sum(int(unit["length"]) for unit in assembly_units) + int(pilot.get("length", 0))
    missing_body_ranges = exact_body_missing > 0
    strict_disagreement = strict_entry_invalid > 0 or strict_body_invalid > 0
    denominator_status = "OPEN"
    census_status = "PROVISIONAL" if missing_body_ranges or strict_disagreement else "RECONCILIATION_REQUIRED"
    reasons = []
    if missing_body_ranges:
        reasons.append("legacy Ghidra reports lack exact discontiguous body_ranges")
    if strict_disagreement:
        reasons.append("one or more function entries or full bodies failed strict M68000 decoding")
    if not missing_body_ranges and not strict_disagreement:
        reasons.append("complete body bytes still require entry-root, code/data, and ownership reconciliation")
    reasons.append("Ghidra language id 68000:BE:32:default maps to its 68040 Sleigh definition; strict M68000 validation is applied separately")

    envelope_stats = _legacy_envelope_overlap(list(by_name.values()))
    result = {
        "schema_version": 1,
        "status": census_status,
        "denominator_status": denominator_status,
        "processor": "Motorola M68000 big-endian; Capstone 5.0.7 strict M68000 validation",
        "scope": {
            "game_candidate_files": EXPECTED_GAME_FILES,
            "suspected_vendor_files_separate": list(VENDOR_FILES),
            "entry_identity": "canonical file identity plus file-relative entry offset; overlays remain distinct instances",
            "unique_body_identity": "exact bytes over the same ordered body-range length layout; signature-only similarity does not merge bodies",
        },
        "inputs": {
            "inventory_sha256": digest_bytes((root / "reference" / "inventory.json").read_bytes()),
            "ghidra_catalog_sha256": digest_bytes(catalog_path.read_bytes()),
            "manifest_sha256": digest_bytes((root / "reference" / "manifest.json").read_bytes()),
            "ghidra_catalog_schema_version": catalog.get("schema_version"),
            "ghidra_versions": sorted({str(item.get("ghidra_version", "unknown")) for item in by_name.values()}),
        },
        "counts": {
            "ghidra_function_entries": all_functions,
            "unique_file_entry_identities": all_functions,
            "incoming_xrefs": xref_total,
            "table_or_computed_target_flags": table_reached,
            "thunks": thunk_total,
            "strict_m68000_entry_valid": strict_entry_valid,
            "strict_m68000_entry_invalid": strict_entry_invalid,
            "functions_with_exact_body_ranges": exact_body_ranges,
            "functions_missing_exact_body_ranges": exact_body_missing,
            "strict_m68000_full_body_valid": strict_body_valid,
            "strict_m68000_full_body_invalid": strict_body_invalid,
            "strict_m68000_full_body_instruction_count": (
                strict_body_instruction_total
                if not missing_body_ranges and not strict_disagreement else None
            ),
            "exact_body_bytes_in_exported_ranges": body_bytes_total if not missing_body_ranges else None,
            "exact_unique_body_groups": actual_body_group_count,
            "duplicate_exact_body_groups": duplicate_group_count,
            "duplicate_function_instances_beyond_first": duplicate_instance_count,
            "verified_authored_matches": authored_matches,
            "verified_authored_bytes": authored_bytes,
            "game_authored_function_denominator": None,
            "unique_game_authored_body_denominator": None,
        },
        "legacy_span_diagnostics": envelope_stats,
        "denominator_blockers": reasons + [
            "remaining executable bytes have not all been classified as code or data",
            "Ghidra, queue, and table/gap discoveries do not establish ownership for every entry",
            "runtime traces add positive reachability evidence but do not prove absence of unexecuted routines",
        ],
        "per_file": per_file,
    }
    # Track E is additional evidence. It does not change the historical
    # executable census or introduce an inferred denominator.
    if (root / 'reference/track_e_evidence.json').is_file():
        from .track_e import census_attachment
        result['track_e'] = census_attachment(root, manifest)
    return result


def _write_report(path: Path, report: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT, help="tracked report path")
    parser.add_argument("--check", action="store_true", help="rebuild in memory and compare with the saved report")
    args = parser.parse_args(argv)
    destination = args.output if args.output.is_absolute() else ROOT / args.output
    report = build_report(ROOT)
    if args.check:
        if not destination.is_file():
            print(f"CENSUS CHECK FAIL: missing report {destination}", file=sys.stderr)
            return 1
        saved = json.loads(destination.read_text(encoding="utf-8"))
        if saved != report:
            print(f"CENSUS CHECK FAIL: report differs from reproducible inputs: {destination}", file=sys.stderr)
            return 1
        print(f"CENSUS CHECK PASS: {destination}")
    else:
        _write_report(destination, report)
        print(f"FUNCTION CENSUS: {destination}")
    counts = report["counts"]
    print(
        "STATUS=" + report["status"]
        + f" GHIDRA_ENTRIES={counts['ghidra_function_entries']}"
        + f" STRICT_M68000_ENTRY_VALID={counts['strict_m68000_entry_valid']}"
        + f" EXACT_BODIES={counts['functions_with_exact_body_ranges']}"
        + f" AUTHORED_MATCHES={counts['verified_authored_matches']}"
        + " GAME_AUTHORED_DENOMINATOR=UNKNOWN"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
