"""Prepare a project-local Japanese-region BlastEm debugger launch.

The default check mode never launches a window. ``--launch`` is intentionally
blocked until the ignored local path configuration names an existing BIOS.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import shutil
import subprocess
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[1]
LOCK = json.loads((REPO_ROOT / "config" / "tools.lock.json").read_text(encoding="utf-8"))
MANIFEST = json.loads((REPO_ROOT / "reference" / "manifest.json").read_text(encoding="utf-8"))
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
RUNTIME_ROOT = REPO_ROOT / "build" / "runtime"
REBUILT_DISC_ROOT = REPO_ROOT / "build" / "disc" / "static"
STATIC_RECEIPT = REBUILT_DISC_ROOT / "gate_receipt.json"
JAPANESE_BIOS_LENGTH = 131072
JAPANESE_BIOS_SHA256 = "923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def locked_path(key: str, hash_key: str) -> Path:
    path = REPO_ROOT / LOCK["blastem"][key]
    if not path.is_file() or sha256(path) != LOCK["blastem"][hash_key]:
        raise RuntimeError(f"BlastEm dependency is missing or differs from lock: {path}")
    return path


def validate_rebuilt_disc() -> Path:
    if not STATIC_RECEIPT.is_file():
        raise RuntimeError("static gate receipt is missing; run baseline gate --static")
    receipt = json.loads(STATIC_RECEIPT.read_text(encoding="utf-8"))
    if receipt.get("status") != "STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent":
        raise RuntimeError("static gate receipt is not a current pre-runtime receipt")
    for entry in MANIFEST["files"]:
        path = REBUILT_DISC_ROOT / entry["name"]
        if not path.is_file() or path.stat().st_size != entry["length"] or sha256(path) != entry["sha256"]:
            raise RuntimeError(f"rebuilt disc input differs from canonical static gate: {path}")
    cue_entry = next(entry for entry in MANIFEST["files"] if entry["role"] == "cue_sheet")
    return REBUILT_DISC_ROOT / cue_entry["name"]


def prepare_config(bios: Path | None) -> tuple[Path, Path, list[str]]:
    source_executable = locked_path("executable_path", "executable_sha256")
    source_sdl = locked_path("sdl_path", "sdl_sha256")
    default_config = locked_path("default_config_path", "default_config_sha256")
    debug_source = locked_path("debug_source_path", "debug_source_sha256")
    debug_text = debug_source.read_text(encoding="utf-8")
    if '.usage = "subcpu [COMMAND]"' not in debug_text or '.usage = "maincpu [COMMAND]"' not in debug_text:
        raise RuntimeError("pinned source does not expose both Sega CD debugger contexts")

    text = default_config.read_text(encoding="utf-8")
    text = text.replace("ui {", "ui {\n\tconfig_in_exe_dir on", 1)
    text = text.replace("\tscreenshot_path $HOME", "\tscreenshot_path $EXEDIR/output", 1)
    text = text.replace("\tvgm_path $HOME", "\tvgm_path $EXEDIR/output", 1)
    text = text.replace("\tsave_path $USERDATA/blastem/$ROMNAME", "\tsave_path $EXEDIR/saves/$ROMNAME", 1)
    text = text.replace("\tdefault_region U", "\tdefault_region J", 1)
    text = text.replace("\tforce_region off", "\tforce_region on", 1)
    bios_value = bios.as_posix() if bios else "__JAPANESE_BIOS_NOT_CONFIGURED__"
    marker = "\tforce_region on"
    text = text.replace(marker, marker + f"\n\tscd_bios_jp {bios_value}", 1)
    # Run a byte-identical executable copy in an ignored portable directory.
    # This lets BlastEm's $EXEDIR paths keep configuration, saves, screenshots,
    # and recordings out of both the reference tree and the user's profile.
    runtime_app = RUNTIME_ROOT / "blastem"
    shutil.copytree(source_executable.parent, runtime_app, dirs_exist_ok=True)
    executable = runtime_app / "blastem.exe"
    sdl = runtime_app / "SDL2.dll"
    if sha256(executable) != LOCK["blastem"]["executable_sha256"] or sha256(sdl) != LOCK["blastem"]["sdl_sha256"]:
        raise RuntimeError("runtime BlastEm copy differs from the pinned package")
    config_path = runtime_app / "blastem.cfg"
    config_path.write_text(text, encoding="utf-8", newline="\n")

    cue = validate_rebuilt_disc()
    command = [str(executable), "-r", "J", "-d", str(cue)]
    return executable, config_path, command


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--launch", action="store_true", help="launch the visible debugger after all checks")
    args = parser.parse_args()
    local = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    bios_value = local.get("japanese_bios")
    bios = Path(bios_value).resolve() if bios_value else None
    if bios is not None and not bios.is_file():
        raise FileNotFoundError(f"configured Japanese BIOS does not exist: {bios}")
    if bios is not None and (bios.stat().st_size != JAPANESE_BIOS_LENGTH or sha256(bios) != JAPANESE_BIOS_SHA256):
        raise RuntimeError("configured Japanese BIOS length/hash differs from the validated input")
    if args.launch:
        # A launch is permitted only after regenerating current static evidence
        # from the canonical inputs and fresh authored pilot build.
        from .baseline import verify
        from .reintegrate import run_static_gate

        verify()
        run_static_gate()
    executable, config_path, command = prepare_config(bios)
    print(f"BLASTEM CONFIG READY: {config_path}")
    print("REGION: Japanese forced; debugger starts in main 68000 context; 'subcpu [COMMAND]' is available")
    print("DISC: rebuilt static CUE (never the canonical reference CUE)")
    print("COMMAND: " + subprocess.list2cmdline(command))
    if not args.launch:
        print(f"BIOS: {'configured, SHA-256 ' + sha256(bios) if bios else 'missing; launch remains blocked'}")
        return 0
    if bios is None:
        print("LAUNCH BLOCKED: set japanese_bios in ignored config/local.paths.json")
        return 2
    profile_config = Path(os.environ.get("LOCALAPPDATA", "")) / "blastem" / "blastem.cfg"
    if profile_config.is_file():
        print(f"LAUNCH BLOCKED: profile config would override portable config: {profile_config}")
        return 2
    environment = os.environ.copy()
    return subprocess.run(command, cwd=executable.parent, env=environment, check=False).returncode


if __name__ == "__main__":
    raise SystemExit(main())
