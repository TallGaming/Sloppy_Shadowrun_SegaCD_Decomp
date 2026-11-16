"""Boot naturally and prove the rebuilt SRUN_A pilot executes.

Only BlastEm's native debugger console and ordinary controller bindings are
used.  The script never exposes register, PC, load, or emulated-memory write
operations. BIOS initialization and the first normal Start pulse run before a
game-RAM breakpoint is installed. Execution then continues without periodic
debugger pauses under a fixed emulator frame budget. A breakpoint hit captures
and identifies the complete overlay before stepping any SRUN_A instruction.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import shutil
import socket
import sys
import time
from datetime import datetime
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
RUNTIME = ROOT / "build" / "runtime" / "headless-blastem"
APP = RUNTIME / "app"
CUE = ROOT / "build" / "disc" / "static" / "Shadowrun (1996)(Compile)(NTSC)(JP)[!].cue"
STATIC_RECEIPT = ROOT / "build" / "disc" / "static" / "gate_receipt.json"
LOCK_PATH = ROOT / "config" / "headless_blastem.lock.json"
INVENTORY_PATH = ROOT / "reference" / "inventory.json"
MANIFEST_PATH = ROOT / "reference" / "manifest.json"
OVERLAY_BASE = 0xFF0000
OVERLAY_ENTRY = 0xFF002A
CONTROLLER_DISPATCH = 0xFF0054
OVERLAY_LENGTH = 48_384
PILOT_START = 0x2A
PILOT_END = 0x308
PILOT_SHA256 = "b45216f1351a869f9cb97aa9d6e54b3307a75b989cd0f7d494977681e838a115"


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
    response = plain_text(wait_prompt(process, raw, timeout)).lower()
    errors = ("error", "unknown command", "invalid", " is not ", "failed")
    if any(marker in response for marker in errors):
        raise RuntimeError(f"debugger rejected {text!r}: {response!r}")
    return response


def continue_until_prompt_or_exit(process, raw: bytearray, timeout: float) -> str:
    """Continue without polling and report breakpoint, clean exit, or timeout."""
    process.write("continue\r\n")
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        try:
            text = process.read(4096)
        except socket.timeout:
            if not process.isalive():
                return "exit"
            continue
        except EOFError:
            return "exit"
        raw.extend(text.encode("utf-8"))
        if raw.endswith(b"> "):
            return "breakpoint"
    return "timeout"


def current_pc(process, raw: bytearray) -> int:
    response = command(process, raw, "p/x pc")
    match = re.search(r"pc:\s*([0-9a-f]+)", response)
    if not match:
        raise RuntimeError(f"PC missing from debugger response: {response!r}")
    return int(match.group(1), 16)


def parse_values(response: str) -> dict[str, int]:
    result = {}
    for line in response.splitlines():
        match = re.search(r"^\s*([^:]+):\s*([0-9a-fA-F]+)\s*$", line)
        if match:
            result[match.group(1).strip().lower()] = int(match.group(2), 16)
    return result


def file_manifest(root: Path) -> list[dict]:
    if not root.exists():
        return []
    result = []
    for path in sorted(item for item in root.rglob("*") if item.is_file()):
        result.append(
            {
                "path": path.relative_to(root).as_posix(),
                "length": path.stat().st_size,
                "sha256": sha256(path),
            }
        )
    return result


def canonical_overlays(reference_iso: Path) -> dict[str, bytes]:
    inventory = json.loads(INVENTORY_PATH.read_text(encoding="utf-8"))
    overlays = {}
    with reference_iso.open("rb") as stream:
        for entry in inventory["files"]:
            if not entry["filename"].upper().endswith(".P") or entry["length"] != OVERLAY_LENGTH:
                continue
            stream.seek(entry["offset"])
            data = stream.read(entry["length"])
            if len(data) != entry["length"] or hashlib.sha256(data).hexdigest() != entry["sha256"]:
                raise RuntimeError(f"canonical overlay extent differs: {entry['filename']}")
            overlays[entry["filename"]] = data
    if len(overlays) != 42 or "SRUN_A.P" not in overlays:
        raise RuntimeError("canonical overlay set is incomplete")
    return overlays


def capture_overlay_snapshot(
    process,
    raw: bytearray,
    run_root: Path,
    overlays: dict[str, bytes],
    label: str,
    snapshots: list[dict],
) -> list[str]:
    dump = run_root / f"overlay-{len(snapshots):02d}-{label}.bin"
    command(process, raw, f'save/b "{dump.as_posix()}" [$FF0000] {OVERLAY_LENGTH}')
    loaded = dump.read_bytes()
    if len(loaded) != OVERLAY_LENGTH:
        raise RuntimeError(f"short overlay snapshot at {label}: {len(loaded)}")
    matches = [name for name, data in overlays.items() if data == loaded]
    state_raw = command(process, raw, "p/x pc cycle sr [$A12000] [$A12002]")
    snapshots.append(
        {
            "label": label,
            "length": len(loaded),
            "sha256": hashlib.sha256(loaded).hexdigest(),
            "canonical_matches": matches,
            "main": parse_values(state_raw),
            "main_raw": state_raw.strip(),
        }
    )
    return matches


def capture_pilot_hit(
    process,
    raw: bytearray,
    run_root: Path,
    overlays: dict[str, bytes],
    breakpoint_target: int,
    hits: list[dict],
    steps: list[dict],
) -> bool:
    pc = current_pc(process, raw)
    if pc != breakpoint_target:
        return False
    dump = run_root / f"overlay-hit-{len(hits):02d}.bin"
    command(process, raw, f'save/b "{dump.as_posix()}" [$FF0000] {OVERLAY_LENGTH}')
    loaded = dump.read_bytes()
    matches = [name for name, data in overlays.items() if data == loaded]
    hits.append(
        {
            "index": len(hits),
            "pc": f"0x{pc:06X}",
            "length": len(loaded),
            "sha256": hashlib.sha256(loaded).hexdigest(),
            "canonical_matches": matches,
        }
    )
    if matches != ["SRUN_A.P"]:
        return False

    pilot = loaded[PILOT_START:PILOT_END]
    if hashlib.sha256(pilot).hexdigest() != PILOT_SHA256:
        raise RuntimeError("loaded SRUN_A pilot bytes differ")
    command(process, raw, "delete 0")
    for index in range(10):
        before = current_pc(process, raw)
        response = command(process, raw, "step")
        after = current_pc(process, raw)
        steps.append(
            {
                "index": index,
                "before_pc": f"0x{before:06X}",
                "after_pc": f"0x{after:06X}",
                "native_response": response.strip(),
            }
        )
    if not steps or steps[0]["before_pc"] != f"0x{breakpoint_target:06X}":
        raise RuntimeError("pilot step trace did not start at the installed authored breakpoint")
    return True


def launched_media_hashes(static: dict) -> dict[str, str]:
    expected = {
        static["iso"]["sha256"]: CUE.parent
        / "Shadowrun (1996)(Compile)(NTSC)(JP)(Track 1 of 3)[!].iso"
    }
    for item in static["companions"]:
        expected[item["sha256"]] = CUE.parent / item["name"]
    result = {}
    for digest, path in expected.items():
        require_hash(path, digest)
        result[path.name] = digest
    return result


def main() -> int:
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    launcher = APP / "blastem-headless.exe"
    core = APP / "blastem-headless-core.exe"
    require_hash(core, lock["build"]["core_sha256"])
    require_hash(launcher, lock["build"]["launcher_sha256"])
    require_hash(APP / "SDL2.dll", lock["sdl2"]["runtime_dll_sha256"])
    static = json.loads(STATIC_RECEIPT.read_text(encoding="utf-8"))
    if not static["status"].startswith("STATIC WHOLE-DISC GATE VERIFIED"):
        raise RuntimeError("static gate receipt is not verified")
    launched_media = launched_media_hashes(static)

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

    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    reference_root = Path(local["reference_root"]).resolve()
    iso_name = next(item["name"] for item in manifest["files"] if item["role"] == "track_1_data")
    reference_iso = reference_root / iso_name
    require_hash(reference_iso, "ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2")
    overlays = canonical_overlays(reference_iso)

    run_id = datetime.now().strftime("%Y%m%d-%H%M%S")
    run_root = RUNTIME / "pilot-proof" / run_id
    run_root.mkdir(parents=True)
    saves = APP / "saves"
    initial_saves = run_root / "initial-saves"
    if saves.exists():
        shutil.copytree(saves, initial_saves)
    initial_save_manifest = file_manifest(initial_saves)
    (run_root / "initial-saves.json").write_text(
        json.dumps(initial_save_manifest, indent=2) + "\n", encoding="utf-8", newline="\n"
    )

    dependency = ROOT / lock["conpty"]["installed_path"]
    sys.path.insert(0, str(dependency))
    from winpty import PtyProcess  # type: ignore[import-not-found]

    raw = bytearray()
    inputs: list[dict] = []
    hits: list[dict] = []
    steps: list[dict] = []
    frame_budget = 7200
    wall_timeout_seconds = 30.0
    command_line = [str(launcher), "-b", str(frame_budget), "-d", "-r", "J", str(CUE)]
    process = PtyProcess.spawn(command_line, cwd=str(APP), dimensions=(50, 180))
    process.fileobj.settimeout(0.25)
    success = False
    clean_exit = False
    continuous_outcome = "not_started"
    try:
        wait_prompt(process, raw)
        initial_pc = current_pc(process, raw)
        if initial_pc != 0x426:
            raise RuntimeError(f"unexpected BIOS reset PC: {initial_pc:#x}")
        # Deliberately allow BIOS initialization and the known first Start
        # pulse before touching game-RAM breakpoints.
        command(process, raw, "frames 300")
        binding = "gamepads.1.start"
        command(process, raw, f'binddown "{binding}"')
        inputs.append({"requested_frame": 300, "action": "down", "binding": binding})
        command(process, raw, "frames 6")
        command(process, raw, f'bindup "{binding}"')
        inputs.append({"requested_frame": 306, "action": "up", "binding": binding})

        breakpoint_target = OVERLAY_ENTRY
        breakpoint_response = command(process, raw, f"b ${breakpoint_target:X}")

        # Do not interrupt normal scheduling with periodic `frames` or read
        # commands. The launcher's frame budget is the emulated-time bound.
        while True:
            continuous_outcome = continue_until_prompt_or_exit(
                process, raw, wall_timeout_seconds
            )
            if continuous_outcome != "breakpoint":
                break
            if capture_pilot_hit(
                process,
                raw,
                run_root,
                overlays,
                breakpoint_target,
                hits,
                steps,
            ):
                success = True
                break

        if process.isalive():
            process.write("quit\r\n")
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
            try:
                process.write("quit\r\n")
                time.sleep(0.5)
            finally:
                if process.isalive():
                    process.close(force=True)

    final_save_manifest = file_manifest(saves)
    receipt = {
        "schema_version": 1,
        "status": "PILOT_RUNTIME_PROOF_READY" if success and clean_exit else "BOUNDED_BOOT_OBSTACLE",
        "scope": "runtime evidence for coordinator review; not full-gate acceptance",
        "command": command_line,
        "hashes": {
            "core": sha256(core),
            "launcher": sha256(launcher),
            "sdl2": sha256(APP / "SDL2.dll"),
            "config": sha256(config),
            "bios": sha256(bios),
            "cue": sha256(CUE),
            "static_receipt": sha256(STATIC_RECEIPT),
            "reference_iso": sha256(reference_iso),
            "console_raw": sha256(run_root / "console.raw"),
        },
        "launched_media": launched_media,
        "initial_pc": "0x00000426",
        "initial_saves": initial_save_manifest,
        "final_saves": final_save_manifest,
        "normal_inputs": inputs,
        "breakpoint": {
            "installed_after_requested_frame": 306,
            "target": f"0x{breakpoint_target:06X}",
            "native_response": breakpoint_response.strip(),
            "installed_before_bios_initialization": False,
        },
        "continuous_execution": {
            "outcome": continuous_outcome,
            "emulated_frame_budget": frame_budget,
            "wall_timeout_seconds": wall_timeout_seconds,
            "periodic_debugger_reads_after_continue": False,
        },
        "overlay_hits": hits,
        "pilot": {
            "file": "SRUN_A.P",
            "runtime_base": "0xFF0000",
            "entry": "0xFF002A",
            "controller_dispatch": "0xFF0054",
            "full_length": OVERLAY_LENGTH,
            "canonical_sha256": hashlib.sha256(overlays["SRUN_A.P"]).hexdigest(),
            "pilot_range": [PILOT_START, PILOT_END],
            "pilot_sha256": PILOT_SHA256,
            "steps": steps,
        },
        "clean_exit": clean_exit,
        "desktop_input_used": False,
        "emulated_pc_register_memory_writes_used": False,
        "debugger_sampling_limitation": "The fixed-budget continue path performs no periodic debugger reads; only actual breakpoint hits are inspected.",
    }
    (run_root / "receipt.json").write_text(
        json.dumps(receipt, indent=2) + "\n", encoding="utf-8", newline="\n"
    )
    (RUNTIME / "pilot-proof-latest.txt").write_text(
        run_root.relative_to(ROOT).as_posix() + "\n", encoding="utf-8", newline="\n"
    )
    print(receipt["status"])
    print(f"run={run_root}")
    print(f"overlay_hits={len(hits)} inputs={len(inputs)} steps={len(steps)}")
    return 0 if receipt["status"] == "PILOT_RUNTIME_PROOF_READY" else 2


if __name__ == "__main__":
    raise SystemExit(main())
