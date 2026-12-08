"""Manifest-driven source assembly and exact ISO reinsertion for authored units.

The legacy pilot has its own unusually detailed structural checks.  This module
is deliberately generic: a later unit supplies its identity, source and byte
range in ``reference/manifest.json`` under ``assembly_units``.  It never reads
the reference while assembling; canonical input is opened only by the separate
comparison/reintegration stages.
"""

from __future__ import annotations

import hashlib
import json
import re
import shutil
import subprocess
from pathlib import Path

from .inventory import build_inventory


REPO_ROOT = Path(__file__).resolve().parents[1]
MANIFEST_PATH = REPO_ROOT / "reference" / "manifest.json"
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
LOCK_PATH = REPO_ROOT / "config" / "tools.lock.json"
OUTPUT_ROOT = REPO_ROOT / "build" / "units"
FLAGS = ["-Fbin", "-m68000", "-no-opt"]

# Immutable byte extents from the canonical 2048-byte-sector disc inventory.
SECTOR_SIZE = 2048
VENDOR_EXTENTS = (
    ("MSCDM.BIN", 655 * SECTOR_SIZE, 655 * SECTOR_SIZE + 7562),
    ("MSCDS.BIN", 659 * SECTOR_SIZE, 659 * SECTOR_SIZE + 1284),
)


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def first_difference(left: bytes, right: bytes) -> int | None:
    for index, (left_byte, right_byte) in enumerate(zip(left, right)):
        if left_byte != right_byte:
            return index
    return min(len(left), len(right)) if len(left) != len(right) else None


def _fail(message: str) -> None:
    raise ValueError(f"assembly unit manifest: {message}")


def _check_sector_size(manifest: dict) -> None:
    disc = manifest.get("disc", {})
    if not isinstance(disc, dict) or disc.get("sector_size", SECTOR_SIZE) != SECTOR_SIZE:
        _fail(f"canonical sector_size must be {SECTOR_SIZE}")


def _reject_vendor_enrollment(unit_id: str, identity: object, lba: int, start: int, end: int) -> None:
    if isinstance(identity, str):
        basename = identity.replace("\\", "/").rsplit("/", 1)[-1].upper()
        if any(basename == name for name, _, _ in VENDOR_EXTENTS):
            _fail(f"{unit_id}: vendor module {basename} is permanently protected")
    disc_start, disc_end = lba * SECTOR_SIZE + start, lba * SECTOR_SIZE + end
    for name, protected_start, protected_end in VENDOR_EXTENTS:
        if disc_start < protected_end and protected_start < disc_end:
            _fail(f"{unit_id}: disc range overlaps permanently protected vendor module {name}")


def _safe_id(value: object) -> str:
    if not isinstance(value, str) or not re.fullmatch(r"[a-z0-9][a-z0-9_-]*", value):
        _fail("unit id must contain only lowercase letters, digits, '_' or '-'")
    return value


def _integer(unit: dict, key: str) -> int:
    value = unit.get(key)
    if type(value) is not int or value < 0:
        _fail(f"{unit.get('id', '<unknown>')}: {key} must be a non-negative integer")
    return value


def load_units(manifest: dict | None = None) -> list[dict]:
    """Load and validate independently authored, non-overlapping assembly units."""
    if manifest is None:
        manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    _check_sector_size(manifest)
    units = manifest.get("assembly_units", [])
    if not isinstance(units, list):
        _fail("assembly_units must be a list")
    seen_ids: set[str] = set()
    intervals: dict[int, list[tuple[int, int, str]]] = {}
    # A manifest which adds units to the established pilot must never silently
    # replace any part of it.  Treat the pilot as a fixed claimed interval.
    pilot = manifest.get("pilot")
    if isinstance(pilot, dict):
        pilot_start = _integer(pilot, "start")
        pilot_end = _integer(pilot, "end_exclusive")
        pilot_lba = _integer(pilot, "file_lba")
        if pilot_end <= pilot_start:
            _fail("legacy pilot: end_exclusive must follow start")
        _reject_vendor_enrollment("legacy pilot", pilot.get("file"), pilot_lba, pilot_start, pilot_end)
        intervals[pilot_lba] = [(pilot_start, pilot_end, "legacy pilot")]
    validated: list[dict] = []
    for raw in units:
        if not isinstance(raw, dict):
            _fail("each assembly_units entry must be an object")
        unit = dict(raw)
        unit_id = _safe_id(unit.get("id"))
        if unit_id in seen_ids:
            _fail(f"duplicate unit id {unit_id!r}")
        seen_ids.add(unit_id)
        start, end = _integer(unit, "start"), _integer(unit, "end_exclusive")
        if end <= start:
            _fail(f"{unit_id}: end_exclusive must follow start")
        length = _integer(unit, "length")
        if length != end - start:
            _fail(f"{unit_id}: length does not equal end_exclusive - start")
        lba = _integer(unit, "file_lba")
        identity = unit.get("file")
        if not isinstance(identity, str) or not identity:
            _fail(f"{unit_id}: file is required for canonical identity validation")
        _reject_vendor_enrollment(unit_id, identity, lba, start, end)
        source = unit.get("authored_source", unit.get("source"))
        if not isinstance(source, str) or not source:
            _fail(f"{unit_id}: authored_source is required")
        source_path = (REPO_ROOT / source).resolve()
        source_root = (REPO_ROOT / "src").resolve()
        if not source_path.is_relative_to(source_root):
            _fail(f"{unit_id}: authored_source must stay beneath src/")
        expected_hash = unit.get("sha256")
        if not isinstance(expected_hash, str) or not re.fullmatch(r"[0-9a-f]{64}", expected_hash):
            _fail(f"{unit_id}: sha256 must be a lowercase SHA-256")
        for old_start, old_end, old_id in intervals.setdefault(lba, []):
            if start < old_end and old_start < end:
                _fail(f"{unit_id}: overlaps {old_id} at file LBA {lba}")
        intervals[lba].append((start, end, unit_id))
        unit["id"] = unit_id
        unit["source_path"] = source_path
        validated.append(unit)
    return validated


