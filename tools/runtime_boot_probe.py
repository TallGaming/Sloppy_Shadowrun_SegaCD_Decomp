"""Run a bounded normal boot to the first main-CPU overlay entry.

The probe starts from reset, places a read/control breakpoint at the shared
overlay entry, and continues normally.  It never writes emulated registers or
memory.  At the hit it reads the complete loaded overlay and compares it with
the canonical executable candidates from the inventory.
"""

from __future__ import annotations

import hashlib
import json
import os
import socket
import subprocess
from datetime import datetime, timezone
from pathlib import Path

from .baseline import verify
from .gdb_remote import BlastEmGDBClient
from .reintegrate import run_static_gate
from .run_blastem import (
    JAPANESE_BIOS_LENGTH,
    JAPANESE_BIOS_SHA256,
    LOCAL_PATHS,
    REPO_ROOT,
    RUNTIME_ROOT,
    prepare_config,
    sha256,
)


CAPTURE_ROOT = RUNTIME_ROOT / "boot-overlay"
METADATA = CAPTURE_ROOT / "checkpoint.json"
RAW_EXCHANGE = CAPTURE_ROOT / "rsp_exchange.log"
OVERLAY_DUMP = CAPTURE_ROOT / "loaded_ff0000.bin"
INVENTORY = REPO_ROOT / "reference" / "inventory.json"
OVERLAY_ADDRESS = 0xFF0000
OVERLAY_ENTRY = 0xFF002A
OVERLAY_LENGTH = 48384
BOOT_ENTRY = 0xFF0200
BOOT_DISC_OFFSET = 0x000200
BOOT_LENGTH = 0x600
GDB_HOST = "127.0.0.1"
GDB_PORT = 1234


def assert_port_free() -> None:
    """Fail before launch if another process already owns the fixed endpoint."""
    probe = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    try:
        if os.name == "nt":
            probe.setsockopt(socket.SOL_SOCKET, socket.SO_EXCLUSIVEADDRUSE, 1)
        probe.bind((GDB_HOST, GDB_PORT))
    except OSError as exc:
        raise RuntimeError(f"GDB endpoint {GDB_HOST}:{GDB_PORT} was not free before launch: {exc}") from exc
    finally:
        probe.close()


def file_state(root: Path) -> list[dict[str, object]]:
    if not root.exists():
        return []
    return [
        {"path": str(path.relative_to(root)), "length": path.stat().st_size, "sha256": sha256(path)}
        for path in sorted(root.rglob("*"))
        if path.is_file()
    ]


def candidate_hashes() -> dict[str, list[str]]:
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    candidates: dict[str, list[str]] = {}
    for entry in inventory["files"]:
        name = entry["filename"]
        if entry["length"] != OVERLAY_LENGTH:
            continue
        if name in {"SRUN_M.PRG", "SRUN_S.PRG"} or name.endswith(".P"):
            candidates.setdefault(entry["sha256"], []).append(name)
    return candidates


