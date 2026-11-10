"""Minimal read/control client for BlastEm's pinned GDB remote stub.

The client intentionally exposes no register or memory write helpers. It
supports the subset implemented by the pinned primary source: status/register
and memory reads, software breakpoints, single-step, and continue.
"""

from __future__ import annotations

import socket
import time
from pathlib import Path


def checksum(payload: bytes) -> bytes:
    return f"{sum(payload) & 0xFF:02x}".encode("ascii")


class BlastEmGDBClient:
    def __init__(self, sock: socket.socket, log_path: Path):
        self.sock = sock
        self.log_path = log_path
        self.log_path.parent.mkdir(parents=True, exist_ok=True)
        self.log = self.log_path.open("wb")

    @classmethod
    def connect(cls, host: str, port: int, log_path: Path, timeout: float = 10.0) -> "BlastEmGDBClient":
        deadline = time.monotonic() + timeout
        last_error: OSError | None = None
        while time.monotonic() < deadline:
            try:
                sock = socket.create_connection((host, port), timeout=1.0)
                sock.settimeout(10.0)
                return cls(sock, log_path)
            except OSError as exc:
                last_error = exc
                time.sleep(0.1)
        raise ConnectionError(f"could not connect to BlastEm GDB stub at {host}:{port}: {last_error}")

    def close(self) -> None:
        try:
            self.sock.close()
        finally:
            self.log.close()

    def _record(self, direction: bytes, data: bytes) -> None:
        self.log.write(direction + b" " + data.hex().encode("ascii") + b"\n")
        self.log.flush()

    def _recv_exact(self, count: int) -> bytes:
        chunks: list[bytes] = []
        remaining = count
        while remaining:
            block = self.sock.recv(remaining)
            if not block:
                raise ConnectionError("BlastEm GDB connection closed unexpectedly")
            chunks.append(block)
            remaining -= len(block)
        data = b"".join(chunks)
        self._record(b"RX", data)
        return data

    def _recv_packet(self) -> bytes:
        while self._recv_exact(1) != b"$":
            pass
        payload = bytearray()
        while True:
            byte = self._recv_exact(1)
            if byte == b"#":
                break
            payload.extend(byte)
        received_checksum = self._recv_exact(2).lower()
        expected = checksum(bytes(payload))
        if received_checksum != expected:
            self.sock.sendall(b"-")
            self._record(b"TX", b"-")
            raise ValueError(f"GDB packet checksum mismatch: expected {expected!r}, got {received_checksum!r}")
        self.sock.sendall(b"+")
        self._record(b"TX", b"+")
        return bytes(payload)

    def command(self, payload: str, *, expect_reply: bool = True) -> str | None:
        encoded = payload.encode("ascii")
        packet = b"$" + encoded + b"#" + checksum(encoded)
        self.sock.sendall(packet)
        self._record(b"TX", packet)
        acknowledgement = self._recv_exact(1)
        if acknowledgement != b"+":
            raise ValueError(f"BlastEm rejected GDB packet {payload!r}: {acknowledgement!r}")
        if not expect_reply:
            return None
        return self._recv_packet().decode("ascii")

    def read_registers(self) -> dict[str, int]:
        response = self.command("g")
        if response is None or len(response) != 18 * 8:
            raise ValueError(f"unexpected register response: {response!r}")
        values = [int(response[index : index + 8], 16) for index in range(0, len(response), 8)]
        names = [*(f"d{index}" for index in range(8)), *(f"a{index}" for index in range(8)), "sr", "pc"]
        return dict(zip(names, values))

    def read_memory(self, address: int, length: int) -> bytes:
        if length < 0 or length > 255:
            raise ValueError("pinned BlastEm limits one memory-read packet to 255 bytes")
        response = self.command(f"m{address:x},{length:x}")
        if response is None or len(response) != length * 2:
            raise ValueError(f"unexpected memory response length: {response!r}")
        return bytes.fromhex(response)

    def read_memory_large(self, address: int, length: int) -> bytes:
        """Read a bounded region using the stub's 255-byte packet limit."""
        if length < 0:
            raise ValueError("memory-read length cannot be negative")
        chunks: list[bytes] = []
        offset = 0
        while offset < length:
            chunk_length = min(255, length - offset)
            chunks.append(self.read_memory(address + offset, chunk_length))
            offset += chunk_length
        return b"".join(chunks)

    def add_breakpoint(self, address: int) -> None:
        if self.command(f"Z0,{address:x},2") != "OK":
            raise ValueError(f"BlastEm rejected breakpoint at 0x{address:X}")

    def remove_breakpoint(self, address: int) -> None:
        if self.command(f"z0,{address:x},2") != "OK":
            raise ValueError(f"BlastEm rejected breakpoint removal at 0x{address:X}")

    def continue_execution(self) -> str:
        response = self.command("c")
        if response is None:
            raise ValueError("continue returned no stop response")
        return response

    def step(self) -> str:
        response = self.command("s")
        if response is None:
            raise ValueError("step returned no stop response")
        return response