def _assembler() -> Path:
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    vasm = lock["vasm"]
    if vasm.get("active_invocation") != FLAGS:
        raise ValueError("locked vasm flags differ from generic assembly flags")
    executable = REPO_ROOT / vasm["executable_path"]
    if not executable.is_file() or sha256_file(executable) != vasm["executable_sha256"]:
        raise ValueError("pinned vasm executable is missing or has a hash mismatch")
    return executable


def _reject_shortcuts(text: str, unit_id: str) -> None:
    if re.search(r"(?im)^\s*incbin\b", text):
        raise ValueError(f"{unit_id}: source must not include binary/reference bytes")


def paths_for(unit: dict) -> tuple[Path, Path, Path]:
    root = OUTPUT_ROOT / unit["id"]
    return root / "unit.bin", root / "unit.lst", root / "receipt.json"


def output_path_for(unit: dict) -> Path:
    """Allow the legacy pilot to participate in a unified reinsertion list."""
    return Path(unit["output_path"]) if "output_path" in unit else paths_for(unit)[0]


def assemble_unit(unit: dict) -> dict:
    """Assemble one unit without opening a manifest, dump, or local paths file."""
    output, listing, receipt_path = paths_for(unit)
    output.parent.mkdir(parents=True, exist_ok=True)
    temporary = output.with_suffix(".bin.tmp")
    for stale in (output, listing, receipt_path, temporary):
        stale.unlink(missing_ok=True)
    source = unit["source_path"]
    text = source.read_text(encoding="utf-8")
    _reject_shortcuts(text, unit["id"])
    result = subprocess.run(
        [str(_assembler()), *FLAGS, "-L", str(listing), "-o", str(temporary), str(source)],
        cwd=REPO_ROOT, capture_output=True, check=False,
    )
    diagnostics = (result.stdout + result.stderr).decode(errors="replace")
    if result.returncode:
        for stale in (temporary, output, listing, receipt_path):
            stale.unlink(missing_ok=True)
        raise ValueError(f"{unit['id']}: vasm failed ({result.returncode}):\n{diagnostics}")
    built = temporary.read_bytes()
    if len(built) != unit["length"]:
        temporary.unlink(missing_ok=True)
        raise ValueError(f"{unit['id']}: output length mismatch: expected {unit['length']}, got {len(built)}")
    temporary.replace(output)
    receipt = {
        "status": "SOURCE ASSEMBLED; canonical comparison pending",
        "unit": unit["id"], "source": str(source.relative_to(REPO_ROOT)).replace("\\", "/"),
        "source_sha256": sha256_file(source), "output_length": len(built),
        "output_sha256": sha256_bytes(built), "file": unit["file"], "file_lba": unit["file_lba"],
        "file_range": [f"0x{unit['start']:X}", f"0x{unit['end_exclusive']:X}"], "flags": FLAGS,
    }
    receipt_path.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    return receipt


def _canonical_iso(manifest: dict) -> Path:
    entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    path = Path(json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))["reference_root"]) / entry["name"]
    if not path.is_file() or path.stat().st_size != entry["length"] or sha256_file(path) != entry["sha256"]:
        raise ValueError("canonical ISO identity mismatch")
    return path


