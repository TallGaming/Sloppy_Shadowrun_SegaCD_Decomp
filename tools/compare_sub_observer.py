"""Bounded A/B/C test for native Sub-CPU debugger observer effects.

Each run uses the same verified media, saves, frame/input timing, and final
observations. The only reset-time variable is no observation, main gate I/O,
register-only Sub observation, or Sub gate I/O. No emulated PC, register, or
memory writes exist.
"""

from __future__ import annotations

import json
import os
import socket
import sys
import time
from datetime import datetime
from pathlib import Path

from tools.diagnose_cd_handshake import (
    APP,
    CUE,
    LOCK_PATH,
    ROOT,
    STATIC_RECEIPT,
    command,
    media_hashes,
    parse_values,
    require_hash,
    sha256,
    wait_prompt,
)


def file_manifest(root: Path) -> list[dict]:
    if not root.exists():
        return []
    return [
        {
            "path": path.relative_to(root).as_posix(),
            "length": path.stat().st_size,
            "sha256": sha256(path),
        }
        for path in sorted(item for item in root.rglob("*") if item.is_file())
    ]


def main_register_state(process, raw: bytearray) -> dict:
    response = command(process, raw, "p/x pc cycle sr")
    return {"values": parse_values(response), "raw": response.strip()}


def reset_observation(process, raw: bytearray, mode: str) -> dict | None:
    if mode == "none":
        return None
    text = {
        "main_io": "p/x [$A12000] [$A12002]",
        "sub_registers": "subcpu p/x cycle sr ssp",
        "sub_io": "subcpu p/x [$FF8000] [$FF8002]",
    }[mode]
    response = command(process, raw, text)
    return {"command": text, "values": parse_values(response), "raw": response.strip()}


def run_case(PtyProcess, launcher: Path, mode: str, run_root: Path) -> dict:
    raw = bytearray()
    command_line = [str(launcher), "-b", "1200", "-d", "-r", "J", str(CUE)]
    process = PtyProcess.spawn(command_line, cwd=str(APP), dimensions=(55, 190))
    process.fileobj.settimeout(0.25)
    clean_exit = False
    try:
        wait_prompt(process, raw)
        reset_registers = main_register_state(process, raw)
        reset_observer = reset_observation(process, raw, mode)
        command(process, raw, "frames 300")
        command(process, raw, 'binddown "gamepads.1.start"')
        command(process, raw, "frames 6")
        command(process, raw, 'bindup "gamepads.1.start"')
        command(process, raw, "frames 300")
        final_registers = main_register_state(process, raw)
        final_gate_response = command(process, raw, "p/x [$A12000] [$A12002]")
        final_gate = {"values": parse_values(final_gate_response), "raw": final_gate_response.strip()}
        process.write("quit\r\n")
        deadline = time.monotonic() + 15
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
        path = run_root / f"{mode}.console.raw"
        path.write_bytes(raw)
        if process.isalive():
            process.close(force=True)
    return {
        "mode": mode,
        "command": command_line,
        "reset_registers": reset_registers,
        "reset_observer": reset_observer,
        "final_registers_before_gate_read": final_registers,
        "final_gate_read": final_gate,
        "console_raw_sha256": sha256(run_root / f"{mode}.console.raw"),
        "clean_exit": clean_exit,
    }


def main() -> int:
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    launcher = APP / "blastem-headless.exe"
    core = APP / "blastem-headless-core.exe"
    sdl = APP / "SDL2.dll"
    require_hash(core, lock["build"]["core_sha256"])
    require_hash(launcher, lock["build"]["launcher_sha256"])
    require_hash(sdl, lock["sdl2"]["runtime_dll_sha256"])
    static = json.loads(STATIC_RECEIPT.read_text(encoding="utf-8"))
    if not static["status"].startswith("STATIC WHOLE-DISC GATE VERIFIED"):
        raise RuntimeError("static gate is not verified")
    launched_media = media_hashes(static)
    forbidden = ("SDL_VIDEODRIVER", "SDL_AUDIODRIVER", "BLASTEM_HOME")
    if present := [name for name in forbidden if os.environ.get(name)]:
        raise RuntimeError(f"profile/renderer override environment is not allowed: {present}")

    local = json.loads((ROOT / "config" / "local.paths.json").read_text(encoding="utf-8"))
    bios = Path(local["japanese_bios"]).resolve()
    require_hash(bios, "923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f")
    config = APP / "blastem.cfg"
    saves = APP / "saves"
    initial_saves = file_manifest(saves)

    dependency = ROOT / lock["conpty"]["installed_path"]
    sys.path.insert(0, str(dependency))
    from winpty import PtyProcess  # type: ignore[import-not-found]

    run_root = ROOT / "build" / "runtime" / "headless-blastem" / "observer-comparison" / datetime.now().strftime("%Y%m%d-%H%M%S")
    run_root.mkdir(parents=True)
    cases = []
    for mode in ("none", "main_io", "sub_registers", "sub_io"):
        before = file_manifest(saves)
        if before != initial_saves:
            raise RuntimeError(f"save inputs changed before {mode} case")
        case = run_case(PtyProcess, launcher, mode, run_root)
        case["saves_unchanged"] = file_manifest(saves) == initial_saves
        cases.append(case)

    receipt = {
        "schema_version": 1,
        "status": "SUB_OBSERVER_COMPARISON_CAPTURED",
        "hashes": {
            "core": sha256(core),
            "launcher": sha256(launcher),
            "sdl2": sha256(sdl),
            "config": sha256(config),
            "bios": sha256(bios),
            "static_receipt": sha256(STATIC_RECEIPT),
        },
        "launched_media": launched_media,
        "initial_saves": initial_saves,
        "input_timing": {"start_down_requested_frame": 300, "start_up_requested_frame": 306},
        "source_risk": {
            "main_gate_read16": "calls gen_update_refresh_free_access then scd_run",
            "sub_gate_read16": "subtracts four Sub clocks before refresh accounting",
            "cycle_zero_unsigned_wrap": "both subtract into uint32_t; reset-time I/O reads are emulated accesses with timing side effects",
        },
        "cases": cases,
        "emulated_pc_register_memory_writes_used": False,
    }
    (run_root / "receipt.json").write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8", newline="\n")
    print("SUB OBSERVER COMPARISON CAPTURED")
    print(f"run={run_root}")
    for case in cases:
        registers = case["final_registers_before_gate_read"]["values"]
        gate = case["final_gate_read"]["values"]
        print(case["mode"], hex(registers["pc"]), hex(registers["cycle"]), hex(gate["[$a12002]"]), case["clean_exit"], case["saves_unchanged"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
