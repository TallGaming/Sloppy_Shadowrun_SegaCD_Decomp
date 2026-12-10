"""Exact pilot reinsertion and static whole-disc verification.

Only the authored 734-byte pilot range is written into a copy of the canonical
ISO. Audio tracks and the CUE are copied byte-for-byte into the ignored output
directory under their canonical names, so the copied CUE resolves the rebuilt
data track without touching the reference tree.
"""

from __future__ import annotations

import json
import re
import shutil
from pathlib import Path

from .inventory import build_inventory
from .pilot import OUTPUT as PILOT_OUTPUT
from .pilot import PILOT_LENGTH, assemble_pilot, sha256_file, verify_canonical_slice
from .assembly_units import (build_and_verify_all, fresh_canonical_inventory, insert_units,
                             load_units, output_path_for, validate_canonical_identity)


REPO_ROOT = Path(__file__).resolve().parents[1]
MANIFEST_PATH = REPO_ROOT / "reference" / "manifest.json"
INVENTORY_PATH = REPO_ROOT / "reference" / "inventory.json"
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
OUTPUT_ROOT = REPO_ROOT / "build" / "disc" / "static"
GATE_RECEIPT = OUTPUT_ROOT / "gate_receipt.json"


def first_file_difference(left: Path, right: Path, *, chunk_size: int = 1024 * 1024) -> int | None:
    offset = 0
    with left.open("rb") as left_stream, right.open("rb") as right_stream:
        while True:
            left_block = left_stream.read(chunk_size)
            right_block = right_stream.read(chunk_size)
            shared = min(len(left_block), len(right_block))
            for index in range(shared):
                if left_block[index] != right_block[index]:
                    return offset + index
            if len(left_block) != len(right_block):
                return offset + shared
            if not left_block:
                return None
            offset += len(left_block)


def compare_region(left: Path, right: Path, start: int, end: int) -> None:
    if end < start:
        raise ValueError("invalid comparison region")
    remaining = end - start
    offset = start
    with left.open("rb") as left_stream, right.open("rb") as right_stream:
        left_stream.seek(start)
        right_stream.seek(start)
        while remaining:
            count = min(1024 * 1024, remaining)
            left_block = left_stream.read(count)
            right_block = right_stream.read(count)
            if len(left_block) != count or len(right_block) != count:
                raise ValueError(f"truncated file while comparing disc region at 0x{offset:X}")
            if left_block != right_block:
                index = next(i for i, pair in enumerate(zip(left_block, right_block)) if pair[0] != pair[1])
                raise ValueError(f"non-target byte differs at disc 0x{offset + index:X}")
            offset += count
            remaining -= count


def verify_reference_identity(path: Path, *, expected_length: int, expected_sha256: str) -> None:
    if not path.is_file():
        raise FileNotFoundError(path)
    if path.stat().st_size != expected_length:
        raise ValueError(f"canonical input length changed: expected {expected_length}, got {path.stat().st_size}")
    actual_hash = sha256_file(path)
    if actual_hash != expected_sha256:
        raise ValueError(f"canonical input hash changed: expected {expected_sha256}, got {actual_hash}")


def insert_payload(source: Path, output: Path, payload: bytes, offset: int) -> None:
    if offset < 0 or offset + len(payload) > source.stat().st_size:
        raise ValueError(f"insertion range is outside source: 0x{offset:X}+{len(payload)}")
    output.parent.mkdir(parents=True, exist_ok=True)
    temporary = output.with_suffix(output.suffix + ".tmp")
    temporary.unlink(missing_ok=True)
    shutil.copyfile(source, temporary)
    with temporary.open("r+b") as stream:
        stream.seek(offset)
        stream.write(payload)
        stream.flush()
    temporary.replace(output)