def main() -> int:
    local = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    bios_value = local.get("japanese_bios")
    if not bios_value:
        raise ValueError("Japanese BIOS is not configured")
    bios = Path(bios_value).resolve()
    if not bios.is_file() or bios.stat().st_size != JAPANESE_BIOS_LENGTH or sha256(bios) != JAPANESE_BIOS_SHA256:
        raise ValueError("Japanese BIOS differs from validated fingerprint")

    profile_config = Path(os.environ.get("LOCALAPPDATA", "")) / "blastem" / "blastem.cfg"
    if profile_config.is_file():
        raise ValueError(f"profile config would override isolated portable config: {profile_config}")

    verify()
    run_static_gate()
    executable, config_path, native_command = prepare_config(bios)
    cue = Path(native_command[-1])
    manifest = json.loads((REPO_ROOT / "reference" / "manifest.json").read_text(encoding="utf-8"))
    iso_entry = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    reference_iso = Path(local["reference_root"]) / iso_entry["name"]
    with reference_iso.open("rb") as stream:
        stream.seek(BOOT_DISC_OFFSET)
        canonical_boot = stream.read(BOOT_LENGTH)
    command = [str(executable), "-r", "J", "-D", str(cue)]
    save_root = executable.parent / "saves"
    saves_before = file_state(save_root)

    CAPTURE_ROOT.mkdir(parents=True, exist_ok=True)
    for path in (METADATA, RAW_EXCHANGE, OVERLAY_DUMP):
        path.unlink(missing_ok=True)
    assert_port_free()
    process = subprocess.Popen(command, cwd=executable.parent, env=os.environ.copy())
    client: BlastEmGDBClient | None = None
    try:
        client = BlastEmGDBClient.connect(GDB_HOST, GDB_PORT, RAW_EXCHANGE, timeout=10.0)
        if process.poll() is not None:
            raise RuntimeError("launched BlastEm exited before the GDB connection was established")
        initial_stop = client.command("?")
        initial_registers = client.read_registers()
        client.add_breakpoint(BOOT_ENTRY)
        client.sock.settimeout(30.0)
        try:
            boot_stop = client.continue_execution()
        except TimeoutError:
            metadata = {
                "status": "BOOT ENTRY NOT REACHED WITHIN 30 SECONDS; NORMAL INPUT/BOOT STATE UNRESOLVED",
                "captured_utc": datetime.now(timezone.utc).isoformat(),
                "command": command,
                "process_id": process.pid,
                "listener_ownership_evidence": {
                    "endpoint_free_before_launch": True,
                    "launched_child_live_after_connection": True,
                },
                "normal_inputs": [],
                "initial_save_state": saves_before,
                "initial_stop": initial_stop,
                "initial_registers": {
                    name: f"0x{value:08X}" for name, value in initial_registers.items()
                },
                "timed_out_breakpoint": f"0x{BOOT_ENTRY:06X}",
                "timeout_seconds": 30,
                "emulator_sha256": sha256(executable),
                "config_sha256": sha256(config_path),
                "bios_sha256": sha256(bios),
                "rebuilt_cue_sha256": sha256(cue),
                "control": {
                    "used": ["?", "g", "Z0", "c"],
                    "register_or_memory_writes": False,
                    "pc_changes": False,
                },
            }
            METADATA.write_text(
                json.dumps(metadata, indent=2, sort_keys=True) + "\n",
                encoding="utf-8",
                newline="\n",
            )
            print(f"BOOT CHECKPOINT BLOCKED: 0x{BOOT_ENTRY:06X} not reached within 30 seconds")
            return 2
        boot_registers = client.read_registers()
        loaded_boot = client.read_memory_large(BOOT_ENTRY, BOOT_LENGTH)
        if loaded_boot != canonical_boot:
            raise RuntimeError("memory at the boot entry differs from canonical ISO [0x200,0x800)")
        client.remove_breakpoint(BOOT_ENTRY)
        client.add_breakpoint(OVERLAY_ENTRY)
        client.sock.settimeout(30.0)
        overlay_timed_out = False
        try:
            stop_reason = client.continue_execution()
            hit_registers = client.read_registers()
            loaded = client.read_memory_large(OVERLAY_ADDRESS, OVERLAY_LENGTH)
            OVERLAY_DUMP.write_bytes(loaded)
            loaded_hash = hashlib.sha256(loaded).hexdigest()
            matches = candidate_hashes().get(loaded_hash, [])
        except TimeoutError:
            overlay_timed_out = True
            stop_reason = None
            hit_registers = None
            loaded_hash = None
            matches = []
        metadata = {
            "status": (
                "NORMAL BOOT REACHED SHARED OVERLAY ENTRY"
                if not overlay_timed_out
                else "NORMAL BOOT IP VERIFIED; SHARED OVERLAY ENTRY NOT REACHED WITHIN 30 SECONDS"
            ),
            "captured_utc": datetime.now(timezone.utc).isoformat(),
            "command": command,
            "process_id": process.pid,
            "listener_ownership_evidence": {
                "endpoint_free_before_launch": True,
                "launched_child_live_after_connection": True,
            },
            "normal_inputs": [],
            "initial_save_state": saves_before,
            "initial_stop": initial_stop,
            "initial_registers": {name: f"0x{value:08X}" for name, value in initial_registers.items()},
            "boot_program": {
                "breakpoint": f"0x{BOOT_ENTRY:06X}",
                "stop": boot_stop,
                "registers": {name: f"0x{value:08X}" for name, value in boot_registers.items()},
                "runtime_memory_range": "[0xFF0200,0xFF0800)",
                "canonical_iso_range": "[0x000200,0x000800)",
                "length": len(loaded_boot),
                "sha256": hashlib.sha256(loaded_boot).hexdigest(),
                "matches_canonical_iso": True,
            },
            "breakpoint": f"0x{OVERLAY_ENTRY:06X}",
            "breakpoint_stop": stop_reason,
            "hit_registers": (
                {name: f"0x{value:08X}" for name, value in hit_registers.items()}
                if hit_registers is not None
                else None
            ),
            "loaded_overlay": (
                {
                    "address": f"0x{OVERLAY_ADDRESS:06X}",
                    "length": OVERLAY_LENGTH,
                    "sha256": loaded_hash,
                    "canonical_matches": matches,
                    "path": str(OVERLAY_DUMP),
                }
                if loaded_hash is not None
                else None
            ),
            "emulator_sha256": sha256(executable),
            "config_sha256": sha256(config_path),
            "bios_sha256": sha256(bios),
            "rebuilt_cue_sha256": sha256(cue),
            "control": {
                "used": ["?", "g", "Z0", "c", "m", "k"],
                "register_or_memory_writes": False,
                "pc_changes": False,
            },
        }
        METADATA.write_text(json.dumps(metadata, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
        client.command("k", expect_reply=False)
        process.wait(timeout=10)
        if hit_registers is not None:
            print(
                "NORMAL BOOT OVERLAY CHECKPOINT "
                f"pc=0x{hit_registers['pc']:08X} stop={stop_reason} sha256={loaded_hash} matches={matches}"
            )
        else:
            print(
                "NORMAL BOOT CHECKPOINT "
                f"boot_pc=0x{boot_registers['pc']:08X} boot_sha256={hashlib.sha256(loaded_boot).hexdigest()} "
                "overlay_entry_timeout=30s"
            )
        return 0
    finally:
        if client is not None:
            client.close()
        if process.poll() is None:
            process.terminate()
            try:
                process.wait(timeout=5)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait(timeout=5)


if __name__ == "__main__":
    raise SystemExit(main())
