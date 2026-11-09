from __future__ import annotations

import tempfile
import unittest
from pathlib import Path

from tools.iso9660 import IsoFormatError, SECTOR_SIZE, parse_iso, safe_output_name


def put_both16(buffer: bytearray, offset: int, value: int) -> None:
    buffer[offset : offset + 2] = value.to_bytes(2, "little")
    buffer[offset + 2 : offset + 4] = value.to_bytes(2, "big")


def put_both32(buffer: bytearray, offset: int, value: int) -> None:
    buffer[offset : offset + 4] = value.to_bytes(4, "little")
    buffer[offset + 4 : offset + 8] = value.to_bytes(4, "big")


def directory_record(identifier: bytes, extent: int, length: int, flags: int) -> bytes:
    size = 33 + len(identifier) + (1 if len(identifier) % 2 == 0 else 0)
    record = bytearray(size)
    record[0] = size
    put_both32(record, 2, extent)
    put_both32(record, 10, length)
    record[25] = flags
    put_both16(record, 28, 1)
    record[32] = len(identifier)
    record[33 : 33 + len(identifier)] = identifier
    return bytes(record)


def fixture_image(identifier: bytes = b"FILE.BIN;1", extent: int = 21, flags: int = 0) -> bytearray:
    image = bytearray(24 * SECTOR_SIZE)
    pvd_offset = 16 * SECTOR_SIZE
    pvd = memoryview(image)[pvd_offset : pvd_offset + SECTOR_SIZE]
    pvd[0:7] = b"\x01CD001\x01"
    put_both32(pvd, 80, 24)
    put_both16(pvd, 120, 1)
    put_both16(pvd, 124, 1)
    put_both16(pvd, 128, SECTOR_SIZE)
    put_both32(pvd, 132, 10)
    pvd[140:144] = (18).to_bytes(4, "little")
    pvd[148:152] = (19).to_bytes(4, "big")
    root = directory_record(b"\x00", 20, SECTOR_SIZE, 2)
    pvd[156 : 156 + len(root)] = root
    terminator = 17 * SECTOR_SIZE
    image[terminator : terminator + 7] = b"\xffCD001\x01"
    little = 18 * SECTOR_SIZE
    image[little : little + 10] = b"\x01\x00" + (20).to_bytes(4, "little") + (1).to_bytes(2, "little") + b"\x00\x00"
    big = 19 * SECTOR_SIZE
    image[big : big + 10] = b"\x01\x00" + (20).to_bytes(4, "big") + (1).to_bytes(2, "big") + b"\x00\x00"
    root_offset = 20 * SECTOR_SIZE
    records = root + directory_record(b"\x01", 20, SECTOR_SIZE, 2) + directory_record(identifier, extent, 4, flags)
    image[root_offset : root_offset + len(records)] = records
    image[21 * SECTOR_SIZE : 21 * SECTOR_SIZE + 4] = b"DATA"
    return image


class ParserFailureFixtures(unittest.TestCase):
    def parse_fixture(self, image: bytearray):
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "fixture.iso"
            path.write_bytes(image)
            return parse_iso(path)

    def test_valid_fixture(self) -> None:
        parsed = self.parse_fixture(fixture_image())
        self.assertEqual(1, len(parsed.files))
        self.assertEqual("FILE.BIN;1", parsed.files[0].raw_identifier)

    def test_rejects_duplicated_numeric_mismatch(self) -> None:
        image = fixture_image()
        image[16 * SECTOR_SIZE + 84 : 16 * SECTOR_SIZE + 88] = (23).to_bytes(4, "big")
        with self.assertRaisesRegex(IsoFormatError, "little/big-endian"):
            self.parse_fixture(image)

    def test_rejects_extent_out_of_bounds(self) -> None:
        with self.assertRaisesRegex(IsoFormatError, "extent outside"):
            self.parse_fixture(fixture_image(extent=99))

    def test_rejects_malformed_record(self) -> None:
        image = fixture_image()
        third_record = 20 * SECTOR_SIZE + 68
        image[third_record] = 10
        with self.assertRaisesRegex(IsoFormatError, "malformed directory record"):
            self.parse_fixture(image)

    def test_rejects_unsafe_output_name(self) -> None:
        with self.assertRaisesRegex(IsoFormatError, "unsafe extraction name"):
            self.parse_fixture(fixture_image(identifier=b"../X;1"))
        with self.assertRaises(IsoFormatError):
            safe_output_name("..\\escape")

    def test_rejects_unsupported_flags(self) -> None:
        with self.assertRaisesRegex(IsoFormatError, "unsupported directory flags"):
            self.parse_fixture(fixture_image(flags=0x80))


if __name__ == "__main__":
    unittest.main()