def verify_exact_reintegration(
    reference: Path,
    rebuilt: Path,
    payload: bytes,
    offset: int,
    *,
    expected_length: int,
    expected_whole_sha256: str,
) -> dict:
    if rebuilt.stat().st_size != expected_length:
        raise ValueError(f"rebuilt ISO length mismatch: expected {expected_length}, got {rebuilt.stat().st_size}")
    with rebuilt.open("rb") as stream:
        stream.seek(offset)
        inserted = stream.read(len(payload))
    if inserted != payload:
        difference = next((i for i, pair in enumerate(zip(inserted, payload)) if pair[0] != pair[1]), min(len(inserted), len(payload)))
        raise ValueError(f"rebuilt target differs from built payload at disc 0x{offset + difference:X}")
    compare_region(reference, rebuilt, 0, offset)
    compare_region(reference, rebuilt, offset + len(payload), expected_length)
    actual_hash = sha256_file(rebuilt)
    if actual_hash != expected_whole_sha256:
        difference = first_file_difference(reference, rebuilt)
        location = f"0x{difference:X}" if difference is not None else "unknown"
        raise ValueError(
            f"rebuilt ISO whole-image mismatch at disc {location}: expected {expected_whole_sha256}, got {actual_hash}"
        )
    return {
        "length": expected_length,
        "sha256": actual_hash,
        "target_offset": offset,
        "target_length": len(payload),
        "non_target_bytes_verified": expected_length - len(payload),
    }


def validate_output_root(output_root: Path, reference_root: Path) -> Path:
    resolved = output_root.resolve()
    reference = reference_root.resolve()
    allowed = (REPO_ROOT / "build").resolve()
    if resolved == reference or resolved.is_relative_to(reference):
        raise ValueError(f"refusing to write inside canonical reference tree: {resolved}")
    if not resolved.is_relative_to(allowed):
        raise ValueError(f"disc output must remain inside ignored build tree: {resolved}")
    return resolved


def load_context() -> tuple[dict, Path]:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    local = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    reference_root = Path(local["reference_root"])
    return manifest, reference_root


def prepare_static_disc() -> dict:
    """Fresh-build the pilot and create the ignored reconstructed disc set."""
    manifest, reference_root = load_context()
    load_units(manifest)
    # New authored ranges are manifest-driven.  Keep the established pilot
    # path intact until a manifest explicitly opts into this generalized form.
    if "assembly_units" in manifest:
        return prepare_manifest_static_disc(manifest, reference_root)
    output_root = validate_output_root(OUTPUT_ROOT, reference_root)
    output_root.mkdir(parents=True, exist_ok=True)
    GATE_RECEIPT.unlink(missing_ok=True)

    # Fresh assembly invalidates stale pilot evidence before reintegration.
    assemble_pilot()
    pilot_receipt = verify_canonical_slice()
    payload = PILOT_OUTPUT.read_bytes()
    if len(payload) != PILOT_LENGTH:
        raise ValueError("fresh pilot output has unexpected length")

    iso_entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    source_iso = reference_root / iso_entry["name"]
    verify_reference_identity(source_iso, expected_length=iso_entry["length"], expected_sha256=iso_entry["sha256"])
    disc_offset = manifest["pilot"]["file_lba"] * manifest["disc"]["sector_size"] + manifest["pilot"]["start"]
    rebuilt_iso = output_root / iso_entry["name"]
    insert_payload(source_iso, rebuilt_iso, payload, disc_offset)

    companions: list[dict] = []
    for entry in manifest["files"]:
        if entry["role"] == "track_1_data":
            continue
        source = reference_root / entry["name"]
        verify_reference_identity(source, expected_length=entry["length"], expected_sha256=entry["sha256"])
        destination = output_root / entry["name"]
        temporary = destination.with_suffix(destination.suffix + ".tmp")
        temporary.unlink(missing_ok=True)
        shutil.copyfile(source, temporary)
        temporary.replace(destination)
        verify_reference_identity(destination, expected_length=entry["length"], expected_sha256=entry["sha256"])
        companions.append({"name": entry["name"], "length": entry["length"], "sha256": entry["sha256"]})

    return {
        "manifest": manifest,
        "reference_root": reference_root,
        "output_root": output_root,
        "source_iso": source_iso,
        "rebuilt_iso": rebuilt_iso,
        "payload": payload,
        "disc_offset": disc_offset,
        "iso_entry": iso_entry,
        "pilot_receipt": pilot_receipt,
        "companions": companions,
    }


