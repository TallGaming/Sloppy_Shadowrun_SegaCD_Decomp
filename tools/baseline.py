"""Verify the immutable supplied reference set."""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
import wave
from pathlib import Path

from .inventory import build_inventory, extract_all, write_json
from .pilot import build_and_verify

REPO_ROOT = Path(__file__).resolve().parents[1]
MANIFEST_PATH = REPO_ROOT / "reference" / "manifest.json"
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
UNIMPLEMENTED = {"inventory", "extract", "reintegrate", "gate"}
INVENTORY_PATH = REPO_ROOT / "reference" / "inventory.json"


def load_json(path: Path) -> dict:
    with path.open("r", encoding="utf-8") as stream:
        return json.load(stream)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def fail(message: str) -> None:
    raise ValueError(message)


def verify_pilot(iso_path: Path, manifest: dict) -> None:
    pilot = manifest["pilot"]
    start = pilot["start"]
    end = pilot["end_exclusive"]
    spans = pilot["spans"]
    if pilot["length"] != end - start:
        fail("pilot length does not match its boundaries")
    cursor = start
    for span in spans:
        if span["start"] != cursor or span["end_exclusive"] <= span["start"]:
            fail(f"pilot spans are not contiguous at offset 0x{cursor:X}")
        cursor = span["end_exclusive"]
    if cursor != end:
        fail(f"pilot spans end at 0x{cursor:X}, expected 0x{end:X}")

    with iso_path.open("rb") as stream:
        stream.seek(pilot["file_lba"] * manifest["disc"]["sector_size"] + start)
        pilot_bytes = stream.read(pilot["length"])
    if len(pilot_bytes) != pilot["length"] or hashlib.sha256(pilot_bytes).hexdigest() != pilot["sha256"]:
        fail("pilot slice length or SHA-256 mismatch")

    decoder = pilot["decoder"]
    try:
        import capstone
    except ImportError as exc:
        fail(f"pinned pilot decoder is unavailable: {exc}")
    if capstone.__version__ != decoder["version"]:
        fail(f"pilot decoder version mismatch: {capstone.__version__}")
    if decoder["architecture"] != "m68k" or decoder["mode"] != ["big_endian", "m68k_000"]:
        fail("unsupported pilot decoder architecture or mode")
    engine = capstone.Cs(
        capstone.CS_ARCH_M68K,
        capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000,
    )
    engine.detail = True
    branch_targets: set[int] = set()
    instruction_boundaries: set[int] = set()
    for span in spans:
        if not span["kind"].startswith("code"):
            continue
        relative_start = span["start"] - start
        code = pilot_bytes[relative_start : span["end_exclusive"] - start]
        instructions = list(engine.disasm(code, span["start"]))
        cursor = span["start"]
        for instruction in instructions:
            if instruction.address != cursor:
                fail(f"decoder gap in {span['kind']} at 0x{cursor:X}")
            if instruction.mnemonic == "dc.w":
                fail(f"decoder fallback in confirmed code at 0x{instruction.address:X}")
            instruction_boundaries.add(instruction.address)
            cursor += instruction.size
            is_control_flow = instruction.group(capstone.CS_GRP_JUMP) or instruction.group(capstone.CS_GRP_CALL)
            if is_control_flow and "$" in instruction.op_str:
                operand = instruction.op_str.rsplit("$", 1)[1].split(".", 1)[0]
                try:
                    branch_targets.add(int(operand, 16))
                except ValueError:
                    pass
        if cursor != span["end_exclusive"]:
            fail(f"code span is not wholly decoded: 0x{span['start']:X}-0x{span['end_exclusive']:X}")
    missing_targets = set(decoder["known_direct_branch_targets"]) - branch_targets
    if missing_targets:
        fail(f"known pilot branch targets absent: {sorted(missing_targets)!r}")
    for target in decoder["known_direct_branch_targets"]:
        if target not in instruction_boundaries:
            fail(f"known pilot branch target is not an instruction boundary: 0x{target:X}")
        if not any(span["kind"].startswith("code") and span["start"] <= target < span["end_exclusive"] for span in spans):
            fail(f"known pilot branch target is outside declared code: 0x{target:X}")
    code_bytes = sum(span["end_exclusive"] - span["start"] for span in spans if span["kind"].startswith("code"))
    print(f"PILOT MAP VERIFIED bytes={pilot['length']} spans={len(spans)} code_bytes={code_bytes} data_bytes={pilot['length'] - code_bytes}")


