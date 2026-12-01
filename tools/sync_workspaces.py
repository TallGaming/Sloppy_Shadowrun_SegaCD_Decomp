"""Atomically sync the canonical source, inventory, and docs to the shared checkout.

Only ``src/``, ``docs/``, the root documentation index, and three named
generated/reference files are in scope. Queue state, append-only attempts,
local paths, Git metadata, builds, and extracts are deliberately outside the
sync set.
"""
from __future__ import annotations

import argparse
import hashlib
import os
import tempfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_DESTINATION = Path.home() / "Documents" / "Codex" / "ShadowrunAgentWorkspace"
MANAGED_DIRECTORIES = ("src", "docs")
MANAGED_FILES = (
    "agent.md",
    "reference/manifest.json",
    "reference/function_queue.json",
    "reference/function_census.json",
)
EXCLUDED = (
    "config/function_queue_attempts.jsonl",
    "config/function_queue_state.json",
    ".git/",
)
APPEND_ONLY_DOC_PREFIX = "docs/pre-park-"


def _sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _managed_source_files(source: Path) -> dict[Path, bytes]:
    files: dict[Path, bytes] = {}
    for directory in MANAGED_DIRECTORIES:
        base = source / directory
        if base.is_symlink():
            raise ValueError(f"refusing to sync a symlinked managed source directory: {base}")
        if not base.is_dir():
            raise FileNotFoundError(f"managed canonical directory is missing: {base}")
        for path in sorted(base.rglob("*")):
            if path.is_symlink():
                raise ValueError(f"refusing to sync a symlink in managed source: {path}")
            if path.is_file():
                files[path.relative_to(source)] = path.read_bytes()
    for relative in MANAGED_FILES:
        path = source / relative
        if not path.is_file() or path.is_symlink():
            raise FileNotFoundError(f"managed canonical file is missing or unsafe: {path}")
        files[Path(relative)] = path.read_bytes()
    return files


def _managed_destination_paths(destination: Path) -> set[Path]:
    paths: set[Path] = set()
    for directory in MANAGED_DIRECTORIES:
        base = destination / directory
        if base.is_symlink():
            raise ValueError(f"refusing to traverse a symlinked managed destination directory: {base}")
        if not base.exists():
            continue
        for path in base.rglob("*"):
            if path.is_symlink():
                raise ValueError(f"refusing to follow a symlink in managed destination: {path}")
            if path.is_file():
                paths.add(path.relative_to(destination))
    for relative in MANAGED_FILES:
        path = destination / relative
        if path.is_symlink():
            raise ValueError(f"refusing to inspect a symlinked managed destination file: {path}")
        if path.is_file():
            paths.add(Path(relative))
    return paths


def _validate_append_only_ledgers(destination: Path, plan: dict[Path, bytes]) -> None:
    """Refuse to replace a destination ledger with missing/different history."""
    for relative, source_bytes in plan.items():
        if not relative.as_posix().startswith(APPEND_ONLY_DOC_PREFIX):
            continue
        target = destination / relative
        if not target.is_file():
            continue
        source_lines = source_bytes.decode("utf-8-sig").splitlines()
        destination_lines = target.read_bytes().decode("utf-8-sig").splitlines()
        if source_lines[:len(destination_lines)] != destination_lines:
            raise ValueError(
                f"refusing to overwrite append-only ledger with divergent history: {target}"
            )