def prepare_manifest_static_disc(manifest: dict, reference_root: Path) -> dict:
    """Fresh-build every declared unit and reinsert all verified byte ranges."""
    output_root = validate_output_root(OUTPUT_ROOT, reference_root)
    output_root.mkdir(parents=True, exist_ok=True)
    GATE_RECEIPT.unlink(missing_ok=True)
    new_units = load_units(manifest)
    if not new_units:
        raise ValueError("assembly_units is present but declares no authored units")
    iso_entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    source_iso = reference_root / iso_entry["name"]
    verify_reference_identity(source_iso, expected_length=iso_entry["length"], expected_sha256=iso_entry["sha256"])
    # The pilot remains an authored range: source-build, canonical-compare and
    # insert it in the same image as every enrolled unit.
    assemble_pilot()
    pilot_receipt = verify_canonical_slice()
    inventory = fresh_canonical_inventory(manifest, source_iso)
    build_and_verify_all(manifest, source_iso, inventory)
    pilot_spec = manifest["pilot"]
    pilot_unit = {"id": "legacy-pilot", "file": pilot_spec["file"], "file_lba": pilot_spec["file_lba"],
                  "start": pilot_spec["start"], "end_exclusive": pilot_spec["end_exclusive"],
                  "length": pilot_spec["length"], "output_path": str(PILOT_OUTPUT), "legacy_pilot": True}
    units = [pilot_unit, *new_units]
    for unit in units:
        unit["disc_offset"] = validate_canonical_identity(unit, manifest, source_iso, inventory)
    rebuilt_iso = output_root / iso_entry["name"]
    insert_units(source_iso, rebuilt_iso, units)
    companions: list[dict] = []
    for entry in manifest["files"]:
        if entry["role"] == "track_1_data":
            continue
        source, destination = reference_root / entry["name"], output_root / entry["name"]
        verify_reference_identity(source, expected_length=entry["length"], expected_sha256=entry["sha256"])
        temporary = destination.with_suffix(destination.suffix + ".tmp")
        temporary.unlink(missing_ok=True)
        shutil.copyfile(source, temporary)
        temporary.replace(destination)
        companions.append({"name": entry["name"], "length": entry["length"], "sha256": entry["sha256"]})
    return {"generic_units": True, "manifest": manifest, "reference_root": reference_root,
            "output_root": output_root, "source_iso": source_iso, "rebuilt_iso": rebuilt_iso,
            "iso_entry": iso_entry, "units": units, "companions": companions, "pilot_receipt": pilot_receipt}


