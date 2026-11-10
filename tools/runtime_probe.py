"""Launch the rebuilt disc under BlastEm GDB control and capture initial state."""

from __future__ import annotations

import json
import os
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
    RUNTIME_ROOT,
    prepare_config,
    sha256,
)


CAPTURE_ROOT = RUNTIME_ROOT / "gdb-control"
METADATA = CAPTURE_ROOT / "initial_state.json"
RAW_EXCHANGE = CAPTURE_ROOT / "rsp_exchange.log"


def main() -> int:
    local = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    bios_value = local.get("japanese_bios")
    if not bios_value:
        raise ValueError("Japanese BIOS is not configured")
    bios = Path(bios_value).resolve()
    if (
        not bios.is_file()
        or bios.stat().st_size != JAPANESE_BIOS_LENGTH
        or sha256(bios) != JAPANESE_BIOS_SHA256
    ):
        raise ValueError("Japanese BIOS differs from validated fingerprint")

    profile_config = Path(os.environ.get("LOCALAPPDATA", "")) / "blastem" / "blastem.cfg"
    if profile_config.is_file():
        raise ValueError(f"profile config would override isolated portable config: {profile_config}")

    verify()
    run_static_gate()
    executable, config_path, native_command = prepare_config(bios)
    cue = Path(native_command[-1])
    command = [str(executable), "-r", "J", "-D", str(cue)]
    CAPTURE_ROOT.mkdir(parents=True, exist_ok=True)
    RAW_EXCHANGE.unlink(missing_ok=True)
    METADATA.unlink(missing_ok=True)

    process = subprocess.Popen(command, cwd=executable.parent, env=os.environ.copy())
    client: BlastEmGDBClient | None = None
    try:
        client = BlastEmGDBClient.connect("127.0.0.1", 1234, RAW_EXCHANGE, timeout=10.0)
        supported = client.command("qSupported")
        stop_reason = client.command("?")
        registers = client.read_registers()
        vectors = client.read_memory(0, 64)
        metadata = {
            "status": "GDB CONTROL PATH VERIFIED; gameplay navigation/pilot proof not attempted",
            "captured_utc": datetime.now(timezone.utc).isoformat(),
            "command": command,
            "process_id": process.pid,
            "gdb_endpoint": "127.0.0.1:1234",
            "supported_response": supported,
            "stop_reason": stop_reason,
            "registers": {name: f"0x{value:08X}" for name, value in registers.items()},
            "memory_0_64_hex": vectors.hex(),
            "emulator_sha256": sha256(executable),
            "config_sha256": sha256(config_path),
            "bios": {"path": str(bios), "length": bios.stat().st_size, "sha256": sha256(bios)},
            "rebuilt_cue": {"path": str(cue), "sha256": sha256(cue)},
            "control_limits": {
                "used": ["qSupported", "?", "g", "m"],
                "available_read_control": ["p", "g", "m", "Z0/z0", "s", "c"],
                "memory_read_packet_max_bytes": 255,
                "not_used": ["P register writes", "M memory writes", "PC changes"],
            },
        }
        METADATA.write_text(json.dumps(metadata, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
        # The pinned stub implements kill as a clean emulator exit and sends no
        # response. It does not modify emulated registers or memory.
        client.command("k", expect_reply=False)
        process.wait(timeout=10)
        print(
            "GDB CONTROL VERIFIED "
            f"pc={metadata['registers']['pc']} stop={stop_reason} memory0_64={vectors.hex()}"
        )
        print(f"RAW EXCHANGE: {RAW_EXCHANGE}")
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
