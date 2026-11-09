"""Build and verify the authored SRUN_A.P controller pilot.

Assembly is deliberately independent of the reference dump.  Canonical bytes
are opened only by ``verify_canonical_slice`` after the source-only build and
its structural checks have completed.
"""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[1]
SOURCE = REPO_ROOT / "src" / "pilot" / "srun_a_controller.asm"
LOCK_PATH = REPO_ROOT / "config" / "tools.lock.json"
MANIFEST_PATH = REPO_ROOT / "reference" / "manifest.json"
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
OUTPUT_DIR = REPO_ROOT / "build" / "pilot"
OUTPUT = OUTPUT_DIR / "srun_a_controller.bin"
LISTING = OUTPUT_DIR / "srun_a_controller.lst"
RECEIPT = OUTPUT_DIR / "receipt.json"

RUNTIME_BASE = 0x00FF0000
FILE_START = 0x002A
FILE_END = 0x0308
PILOT_LENGTH = 734
PILOT_SHA256 = "b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115"
FLAGS = ["-Fbin", "-m68000", "-no-opt"]
SPANS = [
    (0x002A, 0x0192, "code"),
    (0x0192, 0x01AE, "relocated_pointer_table"),
    (0x01AE, 0x01FE, "word_id_tables"),
    (0x01FE, 0x0254, "code"),
    (0x0254, 0x025A, "word_table"),
    (0x025A, 0x02AE, "code"),
    (0x02AE, 0x02C0, "code_local_clear_routine"),
    (0x02C0, 0x0308, "code"),
]
EXPECTED_LABELS = {
    "controller_entry": 0x002A,
    "controller_dispatch": 0x0054,
    "state_two_lookup": 0x015A,
    "selection_pointer_table": 0x0192,
    "selection_ids_0": 0x01AE,
    "selection_ids_1": 0x01B8,
    "selection_ids_2": 0x01C2,
    "selection_ids_3": 0x01CE,
    "selection_ids_4": 0x01D8,
    "selection_ids_5": 0x01E2,
    "selection_ids_6": 0x01F4,
    "state_three": 0x01FE,
    "substate_id_table": 0x0254,
    "substate_ff": 0x025A,
    "clear_selection_workspace": 0x02AE,
    "pending_minus_two": 0x02C0,
    "pilot_end": 0x0308,
}


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def first_difference(actual: bytes, expected: bytes) -> int | None:
    for offset, (actual_byte, expected_byte) in enumerate(zip(actual, expected)):
        if actual_byte != expected_byte:
            return offset
    return min(len(actual), len(expected)) if len(actual) != len(expected) else None


def require_exact(actual: bytes, expected: bytes, *, context: str, disc_offset: int | None = None) -> None:
    difference = first_difference(actual, expected)
    if difference is None:
        return
    actual_text = f"0x{actual[difference]:02X}" if difference < len(actual) else "<end>"
    expected_text = f"0x{expected[difference]:02X}" if difference < len(expected) else "<end>"
    disc_text = f", disc 0x{disc_offset + difference:X}" if disc_offset is not None else ""
    raise ValueError(
        f"{context}: first difference at pilot +0x{difference:X} "
        f"(file 0x{FILE_START + difference:X}{disc_text}): built={actual_text}, reference={expected_text}; "
        f"lengths built={len(actual)} reference={len(expected)}"
    )


def reject_source_shortcuts(text: str) -> None:
    if re.search(r"(?im)^\s*incbin\b", text):
        raise ValueError("pilot source must not include reference/generated binary bytes")
    if re.search(r"(?im)^\s*(?:dc\.[bwl]\s+)?\$[0-9a-f]{4}\s*;\s*opcode", text):
        raise ValueError("blanket literal opcode reconstruction is not allowed")


def check_locked_assembler(lock: dict) -> Path:
    vasm = lock["vasm"]
    if vasm["active_invocation"] != FLAGS:
        raise ValueError(f"locked vasm flags changed: {vasm['active_invocation']!r}")
    executable = REPO_ROOT / vasm["executable_path"]
    if not executable.is_file():
        raise FileNotFoundError(f"pinned vasm executable is missing: {executable}")
    actual_hash = sha256_file(executable)
    if actual_hash != vasm["executable_sha256"]:
        raise ValueError(
            f"pinned vasm executable hash mismatch: expected {vasm['executable_sha256']}, got {actual_hash}"
        )
    return executable


