"""Strict ISO 9660 reader for the fixed Shadowrun MODE1/2048 reference.

The parser intentionally implements only the features present in this image. It
rejects ambiguous or unsupported records instead of silently normalizing them.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path, PurePosixPath


SECTOR_SIZE = 2048


class IsoFormatError(ValueError):
    """The image is malformed or uses an unsupported ISO 9660 feature."""


def both16(data: bytes, offset: int, label: str) -> int:
    little = int.from_bytes(data[offset : offset + 2], "little")
    big = int.from_bytes(data[offset + 2 : offset + 4], "big")
    if little != big:
        raise IsoFormatError(f"{label}: little/big-endian values differ ({little} != {big})")
    return little


def both32(data: bytes, offset: int, label: str) -> int:
    little = int.from_bytes(data[offset : offset + 4], "little")
    big = int.from_bytes(data[offset + 4 : offset + 8], "big")
    if little != big:
        raise IsoFormatError(f"{label}: little/big-endian values differ ({little} != {big})")
    return little


def safe_output_name(name: str) -> str:
    """Validate a flat ISO filename before using it on the host filesystem."""
    candidate = PurePosixPath(name)
    if not name or candidate.is_absolute() or len(candidate.parts) != 1 or name in {".", ".."}:
        raise IsoFormatError(f"unsafe extraction name: {name!r}")
    if "/" in name or "\\" in name or ":" in name:
        raise IsoFormatError(f"unsafe extraction name: {name!r}")
    return name


@dataclass(frozen=True)
class FileRecord:
    raw_identifier: str
    filename: str
    version: str | None
    lba: int
    length: int
    flags: int
    record_offset: int

    @property
    def allocated_length(self) -> int:
        return ((self.length + SECTOR_SIZE - 1) // SECTOR_SIZE) * SECTOR_SIZE

    @property
    def sector_padding(self) -> int:
        return self.allocated_length - self.length


@dataclass(frozen=True)
class ParsedIso:
    image_path: Path
    image_length: int
    volume_sector_count: int
    logical_block_size: int
    descriptor_lbas: tuple[int, ...]
    path_table_size: int
    little_path_table_lba: int
    big_path_table_lba: int
    root_lba: int
    root_length: int
    files: tuple[FileRecord, ...]
    directory_padding: tuple[tuple[int, int], ...]


def _read_at(path: Path, offset: int, length: int) -> bytes:
    with path.open("rb") as stream:
        stream.seek(offset)
        data = stream.read(length)
    if len(data) != length:
        raise IsoFormatError(f"short read at 0x{offset:X}: wanted {length}, got {len(data)}")
    return data


def _parse_path_table(data: bytes, byte_order: str) -> list[tuple[bytes, int, int]]:
    entries: list[tuple[bytes, int, int]] = []
    cursor = 0
    while cursor < len(data):
        if len(data) - cursor < 8:
            raise IsoFormatError("truncated path-table record")
        identifier_length = data[cursor]
        extended_length = data[cursor + 1]
        if identifier_length == 0 or extended_length != 0:
            raise IsoFormatError("unsupported path-table identifier or extended attribute")
        record_length = 8 + identifier_length + (identifier_length & 1)
        if cursor + record_length > len(data):
            raise IsoFormatError("path-table record exceeds declared size")
        extent = int.from_bytes(data[cursor + 2 : cursor + 6], byte_order)
        parent = int.from_bytes(data[cursor + 6 : cursor + 8], byte_order)
        identifier = data[cursor + 8 : cursor + 8 + identifier_length]
        entries.append((identifier, extent, parent))
        cursor += record_length
    return entries


def _split_identifier(raw: str) -> tuple[str, str | None]:
    stem, separator, version = raw.rpartition(";")
    if separator and version.isdecimal():
        return stem, version
    return raw, None


def _parse_root_directory(
    image_path: Path,
    image_length: int,
    volume_length: int,
    root_lba: int,
    root_length: int,
) -> tuple[tuple[FileRecord, ...], tuple[tuple[int, int], ...]]:
    root_offset = root_lba * SECTOR_SIZE
    if root_offset + root_length > volume_length or root_offset + root_length > image_length:
        raise IsoFormatError("root directory lies outside the declared volume or image")
    data = _read_at(image_path, root_offset, root_length)
    files: list[FileRecord] = []
    padding: list[tuple[int, int]] = []
    output_names: set[str] = set()
    cursor = 0
    while cursor < root_length:
        record_length = data[cursor]
        if record_length == 0:
            next_sector = min(((cursor // SECTOR_SIZE) + 1) * SECTOR_SIZE, root_length)
            pad = data[cursor:next_sector]
            if any(pad):
                raise IsoFormatError(f"nonzero directory padding at 0x{root_offset + cursor:X}")
            padding.append((root_offset + cursor, len(pad)))
            cursor = next_sector
            continue
        sector_remaining = SECTOR_SIZE - (cursor % SECTOR_SIZE)
        if record_length < 34 or record_length > sector_remaining or cursor + record_length > root_length:
            raise IsoFormatError(f"malformed directory record at 0x{root_offset + cursor:X}")
        record = data[cursor : cursor + record_length]
        if record[1] != 0:
            raise IsoFormatError("extended-attribute records are unsupported")
        extent = both32(record, 2, "directory extent")
        length = both32(record, 10, "directory length")
        flags = record[25]
        if flags & ~0x02:
            raise IsoFormatError(f"unsupported directory flags 0x{flags:02X}")
        if record[26] != 0 or record[27] != 0:
            raise IsoFormatError("interleaved files are unsupported")
        if both16(record, 28, "volume sequence") != 1:
            raise IsoFormatError("unsupported volume sequence")
        identifier_length = record[32]
        minimum_length = 33 + identifier_length + (1 if identifier_length % 2 == 0 else 0)
        if identifier_length == 0 or record_length < minimum_length:
            raise IsoFormatError("malformed directory identifier")
        identifier_bytes = record[33 : 33 + identifier_length]
        if identifier_bytes in {b"\x00", b"\x01"}:
            if flags != 0x02:
                raise IsoFormatError("dot directory record lacks directory flag")
            cursor += record_length
            continue
        if flags & 0x02:
            raise IsoFormatError("subdirectories are unsupported by this fixed-image parser")
        try:
            raw_identifier = identifier_bytes.decode("ascii")
        except UnicodeDecodeError as exc:
            raise IsoFormatError("non-ASCII ISO identifier") from exc
        filename, version = _split_identifier(raw_identifier)
        safe_output_name(filename)
        folded = filename.casefold()
        if folded in output_names:
            raise IsoFormatError(f"duplicate extraction filename: {filename}")
        output_names.add(folded)
        allocated = ((length + SECTOR_SIZE - 1) // SECTOR_SIZE) * SECTOR_SIZE
        extent_end = extent * SECTOR_SIZE + allocated
        if extent_end > volume_length or extent_end > image_length:
            raise IsoFormatError(f"file extent outside image: {raw_identifier}")
        files.append(FileRecord(raw_identifier, filename, version, extent, length, flags, root_offset + cursor))
        cursor += record_length
    return tuple(files), tuple(padding)


def parse_iso(image_path: Path) -> ParsedIso:
    """Parse and validate the fixed image without modifying it."""
    image_path = image_path.resolve()
    image_length = image_path.stat().st_size
    if image_length % SECTOR_SIZE:
        raise IsoFormatError("image length is not a whole number of MODE1/2048 sectors")

    descriptor_lbas: list[int] = []
    pvd: bytes | None = None
    for lba in range(16, 80):
        descriptor = _read_at(image_path, lba * SECTOR_SIZE, SECTOR_SIZE)
        if descriptor[1:6] != b"CD001" or descriptor[6] != 1:
            raise IsoFormatError(f"invalid volume descriptor at LBA {lba}")
        descriptor_lbas.append(lba)
        descriptor_type = descriptor[0]
        if descriptor_type == 1:
            if pvd is not None:
                raise IsoFormatError("multiple primary volume descriptors")
            pvd = descriptor
        elif descriptor_type == 255:
            break
        else:
            raise IsoFormatError(f"unsupported volume descriptor type {descriptor_type}")
    else:
        raise IsoFormatError("volume descriptor terminator not found")
    if pvd is None:
        raise IsoFormatError("primary volume descriptor not found")

    volume_sector_count = both32(pvd, 80, "volume space size")
    logical_block_size = both16(pvd, 128, "logical block size")
    if logical_block_size != SECTOR_SIZE:
        raise IsoFormatError(f"unsupported logical block size {logical_block_size}")
    volume_length = volume_sector_count * logical_block_size
    if volume_length > image_length:
        raise IsoFormatError("declared volume exceeds image length")
    path_table_size = both32(pvd, 132, "path-table size")
    little_lba = int.from_bytes(pvd[140:144], "little")
    optional_little_lba = int.from_bytes(pvd[144:148], "little")
    big_lba = int.from_bytes(pvd[148:152], "big")
    optional_big_lba = int.from_bytes(pvd[152:156], "big")
    if optional_little_lba or optional_big_lba:
        raise IsoFormatError("optional path tables are unsupported")
    little_table = _read_at(image_path, little_lba * SECTOR_SIZE, path_table_size)
    big_table = _read_at(image_path, big_lba * SECTOR_SIZE, path_table_size)
    little_entries = _parse_path_table(little_table, "little")
    big_entries = _parse_path_table(big_table, "big")
    if little_entries != big_entries:
        raise IsoFormatError("little/big-endian path tables differ")
    if len(little_entries) != 1 or little_entries[0][0] != b"\x00" or little_entries[0][2] != 1:
        raise IsoFormatError("fixed reference must contain one root path-table entry")

    root_record_length = pvd[156]
    if root_record_length < 34:
        raise IsoFormatError("malformed PVD root directory record")
    root_record = pvd[156 : 156 + root_record_length]
    root_lba = both32(root_record, 2, "root extent")
    root_length = both32(root_record, 10, "root length")
    if little_entries[0][1] != root_lba:
        raise IsoFormatError("path-table root extent differs from PVD root extent")
    files, padding = _parse_root_directory(
        image_path, image_length, volume_length, root_lba, root_length
    )
    return ParsedIso(
        image_path=image_path,
        image_length=image_length,
        volume_sector_count=volume_sector_count,
        logical_block_size=logical_block_size,
        descriptor_lbas=tuple(descriptor_lbas),
        path_table_size=path_table_size,
        little_path_table_lba=little_lba,
        big_path_table_lba=big_lba,
        root_lba=root_lba,
        root_length=root_length,
        files=files,
        directory_padding=padding,
    )
