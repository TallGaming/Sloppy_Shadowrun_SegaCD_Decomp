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
from dataclasses import dataclass
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
LOCAL_PATHS = REPO_ROOT / "config" / "local.paths.json"
TOOLS_LOCK = REPO_ROOT / "config" / "tools.lock.json"
GX_LOCK = REPO_ROOT / "config" / "genesis_plus_gx.lock.json"
REQUIREMENTS = REPO_ROOT / "requirements.txt"
BIOS_LENGTH = 131072
PACKAGE_MODULES = {"capstone": "capstone", "pywinpty": "winpty"}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def load_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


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


def run_python_module(arguments: list[str], timeout: int) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, "-m", *arguments],
        cwd=REPO_ROOT,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=timeout,
    )


def tail(text: str, lines: int = 3) -> str:
    return " | ".join(text.strip().splitlines()[-lines:]) or "no output"


class Report:
    def __init__(self) -> None:
        self.passed = 0
        self.warned = 0
        self.failed = 0

    @property
    def results(self) -> int:
        return self.passed + self.warned + self.failed

    def pass_(self, message: str) -> None:
        self.passed += 1
        print(f"PASS  {message}")

    def warn(self, message: str) -> None:
        self.warned += 1
        print(f"WARN  {message}")

    def fail(self, message: str) -> None:
        self.failed += 1
        print(f"FAIL  {message}")


@dataclass
class Context:
    report: Report
    config: dict | None = None


def installed_version(name: str) -> str:
    module_name = PACKAGE_MODULES.get(name, name.replace("-", "_"))
    try:
        module = importlib.import_module(module_name)
    except ImportError as exc:
        raise RuntimeError(
            f"{name} is not installed; run `python -m pip install -r requirements.txt`"
        ) from exc
    version = getattr(module, "__version__", None)
    if version is None:
        try:
            version = importlib.metadata.version(name)
        except importlib.metadata.PackageNotFoundError as exc:
            raise RuntimeError(
                f"{name} imports as {module_name} but has no installed version metadata"
            ) from exc
    return str(version)


def check_python(ctx: Context) -> None:
    version = sys.version_info
    text = sys.version.split()[0]
    if version < (3, 11):
        ctx.report.fail(f"Python {text}; 3.11 or newer is required")
    elif version[:2] != (3, 13) or version[2] != 14:
        ctx.report.warn(f"Python {text}; the pinned headless build requires 3.13.14")
    else:
        ctx.report.pass_(f"Python {text}")


def check_requirements(ctx: Context) -> None:
    if not REQUIREMENTS.is_file():
        ctx.report.fail("requirements.txt is missing")
        return
    pins: list[str] = []
    failures = 0
    for raw in REQUIREMENTS.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        match = re.fullmatch(r"([A-Za-z0-9_.-]+)==([^\s;]+)", line)
        if not match:
            ctx.report.fail(f"unpinned requirement: {line}")
            failures += 1
            continue
        name, expected = match.groups()
        try:
            actual = installed_version(name)
        except RuntimeError as exc:
            ctx.report.fail(str(exc))
            failures += 1
            continue
        if actual != expected:
            ctx.report.fail(f"{name} {actual}; requirements.txt pins {expected}")
            failures += 1
        else:
            pins.append(f"{name} {actual}")
    if failures:
        return
    if not pins:
        ctx.report.fail("requirements.txt declares no pinned packages")
        return
    ctx.report.pass_("pinned packages: " + ", ".join(pins))


def check_local_paths(ctx: Context) -> None:
    if not LOCAL_PATHS.is_file():
        ctx.report.fail("config/local.paths.json is missing; copy config/local.paths.example.json and set the paths")
        return
    try:
        config = load_json(LOCAL_PATHS)
    except (OSError, json.JSONDecodeError) as exc:
        ctx.report.fail(f"config/local.paths.json is unreadable: {exc}")
        return
    if not isinstance(config, dict):
        ctx.report.fail("config/local.paths.json must contain a JSON object")
        return
    ctx.config = config

    reference_root = config.get("reference_root")
    if not reference_root or not Path(reference_root).is_dir():
        ctx.report.fail(f"reference_root is not a directory: {reference_root}")
    else:
        ctx.report.pass_(f"reference root present: {Path(reference_root).name}")

    backup_root = config.get("backup_root")
    if not backup_root or not Path(backup_root).is_dir():
        ctx.report.warn(f"backup_root is not a directory: {backup_root}; create it before checkpointing")
    else:
        ctx.report.pass_(f"backup root present: {Path(backup_root).name}")


def check_bios(ctx: Context) -> None:
    if ctx.config is None:
        ctx.report.fail("BIOS check skipped: config/local.paths.json was not loaded")
        return
    value = ctx.config.get("japanese_bios")
    if not value:
        ctx.report.warn("Japanese BIOS not configured; static work is ready, runtime gates are not")
        return
    bios = Path(value)
    if not bios.is_file():
        ctx.report.warn("Japanese BIOS path is missing; static work is ready, runtime gates are not")
        return
    size = bios.stat().st_size
    if size != BIOS_LENGTH:
        ctx.report.fail(f"Japanese BIOS length is {size}; expected {BIOS_LENGTH}")
        return
    if sha256(bios) != load_json(GX_LOCK)["bios_sha256"]:
        ctx.report.fail("Japanese BIOS SHA-256 differs from the pinned value")
        return
    ctx.report.pass_("Japanese BIOS 131,072 bytes with pinned SHA-256")