def parse_listing_labels(listing_text: str) -> dict[str, int]:
    labels: dict[str, int] = {}
    for name in EXPECTED_LABELS:
        match = re.search(rf"(?m)^{re.escape(name)}\s+A:([0-9A-F]{{8}})\s*$", listing_text)
        if match is None:
            raise ValueError(f"vasm listing lacks required symbol: {name}")
        labels[name] = int(match.group(1), 16) - RUNTIME_BASE
    return labels


def verify_instruction_spans(binary: bytes) -> None:
    try:
        import capstone
    except ImportError as exc:
        raise ValueError(f"pinned Capstone decoder is unavailable: {exc}") from exc
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    if capstone.__version__ != lock["capstone"]["version"]:
        raise ValueError(f"Capstone version mismatch: {capstone.__version__}")
    engine = capstone.Cs(
        capstone.CS_ARCH_M68K,
        capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000,
    )
    engine.detail = True
    boundaries: set[int] = set()
    direct_targets: set[int] = set()
    for start, end, kind in SPANS:
        if not kind.startswith("code"):
            continue
        data = binary[start - FILE_START : end - FILE_START]
        cursor = RUNTIME_BASE + start
        for instruction in engine.disasm(data, cursor):
            if instruction.address != cursor or instruction.mnemonic == "dc.w":
                raise ValueError(f"decoder gap/fallback in built code at runtime 0x{cursor:X}")
            boundaries.add(instruction.address)
            cursor += instruction.size
            if instruction.group(capstone.CS_GRP_JUMP) or instruction.group(capstone.CS_GRP_CALL):
                match = re.search(r"\$([0-9a-fA-F]+)", instruction.op_str)
                if match:
                    direct_targets.add(int(match.group(1), 16))
        if cursor != RUNTIME_BASE + end:
            raise ValueError(f"built code span does not decode wholly: 0x{start:X}-0x{end:X}")
    clear_address = RUNTIME_BASE + 0x02AE
    if clear_address not in boundaries or clear_address not in direct_targets:
        raise ValueError("local clear routine is not both an instruction boundary and a direct target")


def verify_data_layout(binary: bytes, labels: dict[str, int]) -> None:
    pointer_start = 0x0192 - FILE_START
    pointers = [int.from_bytes(binary[pointer_start + index : pointer_start + index + 4], "big") for index in range(0, 28, 4)]
    expected = [RUNTIME_BASE + labels[f"selection_ids_{index}"] for index in range(7)]
    if pointers != expected:
        raise ValueError(f"relocated pointer table differs from authored labels: {pointers!r}")
    code_bytes = sum(end - start for start, end, kind in SPANS if kind.startswith("code"))
    data_bytes = PILOT_LENGTH - code_bytes
    if code_bytes != 620 or data_bytes != 114:
        raise ValueError(f"pilot coverage changed: code={code_bytes}, data={data_bytes}")


def assemble_pilot() -> dict:
    """Source-only assembly and structural validation; never opens the dump."""
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    temporary = OUTPUT.with_suffix(".bin.tmp")
    # A new attempt invalidates every prior production claim before any tool or
    # source check. A missing tool or assembler error can never leave stale
    # matched bytes/receipt available to a later gate.
    for stale in (OUTPUT, LISTING, RECEIPT, temporary):
        stale.unlink(missing_ok=True)
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    executable = check_locked_assembler(lock)
    source_text = SOURCE.read_text(encoding="utf-8")
    reject_source_shortcuts(source_text)
    command = [str(executable), *FLAGS, "-L", str(LISTING), "-o", str(temporary), str(SOURCE)]
    result = subprocess.run(command, cwd=REPO_ROOT, capture_output=True, check=False)
    diagnostics = (result.stdout + result.stderr).decode(errors="replace")
    if result.returncode:
        for failed_artifact in (temporary, OUTPUT, LISTING, RECEIPT):
            failed_artifact.unlink(missing_ok=True)
        raise ValueError(f"vasm failed ({result.returncode}):\n{diagnostics}")
    if "vasm 1.9a" not in diagnostics or "binary output module 2.1" not in diagnostics:
        raise ValueError("unexpected vasm banner during pilot build")
    binary = temporary.read_bytes()
    if len(binary) != PILOT_LENGTH:
        raise ValueError(f"built pilot length mismatch: expected {PILOT_LENGTH}, got {len(binary)}")
    # A same-size source change is still a valid assembly product.  Do not
    # compare it with the expected pilot here: the canonical verifier below
    # owns byte-match status and its precise first-difference diagnostics.
    actual_hash = sha256_bytes(binary)
    labels = parse_listing_labels(LISTING.read_text(encoding="utf-8"))
    for name, expected in EXPECTED_LABELS.items():
        if labels[name] != expected:
            raise ValueError(f"label {name} moved: expected file 0x{expected:X}, got 0x{labels[name]:X}")
    verify_instruction_spans(binary)
    verify_data_layout(binary, labels)
    temporary.replace(OUTPUT)
    try:
        source_name = str(SOURCE.relative_to(REPO_ROOT)).replace("\\", "/")
    except ValueError:
        source_name = str(SOURCE)
    receipt = {
        "status": "SOURCE ASSEMBLED AND STRUCTURALLY VERIFIED; canonical comparison pending",
        "source": source_name,
        "source_sha256": sha256_file(SOURCE),
        "output_length": len(binary),
        "output_sha256": actual_hash,
        "runtime_range": ["0xFF002A", "0xFF0308"],
        "file_range": ["0x2A", "0x308"],
        "flags": FLAGS,
        "code_bytes": 620,
        "data_bytes": 114,
        "labels": {name: f"0x{offset:X}" for name, offset in labels.items()},
    }
    RECEIPT.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    return receipt


