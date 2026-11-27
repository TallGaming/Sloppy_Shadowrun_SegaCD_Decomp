"""Check that this checkout can run the matching workflow.

Default checks are local and fast. ``--full`` also runs the unit tests and the
static whole-disc gate, the two gates required before a verified commit.
"""

from __future__ import annotations

import argparse
import contextlib
import hashlib
import importlib
import importlib.metadata
import io
import json
import re
import subprocess
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
TOOLS_LOCK = REPO_ROOT / "config" / "tools.lock.json"
GX_LOCK = REPO_ROOT / "config" / "genesis_plus_gx.lock.json"
REQUIREMENTS = REPO_ROOT / "requirements.txt"
BIOS_LENGTH = 131072


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def git(*args: str, check: bool = True) -> subprocess.CompletedProcess[str]:
    completed = subprocess.run(
        ["git", "-C", str(REPO_ROOT), *args],
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=30,
    )
    if check and completed.returncode:
        raise RuntimeError(completed.stderr.strip() or f"git {' '.join(args)} failed")
    return completed


def tail(text: str, lines: int = 3) -> str:
    return " | ".join(text.strip().splitlines()[-lines:]) or "no output"


class Report:
    def __init__(self) -> None:
        self.passed = 0
        self.warned = 0
        self.failed = 0

    def pass_(self, message: str) -> None:
        self.passed += 1
        print(f"PASS  {message}")

    def warn(self, message: str) -> None:
        self.warned += 1
        print(f"WARN  {message}")

    def fail(self, message: str) -> None:
        self.failed += 1
        print(f"FAIL  {message}")


def check_python(report: Report) -> None:
    version = sys.version_info
    text = sys.version.split()[0]
    if version < (3, 11):
        report.fail(f"Python {text}; 3.11 or newer is required")
    elif version[:2] != (3, 13):
        report.warn(f"Python {text}; the pinned headless build requires 3.13.14")
    elif version[2] != 14:
        report.warn(f"Python {text}; the pinned headless build requires 3.13.14")
    else:
        report.pass_(f"Python {text}")


def check_requirements(report: Report) -> None:
    if not REQUIREMENTS.is_file():
        report.fail("requirements.txt is missing")
        return
    failures = 0
    pins: list[str] = []
    for raw in REQUIREMENTS.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        match = re.fullmatch(r"([A-Za-z0-9_.-]+)==([^\s;]+)", line)
        if not match:
            report.fail(f"unpinned requirement: {line}")
            failures += 1
            continue
        name, expected = match.groups()
        module_name = {"capstone": "capstone", "pywinpty": "winpty"}.get(name, name.replace("-", "_"))
        try:
            module = importlib.import_module(module_name)
        except ImportError:
            report.fail(f"{name} {expected} is not installed; run `python -m pip install -r requirements.txt`")
            failures += 1
            continue
        actual = getattr(module, "__version__", None) if name == "capstone" else None
        if actual is None:
            try:
                actual = importlib.metadata.version(name)
            except importlib.metadata.PackageNotFoundError:
                report.fail(f"{name} imports as {module_name} but has no installed version metadata")
                failures += 1
                continue
        if actual != expected:
            report.fail(f"{name} {actual}; requirements.txt pins {expected}")
            failures += 1
        else:
            pins.append(f"{name} {actual}")
    if not failures:
        report.pass_("pinned packages: " + ", ".join(pins))


def check_local_paths(report: Report) -> dict | None:
    if not LOCAL_PATHS.is_file():
        report.fail("config/local.paths.json is missing; copy config/local.paths.example.json and set the paths")
        return None
    try:
        config = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        report.fail(f"config/local.paths.json is unreadable: {exc}")
        return None

    reference_root = config.get("reference_root")
    if not reference_root or not Path(reference_root).is_dir():
        report.fail(f"reference_root is not a directory: {reference_root}")
    else:
        report.pass_(f"reference root present: {Path(reference_root).name}")

    backup_root = config.get("backup_root")
    if not backup_root or not Path(backup_root).is_dir():
        report.warn(f"backup_root is not a directory: {backup_root}; create it before checkpointing")
    else:
        report.pass_(f"backup root present: {Path(backup_root).name}")

    bios_value = config.get("japanese_bios")
    if not bios_value:
        report.warn("Japanese BIOS not configured; static work is ready, runtime gates are not")
    else:
        bios = Path(bios_value)
        if not bios.is_file():
            report.warn("Japanese BIOS path is missing; static work is ready, runtime gates are not")
        else:
            expected = json.loads(GX_LOCK.read_text(encoding="utf-8"))["bios_sha256"]
            if bios.stat().st_size != BIOS_LENGTH:
                report.fail(f"Japanese BIOS length is {bios.stat().st_size}; expected {BIOS_LENGTH}")
            elif sha256(bios) != expected:
                report.fail("Japanese BIOS SHA-256 differs from the pinned value")
            else:
                report.pass_("Japanese BIOS 131,072 bytes with pinned SHA-256")
    return config


def check_reference(report: Report) -> None:
    from .baseline import verify

    output = io.StringIO()
    try:
        with contextlib.redirect_stdout(output):
            verify()
    except Exception as exc:
        detail = tail(output.getvalue(), 1)
        suffix = f" ({detail})" if detail != "no output" else ""
        report.fail(f"reference verification failed: {exc}{suffix}")
        return
    report.pass_("reference files, pilot map, and capstone decoder verified")