def verify_manifest_reintegration(context: dict) -> dict:
    """Verify exact target replacements and every complementary ISO byte."""
    units = context["units"]
    targets, envelopes = [], []
    for unit in units:
        if "ranges" in unit:
            from .track_d import ranges_from_manifest
            ranges = ranges_from_manifest(unit)
            envelope_end = unit["disc_offset"] + unit["end_exclusive"] - unit["start"]
            for start, end in ranges:
                targets.append((unit["disc_offset"] + start - unit["start"],
                                end - start, unit, start - unit["start"]))
        else:
            envelope_end = unit["disc_offset"] + unit["length"]
            targets.append((unit["disc_offset"], unit["length"], unit, 0))
        envelopes.append((unit["disc_offset"], envelope_end, unit["id"]))
    envelopes.sort()
    for previous, current in zip(envelopes, envelopes[1:]):
        if current[0] < previous[1]:
            raise ValueError(f"{current[2]}: overlaps a unit or preserved gap")
    targets.sort(key=lambda target: target[0])
    source, rebuilt = context["source_iso"], context["rebuilt_iso"]
    expected_length = context["iso_entry"]["length"]
    if rebuilt.stat().st_size != expected_length:
        raise ValueError(f"rebuilt ISO length mismatch: expected {expected_length}, got {rebuilt.stat().st_size}")
    cursor = 0
    payloads = {}
    for start, length, unit, payload_offset in targets:
        unit_id = unit["id"]
        payload_key = id(unit)
        end = start + length
        if start < cursor or end > expected_length:
            raise ValueError(f"{unit_id}: overlapping or out-of-bounds rebuilt target")
        compare_region(source, rebuilt, cursor, start)
        if payload_key not in payloads:
            payloads[payload_key] = output_path_for(unit).read_bytes()
            if "ranges" in unit:
                from .track_d import validate_payload
                validate_payload(unit, payloads[payload_key])
            elif len(payloads[payload_key]) != unit["length"]:
                raise ValueError(f"{unit_id}: rebuilt payload length mismatch")
        payload = payloads[payload_key][payload_offset:payload_offset + length]
        with rebuilt.open("rb") as stream:
            stream.seek(start)
            inserted = stream.read(len(payload))
        if inserted != payload:
            difference = next((i for i, pair in enumerate(zip(inserted, payload)) if pair[0] != pair[1]), min(len(inserted), len(payload)))
            raise ValueError(f"{unit_id}: rebuilt target differs at disc 0x{start + difference:X}")
        cursor = end
    compare_region(source, rebuilt, cursor, expected_length)
    actual_hash = sha256_file(rebuilt)
    if actual_hash != context["iso_entry"]["sha256"]:
        difference = first_file_difference(source, rebuilt)
        raise ValueError(f"rebuilt ISO whole-image mismatch at disc 0x{difference:X}: expected {context['iso_entry']['sha256']}, got {actual_hash}")
    return {"length": expected_length, "sha256": actual_hash, "unit_count": len(units),
            "authored_rebuilt_iso_bytes": sum(unit["length"] for unit in units),
            "non_target_bytes_verified": expected_length - sum(unit["length"] for unit in units)}


