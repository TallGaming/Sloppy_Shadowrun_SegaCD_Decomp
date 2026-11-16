"""Read-only diagnosis of the Sega CD main/sub-CPU boot handshake.

This uses native debugger reads, bounded frame advance, one recorded ordinary
Start press/release, and debugger context selection. It does not expose
register, PC, or memory writes and does not attempt to bypass BIOS code.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import socket
import sys
import time
from datetime import datetime
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
RUNTIME = ROOT / "build" / "runtime" / "headless-blastem"
APP = RUNTIME / "app"
DISC = ROOT / "build" / "disc" / "static"
CUE = DISC / "Shadowrun (1996)(Compile)(NTSC)(JP)[!].cue"
STATIC_RECEIPT = DISC / "gate_receipt.json"
LOCK_PATH = ROOT / "config" / "headless_blastem.lock.json"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def require_hash(path: Path, expected: str) -> None:
    if not path.is_file() or sha256(path) != expected:
        raise RuntimeError(f"missing or changed input: {path}")


def plain_text(data: bytes) -> str:
    return re.sub(rb"\x1b\[[0-?]*[ -/]*[@-~]", b"", data).decode("utf-8", "replace")


def wait_prompt(process, raw: bytearray, timeout: float = 30.0) -> bytes:
    start = len(raw)
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        try:
            text = process.read(4096)
        except socket.timeout:
            continue
        except EOFError as error:
            tail = plain_text(bytes(raw[-1024:]))
            raise RuntimeError(f"debugger exited before prompt; tail={tail!r}") from error
        raw.extend(text.encode("utf-8"))
        if raw.endswith(b"> "):
            return bytes(raw[start:])
    raise TimeoutError("timed out waiting for native debugger prompt")


def command(process, raw: bytearray, text: str, timeout: float = 30.0) -> str:
    process.write(text + "\r\n")
    response = plain_text(wait_prompt(process, raw, timeout))
    lowered = response.lower()
    errors = ("error", "unknown command", "invalid", " is not ", "failed")
    if any(marker in lowered for marker in errors):
        raise RuntimeError(f"debugger rejected {text!r}: {response!r}")
    return response


def parse_values(response: str) -> dict[str, int]:
    result = {}
    for line in response.splitlines():
        match = re.search(r"^\s*([^:]+):\s*([0-9a-fA-F]+)\s*$", line)
        if match:
            result[match.group(1).strip().lower()] = int(match.group(2), 16)
    return result


def media_hashes(static: dict) -> dict[str, str]:
    expected = {static["iso"]["sha256"]: DISC / "Shadowrun (1996)(Compile)(NTSC)(JP)(Track 1 of 3)[!].iso"}
    for item in static["companions"]:
        expected[item["sha256"]] = DISC / item["name"]
    result = {}
    for digest, path in expected.items():
        require_hash(path, digest)
        result[path.name] = digest
    return result


def sample(process, raw: bytearray, label: str) -> dict:
    main_response = command(process, raw, "p/x pc cycle sr [$A12000] [$A12002]")
    # The nested Sub-CPU root's `pc` is its last debugger-entry address and may
    # be stale. `cycle` and memory/register reads come directly from its live
    # context; a later context switch is used to establish an actual Sub PC.
    sub_response = command(
        process,
        raw,
        "subcpu p/x pc cycle sr ssp [$0] [$4] [$8] [$C] [$FF8000] [$FF8002]",
    )
    return {
        "label": label,
        "main": parse_values(main_response),
        "sub_nested": parse_values(sub_response),
        "sub_nested_pc_caveat": "root address may be stale until Sub-CPU debugger entry",
        "main_raw": main_response.strip(),
        "sub_raw": sub_response.strip(),
    }


def main() -> int:
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    launcher = APP / "blastem-headless.exe"
    core = APP / "blastem-headless-core.exe"
    require_hash(core, lock["build"]["core_sha256"])
    require_hash(launcher, lock["build"]["launcher_sha256"])
    require_hash(APP / "SDL2.dll", lock["sdl2"]["runtime_dll_sha256"])
    static = json.loads(STATIC_RECEIPT.read_text(encoding="utf-8"))
    if not static["status"].startswith("STATIC WHOLE-DISC GATE VERIFIED"):
        raise RuntimeError("static gate is not verified")
    launched_media = media_hashes(static)

    forbidden = ("SDL_VIDEODRIVER", "SDL_AUDIODRIVER", "BLASTEM_HOME")
    present = [name for name in forbidden if os.environ.get(name)]
    if present:
        raise RuntimeError(f"profile/renderer override environment is not allowed: {present}")
    local = json.loads((ROOT / "config" / "local.paths.json").read_text(encoding="utf-8"))
    bios = Path(local["japanese_bios"]).resolve()
    require_hash(bios, "923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f")
    config = APP / "blastem.cfg"
    config_text = config.read_text(encoding="utf-8")
    markers = ("config_in_exe_dir on", "default_region J", "force_region on", f"scd_bios_jp {bios.as_posix()}")
    if any(marker not in config_text for marker in markers):
        raise RuntimeError("portable runtime profile/config guard differs")

    run_root = RUNTIME / "handshake-diagnosis" / datetime.now().strftime("%Y%m%d-%H%M%S")
    run_root.mkdir(parents=True)
    dependency = ROOT / lock["conpty"]["installed_path"]
    sys.path.insert(0, str(dependency))
    from winpty import PtyProcess  # type: ignore[import-not-found]

    raw = bytearray()
    samples = []
    actual_sub = None
    clean_exit = False
    command_line = [str(launcher), "-b", "2000", "-d", "-r", "J", str(CUE)]
    process = PtyProcess.spawn(command_line, cwd=str(APP), dimensions=(60, 190))
    process.fileobj.settimeout(0.25)
    try:
        wait_prompt(process, raw)
        samples.append(sample(process, raw, "reset_stop"))
        command(process, raw, "frames 300")
        samples.append(sample(process, raw, "after_300_frames_before_trigger"))
        # One known Start pulse reproduces the previously observed BIOS path;
        # unlike the earlier navigation attempt, no additional input is sent.
        command(process, raw, 'binddown "gamepads.1.start"')
        command(process, raw, "frames 6")
        command(process, raw, 'bindup "gamepads.1.start"')
        samples.append(sample(process, raw, "after_single_start_pulse"))
        elapsed = 306
        for count in (300, 60, 300):
            command(process, raw, f"frames {count}")
            elapsed += count
            samples.append(sample(process, raw, f"after_{elapsed}_frames"))
        command(process, raw, "disasm $3F5E")

        # Switch debugger context without writing emulated state. If the Sub
        # CPU is executing, its next synchronization point enters the debugger
        # and supplies a non-stale PC. If held/reset, this bounded wait expires.
        process.write("subcpu\r\n")
        try:
            switch_response = plain_text(wait_prompt(process, raw, 5.0))
            state_response = command(process, raw, "p/x pc cycle sr ssp [$0] [$4] [$FF8000] [$FF8002]")
            state = parse_values(state_response)
            disassembly = command(process, raw, f"disasm ${state['pc']:X}") if "pc" in state else ""
            actual_sub = {
                "entered": True,
                "switch_raw": switch_response.strip(),
                "state": state,
                "state_raw": state_response.strip(),
                "disassembly": disassembly.strip(),
            }
            process.write("maincpu\r\n")
            wait_prompt(process, raw, 5.0)
            process.write("quit\r\n")
        except (TimeoutError, RuntimeError) as error:
            actual_sub = {
                "entered": False,
                "reason": "no Sub-CPU debugger entry within bounded wait",
                "detail": str(error),
            }

        deadline = time.monotonic() + 20
        while time.monotonic() < deadline:
            try:
                raw.extend(process.read(4096).encode("utf-8"))
            except socket.timeout:
                if not process.isalive():
                    break
            except EOFError:
                break
        clean_exit = not process.isalive() and process.exitstatus == 0
    finally:
        (run_root / "console.raw").write_bytes(raw)
        if process.isalive():
            process.close(force=True)

    segacd_source = ROOT / "build" / "headless-tool-build" / "source" / f"blastem-{lock['source']['revision']}" / "segacd.c"
    genesis_source = segacd_source.with_name("genesis.c")
    receipt = {
        "schema_version": 1,
        "status": "READ_ONLY_HANDSHAKE_DIAGNOSIS",
        "command": command_line,
        "hashes": {
            "core": sha256(core),
            "launcher": sha256(launcher),
            "sdl2": sha256(APP / "SDL2.dll"),
            "config": sha256(config),
            "bios": sha256(bios),
            "static_receipt": sha256(STATIC_RECEIPT),
            "console_raw": sha256(run_root / "console.raw"),
            "segacd_source": sha256(segacd_source),
            "genesis_source": sha256(genesis_source),
        },
        "launched_media": launched_media,
        "samples": samples,
        "actual_subcpu_debugger_entry": actual_sub,
        "source_interpretation": {
            "main_control": "A12000 word: low bit1=SBRQ, low bit0=SRES",
            "main_memory_mode": "A12002 word: low bit0=RET, bit1=DMNA, bit2=1M mode",
            "scheduler": "genesis sync_sound/sync_components call scd_run; scd_run executes Sub CPU only when main cannot access Program RAM",
            "patch_scope": "no segacd.c or genesis.c scheduling changes; guards are log/debug framebuffer/host-audio synchronization only",
        },
        "clean_exit": clean_exit,
        "emulated_state_writes_used": False,
        "controller_input_used": True,
        "controller_inputs": [
            {"binding": "gamepads.1.start", "action": "down", "at_requested_frame": 300},
            {"binding": "gamepads.1.start", "action": "up", "at_requested_frame": 306},
        ],
    }
    (run_root / "receipt.json").write_text(
        json.dumps(receipt, indent=2) + "\n", encoding="utf-8", newline="\n"
    )
    (RUNTIME / "handshake-diagnosis-latest.txt").write_text(
        run_root.relative_to(ROOT).as_posix() + "\n", encoding="utf-8", newline="\n"
    )
    print("READ-ONLY HANDSHAKE DIAGNOSIS CAPTURED")
    print(f"run={run_root}")
    print(f"samples={len(samples)} subcpu_entered={actual_sub['entered']} clean_exit={clean_exit}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
