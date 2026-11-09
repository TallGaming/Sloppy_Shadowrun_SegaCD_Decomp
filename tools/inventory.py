"""Deterministic inventory and byte-preserving extraction for the reference ISO."""

from __future__ import annotations

import hashlib
import json
import os
import shutil
from collections import Counter
from pathlib import Path

from .iso9660 import FileRecord, IsoFormatError, ParsedIso, SECTOR_SIZE, parse_iso, safe_output_name


DATA_SUFFIXES = {".G", ".D", ".K", ".SD", ".TXT", ".MSG"}
OVERLAY_COPY_SIGNATURE = bytes.fromhex("41fafffa43f900ff0000")
REGISTER_PATTERNS = {
    "main_sub_control": bytes.fromhex("00a1200e"),
    "vdp_control": bytes.fromhex("00c00004"),
    "ym2612": bytes.fromhex("00a04000"),
}
RAM_ADDRESS_PATTERNS = {
    # $0005F8xx is within the sub-CPU's $000000-$07FFFF Program RAM map.
    # It is an address clue, not a hardware-register access.
    "subcpu_program_ram_0005f8xx": bytes.fromhex("0005f8"),
}


def digest_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def read_extent(stream, record: FileRecord) -> bytes:
    stream.seek(record.lba * SECTOR_SIZE)
    data = stream.read(record.length)
    if len(data) != record.length:
        raise IsoFormatError(f"short file extent: {record.raw_identifier}")
    return data


def _decoded_prefix_coverage(data: bytes) -> float:
    """Return a bounded 68000 decode heuristic; never use it alone as provenance."""
    import capstone

    sample = data[:128]
    engine = capstone.Cs(
        capstone.CS_ARCH_M68K,
        capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000,
    )
    cursor = 0
    for instruction in engine.disasm(sample, 0):
        if instruction.address != cursor or instruction.mnemonic == "dc.w":
            break
        cursor += instruction.size
    return round(cursor / len(sample), 3) if sample else 0.0


def classify_file(record: FileRecord, data: bytes) -> tuple[str, str, list[str], bool]:
    """Classify file-level handling; this does not resolve embedded provenance."""
    suffix = Path(record.filename).suffix.upper()
    evidence: list[str] = []
    overlay_signature = len(data) >= 14 and data[4:14] == OVERLAY_COPY_SIGNATURE
    embedded_overlay_signature = data.find(OVERLAY_COPY_SIGNATURE)
    register_hits = [name for name, pattern in REGISTER_PATTERNS.items() if pattern in data]
    ram_address_hits = [name for name, pattern in RAM_ADDRESS_PATTERNS.items() if pattern in data]
    coverage = _decoded_prefix_coverage(data)
    if overlay_signature:
        evidence.append("68K relocation/copy signature at file offset 0x4")
    elif embedded_overlay_signature >= 0:
        evidence.append(f"possible embedded 68K relocation signature at 0x{embedded_overlay_signature:X}")
    if register_hits:
        evidence.append("hardware-register address byte patterns: " + ", ".join(register_hits))
    if ram_address_hits:
        evidence.append("RAM-address byte patterns (not hardware registers): " + ", ".join(ram_address_hits))
    evidence.append(f"bounded 68K prefix decode coverage={coverage:.3f}")

    name = record.filename.upper()
    if len(data) >= 7 and data[2:7] == b"-lh5-":
        archive_evidence = ["level-1 LHA -lh5- archive signature; preserved without decompression"]
        if name == "DUM_00.D":
            archive_evidence.append("prior bounded header walk found 925 members through byte 7,451,234 and a zero marker; trailing bytes remain uninterpreted")
        return "data", "high", archive_evidence, False
    if name in {"MSCDM.BIN", "MSCDS.BIN"}:
        evidence.append("isolated paired sound/cross-CPU service module; exact supplier unproved")
        return "suspected_vendor", "medium", evidence, True
    if suffix == ".P" and overlay_signature and coverage >= 0.5:
        if name == "SRUN_A.P":
            evidence.append("reviewed game-state controller pilot; runtime semantics still pending")
            return "game_candidate", "high", evidence, True
        evidence.append("overlay image; recurring generic runtime ranges may be embedded and remain unbounded")
        return "game_candidate", "medium", evidence, True
    if name in {"SRUN_M.PRG", "SRUN_S.PRG"} and (coverage >= 0.5 or (coverage >= 0.25 and (register_hits or ram_address_hits))):
        evidence.append("control-flow decode plus loader/address behavior; boot/runtime interfaces may be mixed")
        return "game_candidate", "medium", evidence, True
    if embedded_overlay_signature >= 0 or (register_hits and coverage >= 0.75):
        evidence.append("content scan warrants executable review; authorship/provenance unknown")
        return "unknown", "low", evidence, True
    if suffix in DATA_SUFFIXES:
        return "data", "medium", ["data-family suffix plus no strong executable signature in bounded content scan"], False
    return "unknown", "low", evidence, False


