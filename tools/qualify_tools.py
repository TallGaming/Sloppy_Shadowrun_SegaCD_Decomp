"""Byte-level capability checks for the pinned assembler and disassembler."""

from __future__ import annotations

import hashlib
import json
import subprocess
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[1]
LOCK = json.loads((REPO_ROOT / "config" / "tools.lock.json").read_text(encoding="utf-8"))
OUTPUT = REPO_ROOT / "build" / "tool-qualification"

FIXTURE_SOURCE = """        org     $1000
start:
        bra.s   short_target
        nop
short_target:
        bra.w   word_target
        nop
word_target:
        lea     pc_data(pc),a0
        move.w  *+2(pc),d1
        move.w  $1234.w,d0
        move.w  $12345678.l,d2
        movem.l d0-d2/a0-a1,-(sp)
pc_data:
        dc.w    $beef
"""

EXPECTED = bytes.fromhex(
    "6002"              # BRA.S +2
    "4e71"              # NOP
    "60000004"          # BRA.W +4
    "4e71"              # NOP
    "41fa0014"          # LEA +$14(PC),A0
    "323a0000"          # MOVE.W zero displacement (PC),D1
    "30381234"          # MOVE.W absolute short,D0
    "343912345678"      # MOVE.W absolute long,D2
    "48e7e0c0"          # MOVEM.L D0-D2/A0-A1,-(SP), reversed predecrement mask
    "beef"              # fixture data
)

CODE_POINTS = (0x1000, 0x1002, 0x1004, 0x1008, 0x100A, 0x100E, 0x1012, 0x1016, 0x101C)


def tool_path(section: str, key: str) -> Path:
    return REPO_ROOT / LOCK[section][key]


def expect_bytes(label: str, actual: bytes, expected: bytes) -> None:
    if actual != expected:
        raise AssertionError(f"{label}: expected {expected.hex()}, got {actual.hex()}")


def run(args: list[str], *, cwd: Path = REPO_ROOT) -> subprocess.CompletedProcess[bytes]:
    completed = subprocess.run(args, cwd=cwd, capture_output=True, check=False)
    if completed.returncode:
        raise RuntimeError(
            f"command failed ({completed.returncode}): {args!r}\n"
            + completed.stdout.decode(errors="replace")
            + completed.stderr.decode(errors="replace")
        )
    return completed


def main() -> int:
    OUTPUT.mkdir(parents=True, exist_ok=True)
    source = OUTPUT / "encoding_fixture.asm"
    binary = OUTPUT / "encoding_fixture.bin"
    disassembly = OUTPUT / "encoding_fixture.dis.asm"
    roundtrip = OUTPUT / "encoding_fixture.roundtrip.bin"
    source.write_text(FIXTURE_SOURCE, encoding="ascii", newline="\n")

    vasm = tool_path("vasm", "executable_path")
    assembled = run([str(vasm), "-Fbin", "-m68000", "-no-opt", "-o", str(binary), str(source)])
    banner = (assembled.stdout + assembled.stderr).decode(errors="replace")
    if "vasm 1.9a" not in banner or "binary output module 2.1" not in banner:
        raise AssertionError("unexpected vasm version banner")
    actual = binary.read_bytes()
    expect_bytes("vasm fixture", actual, EXPECTED)
    if binary.stat().st_size != len(EXPECTED):
        raise AssertionError("nonzero ORG introduced leading padding")

    wrong_expected = EXPECTED[:-1] + bytes([EXPECTED[-1] ^ 0xFF])
    negative_detected = False
    try:
        expect_bytes("intentional negative", actual, wrong_expected)
    except AssertionError:
        negative_detected = True
    if not negative_detected:
        raise AssertionError("negative expected-byte mismatch was not detected")

    perl = Path(LOCK["perl"]["path"])
    scdtools = tool_path("scdtools", "disassembler_path")
    # Git Perl's FindBin does not reliably derive its module directory from a
    # drive-letter script argument.  Run in the pinned snapshot and pass the
    # script basename so its bundled SCDTools modules remain discoverable.
    command = [
        str(perl), scdtools.name, "-68000", "-vasm", "-strict", "-org=0x1000",
        *[f"-code=0x{address:X}" for address in CODE_POINTS], str(binary),
    ]
    decoded = run(command, cwd=scdtools.parent)
    disassembly.write_bytes(decoded.stdout)
    (OUTPUT / "scdtools.stderr.log").write_bytes(decoded.stderr)
    text = decoded.stdout.decode("ascii")
    required = ("BRA.S", "BRA.W", "(PC)", "($00001234).W", "($12345678).L", "MOVEM.L")
    if any(token not in text for token in required):
        raise AssertionError("scdtools -vasm output omitted a qualified encoding form")
    run([str(vasm), "-Fbin", "-m68000", "-no-opt", "-o", str(roundtrip), str(disassembly)])
    expect_bytes("scdtools/vasm round trip", roundtrip.read_bytes(), EXPECTED)

    receipt = {
        "fixture_sha256": hashlib.sha256(EXPECTED).hexdigest(),
        "fixture_length": len(EXPECTED),
        "nonzero_org_without_padding": True,
        "negative_mismatch_detected": True,
        "scdtools_explicit_code_points": [f"0x{address:X}" for address in CODE_POINTS],
        "scdtools_vasm_roundtrip": True,
        "active_vasm_options": ["-Fbin", "-m68000", "-no-opt"],
    }
    (OUTPUT / "receipt.json").write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    print("TOOL QUALIFICATION PASSED: 34 fixture bytes, nonzero ORG compact, negative mismatch detected")
    print("SCDTOOLS QUALIFICATION PASSED: explicit code points, -vasm output, byte-identical round trip")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