def verify_canonical_slice() -> dict:
    """Compare an already-built output with the canonical ISO slice."""
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    local = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    pilot = manifest["pilot"]
    manifest_spans = [(span["start"], span["end_exclusive"], span["kind"]) for span in pilot["spans"]]
    if (
        pilot["start"] != FILE_START
        or pilot["end_exclusive"] != FILE_END
        or pilot["length"] != PILOT_LENGTH
        or pilot["sha256"] != PILOT_SHA256
        or manifest_spans != SPANS
    ):
        raise ValueError("tracked pilot manifest and authored build map disagree")
    iso_entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    iso_path = Path(local["reference_root"]) / iso_entry["name"]
    if iso_path.stat().st_size != iso_entry["length"] or sha256_file(iso_path) != iso_entry["sha256"]:
        raise ValueError("pilot comparison source is not the canonical ISO")
    with iso_path.open("rb") as stream:
        disc_offset = pilot["file_lba"] * manifest["disc"]["sector_size"] + pilot["start"]
        stream.seek(disc_offset)
        reference = stream.read(pilot["length"])
    if not OUTPUT.is_file() or not RECEIPT.is_file():
        raise ValueError("fresh assembled output/receipt is missing")
    built = OUTPUT.read_bytes()
    receipt = json.loads(RECEIPT.read_text(encoding="utf-8"))
    if receipt.get("status") != "SOURCE ASSEMBLED AND STRUCTURALLY VERIFIED; canonical comparison pending":
        raise ValueError("assembly receipt is stale or not pending canonical comparison")
    if receipt.get("source_sha256") != sha256_file(SOURCE):
        raise ValueError("assembly receipt does not bind the current raw source bytes")
    if receipt.get("output_sha256") != sha256_bytes(built):
        raise ValueError("assembly receipt does not bind the current output bytes")
    require_exact(built, reference, context="canonical pilot slice", disc_offset=disc_offset)
    if sha256_bytes(reference) != pilot["sha256"] or sha256_bytes(built) != pilot["sha256"]:
        raise ValueError("canonical or built pilot SHA-256 differs from manifest")
    receipt.update(
        {
            "status": "PILOT SOURCE/ASSEMBLY MATCH VERIFIED; runtime behavior pending",
            "canonical_slice_sha256": pilot["sha256"],
            "disc_offset": f"0x{disc_offset:X}",
        }
    )
    RECEIPT.write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    return receipt


def build_and_verify() -> int:
    assemble_pilot()
    receipt = verify_canonical_slice()
    print(
        "PILOT SOURCE ASSEMBLY VERIFIED "
        f"bytes={receipt['output_length']} code=620 data=114 sha256={receipt['output_sha256']}"
    )
    print(
        "CANONICAL SLICE MATCH VERIFIED "
        f"file=[0x{FILE_START:X},0x{FILE_END:X}) runtime=[0xFF002A,0xFF0308) disc={receipt['disc_offset']}"
    )
    print("RUNTIME BEHAVIOR: not verified; configured Japanese BIOS has not been used")
    return 0