def _merge_and_gap_regions(regions: list[tuple[int, int, str]], volume_end: int) -> list[dict]:
    ordered = sorted(regions)
    gaps: list[dict] = []
    cursor = 0
    for start, end, label in ordered:
        if start < cursor:
            raise IsoFormatError(f"allocated regions overlap near {label} at 0x{start:X}")
        if start > cursor:
            gaps.append({"start": cursor, "end_exclusive": start, "length": start - cursor})
        cursor = end
    if cursor < volume_end:
        gaps.append({"start": cursor, "end_exclusive": volume_end, "length": volume_end - cursor})
    if cursor > volume_end:
        raise IsoFormatError("allocated regions exceed declared volume")
    return gaps


def build_inventory(iso_path: Path, expected_tail_sectors: int) -> dict:
    parsed = parse_iso(iso_path)
    if len(parsed.files) != 1211:
        raise IsoFormatError(f"filesystem entry count mismatch: {len(parsed.files)}")
    volume_end = parsed.volume_sector_count * SECTOR_SIZE
    entries: list[dict] = []
    classifications: Counter[str] = Counter(
        {"confirmed_vendor": 0, "suspected_vendor": 0, "game_candidate": 0, "data": 0, "unknown": 0}
    )
    candidates = 0
    regions: list[tuple[int, int, str]] = [
        (0, 16 * SECTOR_SIZE, "system_area"),
        (parsed.descriptor_lbas[0] * SECTOR_SIZE, (parsed.descriptor_lbas[-1] + 1) * SECTOR_SIZE, "volume_descriptors"),
        (parsed.little_path_table_lba * SECTOR_SIZE, (parsed.little_path_table_lba + 1) * SECTOR_SIZE, "little_path_table_sector"),
        (parsed.big_path_table_lba * SECTOR_SIZE, (parsed.big_path_table_lba + 1) * SECTOR_SIZE, "big_path_table_sector"),
        (parsed.root_lba * SECTOR_SIZE, parsed.root_lba * SECTOR_SIZE + parsed.root_length, "root_directory"),
    ]
    with iso_path.open("rb") as stream:
        stream.seek(0)
        system_area = stream.read(16 * SECTOR_SIZE)
        stream.seek(0x30)
        ip_tuple = [int.from_bytes(stream.read(4), "big") for _ in range(4)]
        stream.seek(0x40)
        sp_tuple = [int.from_bytes(stream.read(4), "big") for _ in range(4)]
        for record in parsed.files:
            data = read_extent(stream, record)
            classification, confidence, evidence, executable_candidate = classify_file(record, data)
            classifications[classification] += 1
            candidates += int(executable_candidate)
            entries.append(
                {
                    "raw_identifier": record.raw_identifier,
                    "version": record.version,
                    "filename": record.filename,
                    "lba": record.lba,
                    "offset": record.lba * SECTOR_SIZE,
                    "length": record.length,
                    "allocated_length": record.allocated_length,
                    "sector_padding": record.sector_padding,
                    "record_offset": record.record_offset,
                    "sha256": digest_bytes(data),
                    "classification": classification,
                    "confidence": confidence,
                    "executable_candidate": executable_candidate,
                    "evidence": evidence,
                    "preservation": "preserve_original_bytes" if classification in {"suspected_vendor", "confirmed_vendor", "unknown"} else "reference_bytes_immutable",
                }
            )
            regions.append((record.lba * SECTOR_SIZE, record.lba * SECTOR_SIZE + record.allocated_length, record.filename))

        stream.seek(volume_end)
        tail = stream.read()
        stream.seek(parsed.descriptor_lbas[0] * SECTOR_SIZE)
        descriptors = stream.read(len(parsed.descriptor_lbas) * SECTOR_SIZE)
        stream.seek(parsed.little_path_table_lba * SECTOR_SIZE)
        little_path_sector = stream.read(SECTOR_SIZE)
        stream.seek(parsed.big_path_table_lba * SECTOR_SIZE)
        big_path_sector = stream.read(SECTOR_SIZE)
        stream.seek(parsed.root_lba * SECTOR_SIZE)
        root_directory = stream.read(parsed.root_length)

    if len(tail) != expected_tail_sectors * SECTOR_SIZE or any(tail):
        raise IsoFormatError("preservation tail length/content mismatch")
    gaps = _merge_and_gap_regions(regions, volume_end)
    return {
        "schema_version": 1,
        "source": {"filename": iso_path.name, "length": parsed.image_length, "sha256": digest_file(iso_path)},
        "geometry": {
            "sector_size": SECTOR_SIZE,
            "image_sectors": parsed.image_length // SECTOR_SIZE,
            "declared_volume_sectors": parsed.volume_sector_count,
            "trailing_zero_sectors": expected_tail_sectors,
        },
        "system_area": {
            "start": 0,
            "end_exclusive": 16 * SECTOR_SIZE,
            "length": 16 * SECTOR_SIZE,
            "sha256": digest_bytes(system_area),
            "ip_header_tuple_be32_at_0x30": ip_tuple,
            "sp_header_tuple_be32_at_0x40": sp_tuple,
            "classification": "unknown_mixed_bootstrap_security_area",
            "note": "Preserve the full area. Header tuples are evidence for this disc, not a universal extraction rule; Sega security-code conventions vary.",
        },
        "volume_descriptors": {
            "lbas": list(parsed.descriptor_lbas),
            "length": len(descriptors),
            "sha256": digest_bytes(descriptors),
        },
        "path_tables": {
            "declared_size": parsed.path_table_size,
            "little_endian": {"lba": parsed.little_path_table_lba, "sector_sha256": digest_bytes(little_path_sector), "sector_padding": SECTOR_SIZE - parsed.path_table_size},
            "big_endian": {"lba": parsed.big_path_table_lba, "sector_sha256": digest_bytes(big_path_sector), "sector_padding": SECTOR_SIZE - parsed.path_table_size},
        },
        "root_directory": {
            "lba": parsed.root_lba,
            "length": parsed.root_length,
            "sha256": digest_bytes(root_directory),
            "record_count": len(entries),
            "sector_padding_regions": [{"offset": offset, "length": length} for offset, length in parsed.directory_padding],
        },
        "layout": {
            "gaps_within_declared_volume": gaps,
            "file_sector_padding_total": sum(entry["sector_padding"] for entry in entries),
            "tail": {"start": volume_end, "end_exclusive": parsed.image_length, "length": len(tail), "sha256": digest_bytes(tail)},
        },
        "classification_summary": {
            "filesystem_files": len(entries),
            "executable_candidates": candidates,
            "counts": dict(sorted(classifications.items())),
            "scope_note": "File-level handling is complete; embedded vendor/runtime boundaries remain unresolved and are not claimed as solved.",
        },
        "files": entries,
    }