def fresh_canonical_inventory(manifest: dict, iso_path: Path) -> dict:
    """Parse the already hash-verified ISO; never trust stale extent metadata."""
    fresh = build_inventory(iso_path, manifest["disc"]["trailing_zero_sector_count"])
    tracked_path = REPO_ROOT / "reference" / "inventory.json"
    if not tracked_path.is_file() or json.loads(tracked_path.read_text(encoding="utf-8")) != fresh:
        raise ValueError("fresh canonical ISO inventory differs from tracked fixed extents")
    return fresh


def validate_canonical_identity(unit: dict, manifest: dict, iso_path: Path, inventory: dict | None = None) -> int:
    """Bind a unit to exactly one inventory file and one canonical ISO extent."""
    _check_sector_size(manifest)
    _reject_vendor_enrollment(
        unit.get("id", "<unknown>"), unit.get("file"),
        _integer(unit, "file_lba"), _integer(unit, "start"), _integer(unit, "end_exclusive"),
    )
    if inventory is None:
        inventory = fresh_canonical_inventory(manifest, iso_path)
    matches = [entry for entry in inventory["files"] if entry["filename"] == unit["file"]]
    if len(matches) != 1:
        raise ValueError(f"{unit['id']}: canonical identity file is absent or ambiguous: {unit['file']}")
    entry = matches[0]
    if entry["lba"] != unit["file_lba"]:
        raise ValueError(f"{unit['id']}: file_lba does not identify canonical {unit['file']}")
    if unit["end_exclusive"] > entry["length"]:
        raise ValueError(f"{unit['id']}: range exceeds canonical file length")
    disc_offset = entry["offset"] + unit["start"]
    if disc_offset != unit["file_lba"] * manifest["disc"]["sector_size"] + unit["start"]:
        raise ValueError(f"{unit['id']}: inventory offset disagrees with file_lba")
    if disc_offset + unit["length"] > iso_path.stat().st_size:
        raise ValueError(f"{unit['id']}: range exceeds canonical ISO")
    return disc_offset


def verify_unit(unit: dict, manifest: dict, iso_path: Path, inventory: dict | None = None) -> dict:
    output, _, receipt_path = paths_for(unit)
    if not output.is_file() or not receipt_path.is_file():
        raise ValueError(f"{unit['id']}: fresh output/receipt missing")
    receipt = json.loads(receipt_path.read_text(encoding="utf-8"))
    built = output.read_bytes()
    if receipt.get("status") != "SOURCE ASSEMBLED; canonical comparison pending":
        raise ValueError(f"{unit['id']}: assembly receipt is stale")
    if receipt.get("source_sha256") != sha256_file(unit["source_path"]) or receipt.get("output_sha256") != sha256_bytes(built):
        raise ValueError(f"{unit['id']}: assembly receipt no longer binds current source/output")
    disc_offset = validate_canonical_identity(unit, manifest, iso_path, inventory)
    with iso_path.open("rb") as stream:
        stream.seek(disc_offset)
        canonical = stream.read(unit["length"])
    difference = first_difference(built, canonical)
    if difference is not None:
        actual = f"0x{built[difference]:02X}" if difference < len(built) else "<end>"
        expected = f"0x{canonical[difference]:02X}" if difference < len(canonical) else "<end>"
        raise ValueError(f"{unit['id']}: canonical mismatch at file 0x{unit['start'] + difference:X}, disc 0x{disc_offset + difference:X}: built={actual}, reference={expected}")
    if sha256_bytes(built) != unit["sha256"] or sha256_bytes(canonical) != unit["sha256"]:
        raise ValueError(f"{unit['id']}: manifest SHA-256 does not bind canonical unit bytes")
    receipt.update({"status": "SOURCE/ASSEMBLY MATCH VERIFIED; runtime behavior pending", "canonical_disc_offset": f"0x{disc_offset:X}"})
    receipt_path.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    return receipt


def build_and_verify_all(manifest: dict | None = None, iso_path: Path | None = None, inventory: dict | None = None) -> list[dict]:
    manifest = manifest or json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    units = load_units(manifest)
    if not units:
        return []
    for unit in units:
        assemble_unit(unit)
    iso_path = iso_path or _canonical_iso(manifest)
    inventory = inventory or fresh_canonical_inventory(manifest, iso_path)
    return [verify_unit(unit, manifest, iso_path, inventory) for unit in units]


def insert_units(source: Path, destination: Path, units: list[dict]) -> None:
    """Copy once and replace every verified unit.  Overlap was rejected pre-write."""
    temporary = destination.with_suffix(destination.suffix + ".tmp")
    temporary.unlink(missing_ok=True)
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source, temporary)
    with temporary.open("r+b") as stream:
        for unit in units:
            stream.seek(unit["disc_offset"])
            stream.write(output_path_for(unit).read_bytes())
    temporary.replace(destination)