def check_pinned_tools(report: Report) -> None:
    lock = json.loads(TOOLS_LOCK.read_text(encoding="utf-8"))
    entries = [
        ("vasm", lock["vasm"]["executable_path"], lock["vasm"]["executable_sha256"]),
        ("BlastEm", lock["blastem"]["executable_path"], lock["blastem"]["executable_sha256"]),
        ("BlastEm SDL2", lock["blastem"]["sdl_path"], lock["blastem"]["sdl_sha256"]),
        ("BlastEm default config", lock["blastem"]["default_config_path"], lock["blastem"]["default_config_sha256"]),
        ("scdtools", lock["scdtools"]["disassembler_path"], lock["scdtools"]["disassembler_sha256"]),
        ("Git Perl", lock["perl"]["path"], lock["perl"]["sha256"]),
    ]
    missing: list[str] = []
    mismatched: list[str] = []
    for label, path_text, expected in entries:
        path = Path(path_text)
        if not path.is_absolute():
            path = REPO_ROOT / path
        if not path.is_file():
            missing.append(label)
        elif sha256(path) != expected:
            mismatched.append(label)
    if missing:
        report.fail(f"missing pinned tools: {', '.join(missing)}; run `python -m tools.bootstrap_tools`")
    if mismatched:
        report.fail(f"pinned tool hash mismatch: {', '.join(mismatched)}; run `python -m tools.bootstrap_tools`")
    if not missing and not mismatched:
        report.pass_(f"pinned tools verified: {len(entries)} files")


def check_git(report: Report) -> None:
    root = git("rev-parse", "--show-toplevel").stdout.strip()
    if Path(root).resolve() != REPO_ROOT.resolve():
        report.fail(f"Git root is {root}, expected {REPO_ROOT}")
        return
    head = git("rev-parse", "--short", "HEAD").stdout.strip()
    changes = [line for line in git("status", "--porcelain").stdout.splitlines() if line.strip()]
    if changes:
        preview = ", ".join(line[3:] for line in changes[:3])
        more = f" (+{len(changes) - 3} more)" if len(changes) > 3 else ""
        report.warn(f"{len(changes)} uncommitted path(s) at {head}: {preview}{more}")
    else:
        report.pass_(f"git tree clean at {head}")


def check_bundle(report: Report) -> None:
    if not LOCAL_PATHS.is_file():
        return
    try:
        config = json.loads(LOCAL_PATHS.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return
    backup_root = config.get("backup_root")
    if not backup_root or not Path(backup_root).is_dir():
        return
    head = git("rev-parse", "HEAD").stdout.strip()
    bundles = sorted(Path(backup_root).glob("*.bundle"), key=lambda item: item.stat().st_mtime, reverse=True)
    if not bundles:
        report.warn(f"no bundles in {Path(backup_root).name}; create one after the next verified commit")
        return
    for bundle in bundles:
        completed = git("bundle", "list-heads", str(bundle), check=False)
        if completed.returncode:
            continue
        heads = {line.split()[0] for line in completed.stdout.splitlines() if line.strip()}
        if head in heads:
            report.pass_(f"bundle contains HEAD: {bundle.name}")
            return
    report.warn(f"none of {len(bundles)} bundle(s) contains HEAD; create a new bundle after this commit")


def check_tests(report: Report) -> None:
    completed = subprocess.run(
        [sys.executable, "-m", "unittest", "discover", "-s", "tests", "-q"],
        cwd=REPO_ROOT,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=300,
    )
    if completed.returncode:
        report.fail(f"unit tests failed ({completed.returncode}): {tail(completed.stderr)}")
        return
    summary = next(
        (line.strip() for line in completed.stderr.splitlines() if line.startswith("Ran ")),
        "tests passed",
    )
    report.pass_(f"unit tests: {summary}")


def check_static_gate(report: Report) -> None:
    completed = subprocess.run(
        [sys.executable, "-m", "tools.baseline", "gate", "--static"],
        cwd=REPO_ROOT,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=900,
    )
    if completed.returncode:
        report.fail(f"static gate failed ({completed.returncode}): {tail(completed.stderr)}")
        return
    verified = next(
        (line.strip() for line in completed.stdout.splitlines() if "STATIC WHOLE-DISC GATE VERIFIED" in line),
        "static whole-disc gate verified",
    )
    report.pass_(verified)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m tools.doctor",
        description="Check the local environment before matching or handoff work.",
    )
    parser.add_argument(
        "--full",
        action="store_true",
        help="also run the unit tests and the static whole-disc gate",
    )
    args = parser.parse_args(argv)

    print("Shadowrun environment doctor")
    print(f"  repo:   {REPO_ROOT}")
    print(f"  python: {sys.executable}")
    print()

    report = Report()
    checks = [
        ("python", check_python),
        ("requirements", check_requirements),
        ("local paths", check_local_paths),
        ("reference", check_reference),
        ("pinned tools", check_pinned_tools),
        ("git", check_git),
        ("bundle", check_bundle),
    ]
    if args.full:
        checks.extend([("unit tests", check_tests), ("static gate", check_static_gate)])

    for label, check in checks:
        try:
            check(report)
        except Exception as exc:  # keep the remaining checks running
            report.fail(f"{label}: {exc}")

    print()
    summary = f"{report.passed} passed, {report.warned} warned, {report.failed} failed"
    if report.failed:
        print(f"RESULT: NOT READY - {summary}")
        return 1
    print(f"RESULT: READY - {summary}")
    if report.warned:
        print("Warnings do not block static matching; resolve them before runtime or handoff work.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