def verify() -> int:
    manifest = load_json(MANIFEST_PATH)
    config = load_json(LOCAL_PATHS)
    reference_root = Path(config["reference_root"])
    if not reference_root.is_dir():
        fail(f"reference_root is not a directory: {reference_root}")

    actual_names = {path.name for path in reference_root.iterdir() if path.is_file()}
    expected_names = {entry["name"] for entry in manifest["files"]}
    if actual_names != expected_names:
        fail(f"reference file set differs: expected={sorted(expected_names)!r}, actual={sorted(actual_names)!r}")

    iso_path: Path | None = None
    cue_path: Path | None = None
    for entry in manifest["files"]:
        path = reference_root / entry["name"]
        if path.stat().st_size != entry["length"]:
            fail(f"length mismatch: {path.name}")
        if sha256(path) != entry["sha256"]:
            fail(f"SHA-256 mismatch: {path.name}")
        if "wave" in entry:
            expected = entry["wave"]
            with wave.open(str(path), "rb") as audio:
                actual = {"channels": audio.getnchannels(), "sample_width_bytes": audio.getsampwidth(), "sample_rate_hz": audio.getframerate(), "frame_count": audio.getnframes(), "compression": audio.getcomptype()}
            if actual != expected:
                fail(f"WAV parameter mismatch: {path.name}: {actual!r}")
        if entry["role"] == "track_1_data":
            iso_path = path
        elif entry["role"] == "cue_sheet":
            cue_path = path

    if iso_path is None or cue_path is None:
        fail("manifest lacks ISO or CUE role")
    disc = manifest["disc"]
    if iso_path.stat().st_size // disc["sector_size"] != disc["iso_sector_count"]:
        fail("ISO sector count mismatch")
    with iso_path.open("rb") as stream:
        stream.seek(16 * disc["sector_size"] + 80)
        declared = int.from_bytes(stream.read(4), "little")
        if declared != disc["iso9660_declared_sector_count"]:
            fail(f"ISO9660 declared sector count mismatch: {declared}")
        tail_bytes = disc["trailing_zero_sector_count"] * disc["sector_size"]
        stream.seek(-tail_bytes, 2)
        if any(stream.read(tail_bytes)):
            fail("ISO trailing preservation area is not all zero")

    verify_pilot(iso_path, manifest)

    directives = [line.strip() for line in cue_path.read_text(encoding="ascii").splitlines() if line.strip()]
    if directives != manifest["cue"]["normalized_directives"]:
        fail("CUE directives/indexes/pregaps differ from manifest")

    print("BASELINE VERIFIED")
    print(f"files={len(expected_names)} iso_sectors={disc['iso_sector_count']} trailing_zero_sectors={disc['trailing_zero_sector_count']}")
    print("raw_disc_provenance=unresolved supplied_files=canonical")
    return 0


def status() -> int:
    manifest = load_json(MANIFEST_PATH)
    bios = load_json(LOCAL_PATHS).get("japanese_bios") if LOCAL_PATHS.exists() else None
    print("VERIFIED: reference manifest and verifier implemented")
    if INVENTORY_PATH.exists():
        current_inventory = load_json(INVENTORY_PATH)
        print(f"INVENTORY: {len(current_inventory['files'])} files, {current_inventory['classification_summary']['executable_candidates']} executable candidates")
    else:
        print("INVENTORY: missing")
    receipt_path = REPO_ROOT / "extracted" / "full" / "extraction_receipt.json"
    print(f"EXTRACTION: {'verified locally' if receipt_path.exists() else 'not present'}")
    pilot_receipt = REPO_ROOT / "build" / "pilot" / "receipt.json"
    pilot_state = "source/assembly match verified; runtime pending" if pilot_receipt.exists() else "source present; build receipt not present"
    print(f"PILOT: {manifest['pilot']['file']} [0x{manifest['pilot']['start']:X},0x{manifest['pilot']['end_exclusive']:X}) {pilot_state}")
    print(f"BIOS: {'configured' if bios else 'missing'}")
    print("PLANNED: reintegrate, gate")
    return 0


def inventory() -> int:
    manifest = load_json(MANIFEST_PATH)
    config = load_json(LOCAL_PATHS)
    iso_entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    iso_path = Path(config["reference_root"]) / iso_entry["name"]
    result = build_inventory(iso_path, manifest["disc"]["trailing_zero_sector_count"])
    if result["source"]["sha256"] != iso_entry["sha256"]:
        fail("inventory source ISO differs from canonical manifest")
    write_json(INVENTORY_PATH, result)
    print(f"INVENTORY VERIFIED files={len(result['files'])} candidates={result['classification_summary']['executable_candidates']}")
    print("classification=" + json.dumps(result["classification_summary"]["counts"], sort_keys=True))
    return 0


def extract() -> int:
    manifest = load_json(MANIFEST_PATH)
    config = load_json(LOCAL_PATHS)
    iso_entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    iso_path = Path(config["reference_root"]) / iso_entry["name"]
    current = build_inventory(iso_path, manifest["disc"]["trailing_zero_sector_count"])
    if not INVENTORY_PATH.exists() or load_json(INVENTORY_PATH) != current:
        fail("tracked inventory is missing or stale; run inventory first")
    receipt = extract_all(iso_path, current, REPO_ROOT / "extracted" / "full")
    print(f"EXTRACTION VERIFIED files={receipt['file_count']} file_bytes={receipt['file_bytes']}")
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m tools.baseline")
    parser.add_argument("command", choices=["verify", "status", "build-pilot", *sorted(UNIMPLEMENTED)])
    args = parser.parse_args(argv)
    if args.command in UNIMPLEMENTED - {"inventory", "extract"}:
        print(f"NOT IMPLEMENTED: {args.command}", file=sys.stderr)
        return 2
    try:
        commands = {"verify": verify, "status": status, "inventory": inventory, "extract": extract, "build-pilot": build_and_verify}
        return commands[args.command]()
    except (OSError, KeyError, ValueError, json.JSONDecodeError, wave.Error) as exc:
        print(f"BASELINE FAILED: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