def _atomic_copy(workspace_root: Path, destination: Path, data: bytes, mode: int | None) -> None:
    destination.parent.mkdir(parents=True, exist_ok=True)
    resolved_root = workspace_root.resolve()
    if not destination.resolve(strict=False).is_relative_to(resolved_root):
        raise ValueError(f"destination escapes the shared workspace: {destination}")
    fd, temporary = tempfile.mkstemp(prefix=f".{destination.name}.", suffix=".sync-tmp", dir=destination.parent)
    try:
        with os.fdopen(fd, "wb") as stream:
            stream.write(data)
            stream.flush()
            os.fsync(stream.fileno())
        if mode is not None:
            os.chmod(temporary, mode)
        os.replace(temporary, destination)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def sync_workspaces(source: Path, destination: Path, *, check: bool = False,
                    prune: bool = False, require_git: bool = True) -> dict:
    """Copy allowlisted files atomically and verify their SHA-256 hashes.

    Stale files in ``src/`` or ``docs/`` are preserved unless ``prune`` is
    explicitly enabled. No files outside those managed roots and named
    reference files can be removed or replaced.
    """
    source = source.resolve()
    destination = destination.resolve()
    if source == destination or source.is_relative_to(destination) or destination.is_relative_to(source):
        raise ValueError("canonical and shared workspace paths must be separate, non-nested checkouts")
    if not source.is_dir() or not destination.is_dir():
        raise FileNotFoundError("both canonical and shared workspace directories must already exist")
    if require_git and not (destination / ".git").exists():
        raise ValueError(f"shared destination is not a Git checkout: {destination}")

    plan = _managed_source_files(source)
    _validate_append_only_ledgers(destination, plan)
    expected = set(plan)
    existing = _managed_destination_paths(destination)
    extras = sorted(existing - expected, key=lambda path: path.as_posix())
    if extras and prune and not check:
        for relative in extras:
            path = destination / relative
            if relative.parts[0] not in MANAGED_DIRECTORIES:
                continue
            if relative.as_posix().startswith(APPEND_ONLY_DOC_PREFIX):
                continue
            path.unlink()
        existing = _managed_destination_paths(destination)
        extras = sorted(existing - expected, key=lambda path: path.as_posix())

    copied = 0
    unchanged = 0
    mismatches = []
    if check:
        for relative, data in plan.items():
            path = destination / relative
            if not path.is_file() or _sha256(path.read_bytes()) != _sha256(data):
                mismatches.append(relative.as_posix())
            else:
                unchanged += 1
    else:
        for relative, data in plan.items():
            target = destination / relative
            if target.is_file() and not target.is_symlink() and _sha256(target.read_bytes()) == _sha256(data):
                unchanged += 1
                continue
            mode = (source / relative).stat().st_mode & 0o777
            _atomic_copy(destination, target, data, mode)
            if not target.is_file() or _sha256(target.read_bytes()) != _sha256(data):
                mismatches.append(relative.as_posix())
            else:
                copied += 1

    if mismatches:
        raise OSError("workspace sync hash verification failed for: " + ", ".join(mismatches[:12]))
    if check and extras:
        raise OSError("shared workspace has extra managed files; preserved: " + ", ".join(p.as_posix() for p in extras[:12]))
    return {
        "source": str(source),
        "destination": str(destination),
        "managed_files": len(plan),
        "copied": copied,
        "unchanged": unchanged,
        "preserved_extra_managed_files": [path.as_posix() for path in extras],
        "excluded": list(EXCLUDED),
        "verified": True,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--destination", type=Path, default=DEFAULT_DESTINATION,
                        help="shared agent workspace (default: ~/Documents/Codex/ShadowrunAgentWorkspace)")
    parser.add_argument("--check", action="store_true", help="verify exact managed-file parity without writing")
    parser.add_argument("--prune", action="store_true",
                        help="remove stale files only inside src/ and docs/ after planning the sync")
    args = parser.parse_args()
    result = sync_workspaces(ROOT, args.destination, check=args.check, prune=args.prune)
    print(
        f"workspace sync verified: {result['managed_files']} managed files, "
        f"{result['copied']} copied, {result['unchanged']} unchanged"
    )
    if result["preserved_extra_managed_files"]:
        print("preserved extra files: " + ", ".join(result["preserved_extra_managed_files"][:12]))
    print("excluded from sync: " + ", ".join(result["excluded"]))


if __name__ == "__main__":
    main()