def check_reference(ctx: Context) -> None:
    if ctx.config is None:
        ctx.report.fail("reference verification skipped: config/local.paths.json was not loaded")
        return
    from .baseline import verify

    output = io.StringIO()
    try:
        with contextlib.redirect_stdout(output):
            verify()
    except Exception as exc:
        detail = tail(output.getvalue(), 1)
        suffix = f" ({detail})" if detail != "no output" else ""
        ctx.report.fail(f"reference verification failed: {exc}{suffix}")
        return
    ctx.report.pass_("reference files, pilot map, and capstone decoder verified")


def check_pinned_tools(ctx: Context) -> None:
    lock = load_json(TOOLS_LOCK)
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
        ctx.report.fail(f"missing pinned tools: {', '.join(missing)}; run `python -m tools.bootstrap_tools`")
    if mismatched:
        ctx.report.fail(f"pinned tool hash mismatch: {', '.join(mismatched)}; run `python -m tools.bootstrap_tools`")
    if not missing and not mismatched:
        ctx.report.pass_(f"pinned tools verified: {len(entries)} files")


def check_git(ctx: Context) -> None:
    root = git("rev-parse", "--show-toplevel").stdout.strip()
    if Path(root).resolve() != REPO_ROOT.resolve():
        ctx.report.fail(f"Git root is {root}, expected {REPO_ROOT}")
        return
    head = git("rev-parse", "--short", "HEAD").stdout.strip()
    changes = git("status", "--porcelain").stdout.splitlines()
    if changes:
        preview = ", ".join(line[3:] for line in changes[:3])
        more = f" (+{len(changes) - 3} more)" if len(changes) > 3 else ""
        ctx.report.warn(f"{len(changes)} uncommitted path(s) at {head}: {preview}{more}")
    else:
        ctx.report.pass_(f"git tree clean at {head}")


def check_bundle(ctx: Context) -> None:
    if ctx.config is None:
        ctx.report.fail("bundle check skipped: config/local.paths.json was not loaded")
        return
    backup_root = ctx.config.get("backup_root")
    if not backup_root or not Path(backup_root).is_dir():
        ctx.report.warn("bundle check skipped: backup root is unavailable")
        return
    head = git("rev-parse", "HEAD").stdout.strip()
    bundles = sorted(
        Path(backup_root).glob("*.bundle"),
        key=lambda item: item.stat().st_mtime,
        reverse=True,
    )
    if not bundles:
        ctx.report.warn(f"no bundles in {Path(backup_root).name}; create one after the next verified commit")
        return
    for bundle in bundles:
        completed = git("bundle", "list-heads", str(bundle), check=False)
        if completed.returncode:
            continue
        heads = {line.split()[0] for line in completed.stdout.splitlines() if line.strip()}
        if head in heads:
            ctx.report.pass_(f"bundle contains HEAD: {bundle.name}")
            return
    ctx.report.warn(f"none of {len(bundles)} bundle(s) contains HEAD; create a new bundle after this commit")


def check_tests(ctx: Context) -> None:
    completed = run_python_module(["unittest", "discover", "-s", "tests", "-q"], timeout=300)
    if completed.returncode:
        ctx.report.fail(f"unit tests failed ({completed.returncode}): {tail(completed.stderr)}")
        return
    summary = next(
        (line.strip() for line in completed.stderr.splitlines() if line.startswith("Ran ")),
        "tests passed",
    )
    ctx.report.pass_(f"unit tests: {summary}")


def check_static_gate(ctx: Context) -> None:
    completed = run_python_module(["tools.baseline", "gate", "--static"], timeout=900)
    if completed.returncode:
        ctx.report.fail(f"static gate failed ({completed.returncode}): {tail(completed.stderr)}")
        return
    verified = next(
        (line.strip() for line in completed.stdout.splitlines() if "STATIC WHOLE-DISC GATE VERIFIED" in line),
        "static whole-disc gate verified",
    )
    ctx.report.pass_(verified)


CHECKS = (
    check_python,
    check_requirements,
    check_local_paths,
    check_bios,
    check_reference,
    check_pinned_tools,
    check_git,
    check_bundle,
)
FULL_CHECKS = (check_tests, check_static_gate)


def run_checks(ctx: Context, checks: list) -> None:
    """Run each check and reject one that raises or reports nothing."""
    for check in checks:
        before = ctx.report.results
        name = getattr(check, "__name__", "check")
        label = name.removeprefix("check_").replace("_", " ")
        try:
            check(ctx)
        except Exception as exc:  # keep the remaining checks running
            ctx.report.fail(f"{label}: {exc}")
        if ctx.report.results == before:
            ctx.report.fail(f"{label}: check produced no result")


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

    ctx = Context(Report())
    checks = list(CHECKS)
    if args.full:
        checks.extend(FULL_CHECKS)
    run_checks(ctx, checks)

    print()
    summary = f"{ctx.report.passed} passed, {ctx.report.warned} warned, {ctx.report.failed} failed"
    if ctx.report.failed:
        print(f"RESULT: NOT READY - {summary}")
        return 1
    print(f"RESULT: READY - {summary}")
    if ctx.report.warned:
        print("Warnings do not block static matching; resolve them before runtime or handoff work.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
