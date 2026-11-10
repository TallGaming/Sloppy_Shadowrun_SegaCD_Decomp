"""Build and verify the separately identified true-headless BlastEm tool.

This never edits the pinned source tree or official binary.  It extracts the
locked source into ignored build space, applies the reviewed patch, and uses
only project-local native Windows prerequisites.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import platform
import shutil
import struct
import subprocess
import sys
import tarfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
LOCK_PATH = ROOT / "config" / "headless_blastem.lock.json"
TOOLS_LOCK_PATH = ROOT / "config" / "tools.lock.json"
BUILD_ROOT = ROOT / "build" / "headless-tool-build"
APP_ROOT = ROOT / "build" / "runtime" / "headless-blastem" / "app"
BUILD_PROVENANCE = APP_ROOT.parent / "build-provenance.json"
QUALIFICATION_RECEIPT = APP_ROOT.parent / "qualification-receipt.json"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def checked(path_value: str, expected: str) -> Path:
    path = ROOT / path_value
    if not path.is_file() or sha256(path) != expected:
        raise RuntimeError(f"locked input is missing or differs: {path}")
    return path


def pe_subsystem(path: Path) -> int:
    data = path.read_bytes()
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if data[pe : pe + 4] != b"PE\0\0":
        raise RuntimeError(f"not a PE image: {path}")
    optional = pe + 24
    if struct.unpack_from("<H", data, optional)[0] != 0x20B:
        raise RuntimeError(f"derived tool is not PE32+ x64: {path}")
    return struct.unpack_from("<H", data, optional + 68)[0]


def validate_inputs(lock: dict) -> dict[str, Path]:
    return {
        "source": checked(lock["source"]["archive"], lock["source"]["sha256"]),
        "patch": checked(lock["patch"]["path"], lock["patch"]["sha256"]),
        "toolchain_archive": checked(
            lock["toolchain"]["archive"], lock["toolchain"]["archive_sha256"]
        ),
        "gcc": checked(lock["toolchain"]["gcc"], lock["toolchain"]["gcc_sha256"]),
        "make": checked(lock["toolchain"]["make"], lock["toolchain"]["make_sha256"]),
        "patch_tool": checked(
            lock["toolchain"]["patch"], lock["toolchain"]["patch_sha256"]
        ),
        "sdl_archive": checked(lock["sdl2"]["archive"], lock["sdl2"]["archive_sha256"]),
        "sdl_lib": checked(
            lock["sdl2"]["import_library"], lock["sdl2"]["import_library_sha256"]
        ),
        "sdl_dll": checked(lock["sdl2"]["runtime_dll"], lock["sdl2"]["runtime_dll_sha256"]),
        "glew_archive": checked(lock["glew"]["archive"], lock["glew"]["archive_sha256"]),
        "glew_lib": checked(
            lock["glew"]["static_library"], lock["glew"]["static_library_sha256"]
        ),
        "conpty_wheel": checked(
            lock["conpty"]["wheel"], lock["conpty"]["wheel_sha256"]
        ),
        "launcher_source": checked(
            lock["build"]["launcher_source"], lock["build"]["launcher_source_sha256"]
        ),
    }


def safe_recreate(path: Path) -> None:
    resolved = path.resolve()
    build = (ROOT / "build").resolve()
    if build not in resolved.parents:
        raise RuntimeError(f"refusing cleanup outside build/: {resolved}")
    if resolved.exists():
        shutil.rmtree(resolved)
    resolved.mkdir(parents=True)


def generate_cpu(source: Path, stem: str) -> None:
    output = source / f"{stem}.c"
    # cpu_dsl.py uses set iteration while emitting instruction cases.  Pin the
    # Python hash seed so clean builds have the same source/order and PE bytes.
    generator_env = os.environ.copy()
    generator_env["PYTHONHASHSEED"] = "0"
    with output.open("wb") as stream:
        subprocess.run(
            [sys.executable, str(source / "cpu_dsl.py"), "-d", "call", f"{stem}.cpu"],
            cwd=source,
            stdout=stream,
            env=generator_env,
            check=True,
        )
    if not output.stat().st_size or not (source / f"{stem}.h").is_file():
        raise RuntimeError(f"CPU generator did not produce complete {stem} files")


def verify_source_hashes(source: Path, expected: dict[str, str], label: str) -> None:
    for name, digest in expected.items():
        path = source / name
        if not path.is_file() or sha256(path) != digest:
            raise RuntimeError(f"{label} source differs: {path}")


def portable_config(default: Path, bios: Path) -> str:
    text = default.read_text(encoding="utf-8")
    replacements = {
        "ui {": "ui {\n\tconfig_in_exe_dir on",
        "\tscreenshot_path $HOME": "\tscreenshot_path $EXEDIR/output",
        "\tvgm_path $HOME": "\tvgm_path $EXEDIR/output",
        "\tsave_path $USERDATA/blastem/$ROMNAME": "\tsave_path $EXEDIR/saves/$ROMNAME",
        "\tdefault_region U": "\tdefault_region J",
        "\tforce_region off": "\tforce_region on",
    }
    for old, new in replacements.items():
        if old not in text:
            raise RuntimeError(f"default config marker changed: {old}")
        text = text.replace(old, new, 1)
    text = text.replace("\tforce_region on", f"\tforce_region on\n\tscd_bios_jp {bios.as_posix()}", 1)
    return text


def build(lock: dict, inputs: dict[str, Path], resume_verified_source: bool = False) -> None:
    if platform.python_version() != lock["build"]["python_version"]:
        raise RuntimeError(
            f"Python version differs: {platform.python_version()} != "
            f"{lock['build']['python_version']}"
        )
    if lock["build"]["python_hash_seed"] != "0":
        raise RuntimeError("only the reviewed PYTHONHASHSEED=0 build is supported")
    BUILD_PROVENANCE.unlink(missing_ok=True)
    QUALIFICATION_RECEIPT.write_text(
        json.dumps({"schema_version": 1, "status": "INVALIDATED_BY_REBUILD"}, indent=2) + "\n",
        encoding="utf-8",
        newline="\n",
    )
    extract_root = BUILD_ROOT / "source"
    if not resume_verified_source:
        safe_recreate(BUILD_ROOT)
        extract_root.mkdir()
        with tarfile.open(inputs["source"], "r:gz") as archive:
            archive.extractall(extract_root, filter="data")
    source = extract_root / f"blastem-{lock['source']['revision']}"
    # The extracted source lives below the repository's ignored build tree.
    # `git apply` discovers the parent worktree and silently skips those ignored
    # paths, so use the pinned standalone patch utility against this cwd.
    if not resume_verified_source:
        subprocess.run(
            [str(inputs["patch_tool"]), "-N", "-p", "1", "-i", str(inputs["patch"])],
            cwd=source,
            check=True,
        )
    verify_source_hashes(
        source, lock["patch"]["modified_source_sha256"], "patched"
    )

    if not resume_verified_source:
        sdl_root = inputs["sdl_lib"].parents[1]
        glew_root = inputs["glew_lib"].parents[3]
        shutil.copytree(sdl_root, source / "sdl" / "x86_64-w64-mingw32")
        shutil.copytree(glew_root, source / "glew")
        generate_cpu(source, "upd78k2")
        generate_cpu(source, "sh2")
    verify_source_hashes(
        source, lock["build"]["generated_source_sha256"], "generated"
    )

    env = os.environ.copy()
    env["PATH"] = str(inputs["gcc"].parent) + os.pathsep + env.get("PATH", "")
    command = [
        str(inputs["make"]),
        "-j2",
        *lock["build"]["make_options"],
        f"CFLAGS={lock['build']['cflags']}",
        f"LDFLAGS={lock['build']['ldflags']}",
        "blastem.exe",
    ]
    subprocess.run(command, cwd=source, env=env, check=True)

    tools_lock = json.loads(TOOLS_LOCK_PATH.read_text(encoding="utf-8"))
    package = (ROOT / tools_lock["blastem"]["executable_path"]).parent
    safe_recreate(APP_ROOT)
    shutil.copytree(package, APP_ROOT, dirs_exist_ok=True)
    shutil.copy2(source / "blastem.exe", APP_ROOT / "blastem-headless-core.exe")
    subprocess.run(
        [
            str(inputs["gcc"]),
            "-O2",
            "-municode",
            "-mconsole",
            "-o",
            str(APP_ROOT / "blastem-headless.exe"),
            str(inputs["launcher_source"]),
        ],
        env=env,
        check=True,
    )
    local = json.loads((ROOT / "config" / "local.paths.json").read_text(encoding="utf-8"))
    bios = Path(local["japanese_bios"]).resolve()
    (APP_ROOT / "blastem.cfg").write_text(
        portable_config(package / "default.cfg", bios), encoding="utf-8", newline="\n"
    )
    (APP_ROOT / "output").mkdir(exist_ok=True)
    (APP_ROOT / "saves").mkdir(exist_ok=True)
    provenance = {
        "schema_version": 1,
        "status": "BUILT_CANDIDATE",
        "source_revision": lock["source"]["revision"],
        "source_archive_sha256": lock["source"]["sha256"],
        "patch_sha256": lock["patch"]["sha256"],
        "modified_source_sha256": lock["patch"]["modified_source_sha256"],
        "python_version": platform.python_version(),
        "python_hash_seed": "0",
        "generated_source_sha256": lock["build"]["generated_source_sha256"],
        "gcc_sha256": lock["toolchain"]["gcc_sha256"],
        "make_sha256": lock["toolchain"]["make_sha256"],
        "patch_tool_sha256": lock["toolchain"]["patch_sha256"],
        "cflags": lock["build"]["cflags"],
        "ldflags": lock["build"]["ldflags"],
        "build_recipe_sha256": sha256(Path(__file__)),
        "lock_sha256_at_build": sha256(LOCK_PATH),
        "outputs": {
            "core_length": (APP_ROOT / "blastem-headless-core.exe").stat().st_size,
            "core_sha256": sha256(APP_ROOT / "blastem-headless-core.exe"),
            "launcher_length": (APP_ROOT / "blastem-headless.exe").stat().st_size,
            "launcher_sha256": sha256(APP_ROOT / "blastem-headless.exe"),
            "sdl2_sha256": sha256(APP_ROOT / "SDL2.dll"),
            "config_sha256": sha256(APP_ROOT / "blastem.cfg"),
        },
    }
    BUILD_PROVENANCE.write_text(
        json.dumps(provenance, indent=2) + "\n", encoding="utf-8", newline="\n"
    )


def verify_outputs(lock: dict) -> None:
    expected = [
        ("blastem-headless-core.exe", lock["build"]["core_length"], lock["build"]["core_sha256"]),
        ("blastem-headless.exe", lock["build"]["launcher_length"], lock["build"]["launcher_sha256"]),
    ]
    for name, length, digest in expected:
        path = APP_ROOT / name
        if not path.is_file() or path.stat().st_size != length or sha256(path) != digest:
            raise RuntimeError(f"derived output differs from lock: {path}")
        if pe_subsystem(path) != lock["build"]["pe_subsystem"]:
            raise RuntimeError(f"derived output is not Windows CUI subsystem: {path}")
    print("HEADLESS BLASTEM TOOL VERIFIED")
    print(f"core_sha256={lock['build']['core_sha256']}")
    print(f"launcher_sha256={lock['build']['launcher_sha256']}")


def main() -> int:
    parser = argparse.ArgumentParser()
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--build", action="store_true", help="rebuild in ignored space before verification")
    group.add_argument(
        "--resume-verified-source",
        action="store_true",
        help="resume after a pre-compile hash check stopped the same clean build",
    )
    args = parser.parse_args()
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    inputs = validate_inputs(lock)
    if args.build or args.resume_verified_source:
        build(lock, inputs, resume_verified_source=args.resume_verified_source)
    verify_outputs(lock)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
