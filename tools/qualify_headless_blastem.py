"""Qualify the pinned true-headless BlastEm tool through a real ConPTY.

The transcript is written exactly as received from the pseudoterminal.  The
receipt is published only after all commands, vector bytes, hashes, and the
clean child exit have been checked.  This is controller/debugger transport
qualification, not game-boot or pilot-execution proof.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import socket
import sys
import time
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
LOCK_PATH = ROOT / "config" / "headless_blastem.lock.json"
RUNTIME = ROOT / "build" / "runtime" / "headless-blastem"
APP = RUNTIME / "app"
RAW_TRANSCRIPT = RUNTIME / "qualification-transcript.raw"
RECEIPT = RUNTIME / "qualification-receipt.json"
VECTORS = RUNTIME / "final-initial-vectors.bin"
CUE = ROOT / "build" / "disc" / "static" / "Shadowrun (1996)(Compile)(NTSC)(JP)[!].cue"
STATIC_RECEIPT = ROOT / "build" / "disc" / "static" / "gate_receipt.json"
BUILD_PROVENANCE = RUNTIME / "build-provenance.json"
ISO = ROOT / "build" / "disc" / "static" / "Shadowrun (1996)(Compile)(NTSC)(JP)(Track 1 of 3)[!].iso"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def require_hash(path: Path, expected: str) -> None:
    if not path.is_file() or sha256(path) != expected:
        raise RuntimeError(f"missing or changed locked file: {path}")


def read_until_prompt(process, raw: bytearray, deadline: float) -> bytes:
    start = len(raw)
    while time.monotonic() < deadline:
        try:
            text = process.read(4096)
        except socket.timeout:
            continue
        except EOFError as error:
            tail = bytes(raw[-512:]).decode("utf-8", "replace")
            raise RuntimeError(f"debugger exited before returning a prompt; tail={tail!r}") from error
        raw.extend(text.encode("utf-8"))
        if raw.endswith(b"> "):
            return bytes(raw[start:])
    raise TimeoutError("timed out waiting for native debugger prompt")


def plain_text(data: bytes) -> str:
    return re.sub(rb"\x1b\[[0-?]*[ -/]*[@-~]", b"", data).decode("utf-8", "replace").lower()


def run_command(process, raw: bytearray, command: str, deadline: float) -> str:
    process.write(command + "\r\n")
    response = plain_text(read_until_prompt(process, raw, deadline))
    errors = ("error", "unknown command", "invalid", " is not ", "failed")
    if any(marker in response for marker in errors):
        raise RuntimeError(f"debugger rejected {command!r}: {response!r}")
    return response


def pad_value(response: str) -> int:
    match = re.search(r"io:pads\[0\]:\s*([0-9a-f]+)", response)
    if not match:
        raise RuntimeError(f"controller state missing from response: {response!r}")
    return int(match.group(1), 16)


def main() -> int:
    RUNTIME.mkdir(parents=True, exist_ok=True)
    RECEIPT.write_text(
        json.dumps({"schema_version": 1, "status": "INVALIDATED_PENDING_QUALIFICATION"}, indent=2) + "\n",
        encoding="utf-8",
        newline="\n",
    )
    RAW_TRANSCRIPT.unlink(missing_ok=True)
    VECTORS.unlink(missing_ok=True)
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    require_hash(ROOT / lock["source"]["archive"], lock["source"]["sha256"])
    require_hash(ROOT / lock["patch"]["path"], lock["patch"]["sha256"])
    require_hash(ROOT / lock["conpty"]["wheel"], lock["conpty"]["wheel_sha256"])
    core = APP / "blastem-headless-core.exe"
    launcher = APP / "blastem-headless.exe"
    require_hash(core, lock["build"]["core_sha256"])
    require_hash(launcher, lock["build"]["launcher_sha256"])
    require_hash(APP / "SDL2.dll", lock["sdl2"]["runtime_dll_sha256"])
    require_hash(
        ROOT / lock["build"]["launcher_source"],
        lock["build"]["launcher_source_sha256"],
    )
    if not CUE.is_file() or not STATIC_RECEIPT.is_file() or not BUILD_PROVENANCE.is_file():
        raise RuntimeError("fresh static rebuilt disc/receipt is missing")
    require_hash(ISO, "ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2")
    static_receipt = json.loads(STATIC_RECEIPT.read_text(encoding="utf-8"))
    if not static_receipt.get("status", "").startswith("STATIC WHOLE-DISC GATE VERIFIED"):
        raise RuntimeError("static gate receipt is not verified")
    cue_entries = [item for item in static_receipt.get("companions", []) if item.get("name") == CUE.name]
    if len(cue_entries) != 1 or sha256(CUE) != cue_entries[0].get("sha256"):
        raise RuntimeError("canonical-named rebuilt CUE differs from static gate")
    provenance = json.loads(BUILD_PROVENANCE.read_text(encoding="utf-8"))
    if provenance.get("modified_source_sha256") != lock["patch"]["modified_source_sha256"]:
        raise RuntimeError("build provenance does not bind the reviewed patched sources")
    if provenance.get("generated_source_sha256") != lock["build"]["generated_source_sha256"]:
        raise RuntimeError("build provenance does not bind the reviewed generated sources")
    expected_outputs = {
        "core_sha256": sha256(core),
        "launcher_sha256": sha256(launcher),
        "sdl2_sha256": sha256(APP / "SDL2.dll"),
        "config_sha256": sha256(APP / "blastem.cfg"),
    }
    if any(provenance.get("outputs", {}).get(key) != value for key, value in expected_outputs.items()):
        raise RuntimeError("actual tool files differ from their build provenance")

    local = json.loads((ROOT / "config" / "local.paths.json").read_text(encoding="utf-8"))
    bios = Path(local["japanese_bios"]).resolve()
    require_hash(bios, "923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f")
    forbidden_overrides = ("SDL_VIDEODRIVER", "SDL_AUDIODRIVER", "BLASTEM_HOME")
    present = [name for name in forbidden_overrides if os.environ.get(name)]
    if present:
        raise RuntimeError(f"profile/renderer override environment is not allowed: {present}")
    config_text = (APP / "blastem.cfg").read_text(encoding="utf-8")
    config_markers = (
        "config_in_exe_dir on",
        "default_region J",
        "force_region on",
        f"scd_bios_jp {bios.as_posix()}",
    )
    if any(marker not in config_text for marker in config_markers):
        raise RuntimeError("portable runtime config is missing a required profile/BIOS guard")

    dependency = ROOT / lock["conpty"]["installed_path"]
    sys.path.insert(0, str(dependency))
    from winpty import PtyProcess  # type: ignore[import-not-found]

    raw = bytearray()
    command = [str(launcher), "-b", "36000", "-d", "-r", "J", str(CUE)]
    process = PtyProcess.spawn(command, cwd=str(APP), dimensions=(40, 160))
    process.fileobj.settimeout(0.25)
    deadline = time.monotonic() + 60
    try:
        read_until_prompt(process, raw, deadline)
        run_command(process, raw, "p/x pc a7 sr [0] [4]", deadline)
        vector_path = VECTORS.as_posix()
        run_command(process, raw, f'save/l "{vector_path}" [0] 2', deadline)
        pad_before = pad_value(run_command(process, raw, "p/x io:pads[0]", deadline))
        run_command(process, raw, "frames 1", deadline)
        run_command(process, raw, 'binddown "gamepads.1.start"', deadline)
        pad_down = pad_value(run_command(process, raw, "p/x io:pads[0]", deadline))
        run_command(process, raw, "frames 2", deadline)
        run_command(process, raw, 'bindup "gamepads.1.start"', deadline)
        pad_up = pad_value(run_command(process, raw, "p/x io:pads[0]", deadline))
        run_command(process, raw, "frames 1", deadline)
        process.write("quit\r\n")
        while time.monotonic() < deadline:
            try:
                raw.extend(process.read(4096).encode("utf-8"))
            except socket.timeout:
                if not process.isalive():
                    break
            except EOFError:
                break
        if process.isalive():
            raise TimeoutError("headless debugger did not exit after quit")
        status = process.exitstatus
    finally:
        # Preserve the exact stream even when qualification fails, so launch
        # and parser errors remain reviewable rather than becoming anecdotes.
        RAW_TRANSCRIPT.write_bytes(raw)
        if process.isalive():
            process.close(force=True)

    plain = plain_text(raw)
    required_text = ("426:", "pc: 426", "a7: fffffd00", "sr: 2700", "4c6:")
    if status != 0 or any(marker not in plain for marker in required_text):
        raise RuntimeError(f"unexpected debugger transcript or exit status {status}")
    expected_vectors = bytes.fromhex("00fdffff26040000")
    if VECTORS.read_bytes() != expected_vectors:
        raise RuntimeError("saved BIOS reset vectors differ")
    # debug_iopad_get maps Start from input[0] bit 0x20 into aggregate bit 0x80.
    start_mask = 0x80
    if pad_before & start_mask or not (pad_down & start_mask) or pad_up & start_mask:
        raise RuntimeError(
            f"Start state did not transition released/pressed/released: "
            f"{pad_before:#x}/{pad_down:#x}/{pad_up:#x}"
        )

    receipt = {
        "schema_version": 1,
        "status": "HEADLESS_NATIVE_CONTROL_VERIFIED",
        "scope": "tool/control transport only; not game boot or pilot execution",
        "command": command,
        "hashes": {
            "source_archive": lock["source"]["sha256"],
            "patch": lock["patch"]["sha256"],
            "build_recipe": sha256(ROOT / "tools" / "build_headless_blastem.py"),
            "qualification_recipe": sha256(Path(__file__)),
            "headless_lock": sha256(LOCK_PATH),
            "build_provenance": sha256(BUILD_PROVENANCE),
            "launcher_source": lock["build"]["launcher_source_sha256"],
            "core": lock["build"]["core_sha256"],
            "launcher": lock["build"]["launcher_sha256"],
            "config": sha256(APP / "blastem.cfg"),
            "bios": sha256(bios),
            "cue": sha256(CUE),
            "rebuilt_iso": sha256(ISO),
            "sdl2": sha256(APP / "SDL2.dll"),
            "static_gate_receipt": sha256(STATIC_RECEIPT),
            "conpty_wheel": lock["conpty"]["wheel_sha256"],
            "raw_transcript": sha256(RAW_TRANSCRIPT),
            "vectors": sha256(VECTORS),
        },
        "observed": {
            "initial_pc": "0x00000426",
            "initial_a7": "0xFFFFFD00",
            "initial_sr": "0x2700",
            "frame_commands": [1, 2, 1],
            "controller_commands": ["binddown gamepads.1.start", "bindup gamepads.1.start"],
            "controller_start_states": {
                "before": pad_before,
                "down": pad_down,
                "up": pad_up,
                "start_mask": start_mask,
            },
            "child_exit_code": status,
            "desktop_input_used": False,
            "emulated_state_writes_used": False,
        },
    }
    RECEIPT.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8", newline="\n")
    print("HEADLESS NATIVE CONTROL VERIFIED")
    print(f"core_sha256={lock['build']['core_sha256']}")
    print(f"launcher_sha256={lock['build']['launcher_sha256']}")
    print(f"transcript_sha256={receipt['hashes']['raw_transcript']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