def digest_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def write_json(path: Path, value: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    text = json.dumps(value, ensure_ascii=False, indent=2, sort_keys=True) + "\n"
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(text, encoding="utf-8", newline="\n")
    os.replace(temporary, path)


def safe_join(root: Path, name: str) -> Path:
    safe_output_name(name)
    resolved_root = root.resolve()
    output = (resolved_root / name).resolve()
    if not output.is_relative_to(resolved_root):
        raise IsoFormatError(f"extraction escaped output root: {name}")
    return output


def extract_all(iso_path: Path, inventory: dict, output_root: Path) -> dict:
    """Extract exact extents and structural regions, then verify every output."""
    output_root = output_root.resolve()
    required = sum(entry["length"] for entry in inventory["files"])
    required += 16 * SECTOR_SIZE + inventory["root_directory"]["length"]
    required += 2 * SECTOR_SIZE + inventory["layout"]["tail"]["length"]
    output_root.mkdir(parents=True, exist_ok=True)
    free = shutil.disk_usage(output_root).free
    if free < required + 64 * 1024 * 1024:
        raise OSError(f"insufficient free space: need {required + 64 * 1024 * 1024}, have {free}")
    files_root = output_root / "files"
    files_root.mkdir(exist_ok=True)
    with iso_path.open("rb") as source:
        for entry in inventory["files"]:
            output = safe_join(files_root, entry["filename"])
            source.seek(entry["offset"])
            remaining = entry["length"]
            digest = hashlib.sha256()
            temporary = output.with_suffix(output.suffix + ".tmp")
            with temporary.open("wb") as target:
                while remaining:
                    block = source.read(min(1024 * 1024, remaining))
                    if not block:
                        raise IsoFormatError(f"short extraction: {entry['filename']}")
                    target.write(block)
                    digest.update(block)
                    remaining -= len(block)
            if temporary.stat().st_size != entry["length"] or digest.hexdigest() != entry["sha256"]:
                raise IsoFormatError(f"extraction verification failed: {entry['filename']}")
            os.replace(temporary, output)

        structural = {
            "system_area_0000_7fff.bin": (0, 16 * SECTOR_SIZE, inventory["system_area"]["sha256"]),
            "volume_descriptors.bin": (inventory["volume_descriptors"]["lbas"][0] * SECTOR_SIZE, inventory["volume_descriptors"]["length"], inventory["volume_descriptors"]["sha256"]),
            "path_table_little_sector.bin": (inventory["path_tables"]["little_endian"]["lba"] * SECTOR_SIZE, SECTOR_SIZE, inventory["path_tables"]["little_endian"]["sector_sha256"]),
            "path_table_big_sector.bin": (inventory["path_tables"]["big_endian"]["lba"] * SECTOR_SIZE, SECTOR_SIZE, inventory["path_tables"]["big_endian"]["sector_sha256"]),
            "root_directory.bin": (inventory["root_directory"]["lba"] * SECTOR_SIZE, inventory["root_directory"]["length"], inventory["root_directory"]["sha256"]),
            "trailing_zero_sectors.bin": (inventory["layout"]["tail"]["start"], inventory["layout"]["tail"]["length"], inventory["layout"]["tail"]["sha256"]),
        }
        structure_root = output_root / "structure"
        structure_root.mkdir(exist_ok=True)
        for name, (offset, length, expected_hash) in structural.items():
            source.seek(offset)
            data = source.read(length)
            if len(data) != length or digest_bytes(data) != expected_hash:
                raise IsoFormatError(f"structural extraction mismatch: {name}")
            (structure_root / name).write_bytes(data)

    evidence = {
        "source_iso_sha256": inventory["source"]["sha256"],
        "system_area": inventory["system_area"],
        "note": "IP/SP tuples are disc-specific header evidence; security-area conventions must be interpreted separately.",
    }
    write_json(output_root / "component_header_evidence.json", evidence)

    for entry in inventory["files"]:
        output = safe_join(files_root, entry["filename"])
        if output.stat().st_size != entry["length"] or digest_file(output) != entry["sha256"]:
            raise IsoFormatError(f"post-extraction mismatch: {entry['filename']}")
    receipt = {
        "source_iso_sha256": inventory["source"]["sha256"],
        "file_count": len(inventory["files"]),
        "file_bytes": sum(entry["length"] for entry in inventory["files"]),
        "all_file_extents_verified": True,
        "system_area_sha256": inventory["system_area"]["sha256"],
        "tail_sha256": inventory["layout"]["tail"]["sha256"],
    }
    write_json(output_root / "extraction_receipt.json", receipt)
    return receipt