def verify_static_disc(context: dict) -> dict:
    if context.get("generic_units"):
        result = verify_manifest_reintegration(context)
        manifest = context["manifest"]
        rebuilt_inventory = build_inventory(context["rebuilt_iso"], manifest["disc"]["trailing_zero_sector_count"])
        tracked_inventory = json.loads(INVENTORY_PATH.read_text(encoding="utf-8"))
        if rebuilt_inventory != tracked_inventory:
            raise ValueError("rebuilt ISO filesystem/layout inventory differs from canonical inventory")
        cue_entry = next(entry for entry in manifest["files"] if entry["role"] == "cue_sheet")
        cue_text = (context["output_root"] / cue_entry["name"]).read_text(encoding="ascii")
        cue_files = re.findall(r'^\s*FILE\s+"([^"]+)"', cue_text, flags=re.MULTILINE)
        if not cue_files or any(not (context["output_root"] / name).is_file() for name in cue_files):
            raise ValueError("rebuilt CUE does not resolve every copied track in its output directory")
        receipt = {"status": "STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent", "iso": result,
                   "companions": context["companions"], "cue_track_files": cue_files,
                   "filesystem_inventory_exact": True, "boot_system_area_exact": True,
                   "file_padding_exact": True, "trailing_zero_sectors_exact": manifest["disc"]["trailing_zero_sector_count"],
                   "authored_rebuilt_iso_bytes": result["authored_rebuilt_iso_bytes"],
                   "preserved_unreconstructed_iso_bytes": result["non_target_bytes_verified"],
                   "assembly_units": [unit["id"] for unit in context["units"]],
                   "pilot_source_sha256": context["pilot_receipt"]["source_sha256"],
                   "pilot_output_sha256": context["pilot_receipt"]["output_sha256"]}
        GATE_RECEIPT.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
        return receipt
    manifest = context["manifest"]
    iso_entry = context["iso_entry"]
    result = verify_exact_reintegration(
        context["source_iso"],
        context["rebuilt_iso"],
        context["payload"],
        context["disc_offset"],
        expected_length=iso_entry["length"],
        expected_whole_sha256=iso_entry["sha256"],
    )

    rebuilt_inventory = build_inventory(
        context["rebuilt_iso"], manifest["disc"]["trailing_zero_sector_count"]
    )
    tracked_inventory = json.loads(INVENTORY_PATH.read_text(encoding="utf-8"))
    if rebuilt_inventory != tracked_inventory:
        raise ValueError("rebuilt ISO filesystem/layout inventory differs from canonical inventory")

    cue_entry = next(entry for entry in manifest["files"] if entry["role"] == "cue_sheet")
    cue_path = context["output_root"] / cue_entry["name"]
    cue_text = cue_path.read_text(encoding="ascii")
    cue_files = re.findall(r'^\s*FILE\s+"([^"]+)"', cue_text, flags=re.MULTILINE)
    if not cue_files or any(not (context["output_root"] / name).is_file() for name in cue_files):
        raise ValueError("rebuilt CUE does not resolve every copied track in its output directory")
    if cue_files[0] != iso_entry["name"]:
        raise ValueError("rebuilt CUE does not select the rebuilt ISO as track 1")

    receipt = {
        "status": "STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent",
        "iso": result,
        "companions": context["companions"],
        "cue_track_files": cue_files,
        "filesystem_inventory_exact": True,
        "boot_system_area_exact": True,
        "file_padding_exact": True,
        "trailing_zero_sectors_exact": manifest["disc"]["trailing_zero_sector_count"],
        "authored_rebuilt_iso_bytes": PILOT_LENGTH,
        "preserved_unreconstructed_iso_bytes": iso_entry["length"] - PILOT_LENGTH,
        "vendor_preservation": {
            "policy": "all suspected/confirmed vendor bytes remain canonical and unreconstructed",
            "suspected_files": ["MSCDM.BIN", "MSCDS.BIN"],
        },
        "pilot_source_sha256": context["pilot_receipt"]["source_sha256"],
        "pilot_output_sha256": context["pilot_receipt"]["output_sha256"],
    }
    GATE_RECEIPT.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    return receipt


def run_reintegration() -> int:
    context = prepare_static_disc()
    if context.get("generic_units"):
        ranges = ",".join(
            f"{unit['id']}=[0x{unit['disc_offset']:X},0x{unit['disc_offset'] + unit['end_exclusive'] - unit['start']:X})"
            for unit in context["units"]
        )
        print(f"REINTEGRATION BUILT iso={context['rebuilt_iso']} units={ranges} companions={len(context['companions'])}")
        print("STATIC GATE: not run by reintegrate command")
        return 0
    print(
        "REINTEGRATION BUILT "
        f"iso={context['rebuilt_iso']} target=[0x{context['disc_offset']:X},"
        f"0x{context['disc_offset'] + PILOT_LENGTH:X}) companions={len(context['companions'])}"
    )
    print("STATIC GATE: not run by reintegrate command")
    return 0


def run_static_gate() -> int:
    context = prepare_static_disc()
    receipt = verify_static_disc(context)
    print(
        "STATIC WHOLE-DISC GATE VERIFIED "
        f"iso_bytes={receipt['iso']['length']} non_target={receipt['iso']['non_target_bytes_verified']} "
        f"sha256={receipt['iso']['sha256']}"
    )
    print("RUNTIME GATE: not checked by static gate")
    return 0
