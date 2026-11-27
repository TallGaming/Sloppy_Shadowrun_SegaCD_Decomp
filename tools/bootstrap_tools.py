"""Fetch and verify the exact project-local Windows tool packages.

No global installation is performed. Existing mismatched files are rejected and
never silently replaced or upgraded.
"""

from __future__ import annotations

import hashlib
import json
import shutil
import tarfile
import urllib.request
import zipfile
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[1]
LOCK_PATH = REPO_ROOT / "config" / "tools.lock.json"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def checked(path_text: str, expected: str) -> Path:
    path = REPO_ROOT / Path(path_text)
    if not path.is_file():
        raise FileNotFoundError(path)
    actual = sha256(path)
    if actual != expected:
        raise ValueError(f"hash mismatch for {path}: expected {expected}, got {actual}")
    return path


def download(url: str, path: Path, expected: str) -> None:
    if path.exists():
        if sha256(path) != expected:
            raise ValueError(f"refusing to replace mismatched archive: {path}")
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    request = urllib.request.Request(url, headers={"User-Agent": "Shadowrun-matching-bootstrap/1"})
    with urllib.request.urlopen(request, timeout=120) as response, temporary.open("wb") as output:
        shutil.copyfileobj(response, output)
    actual = sha256(temporary)
    if actual != expected:
        temporary.unlink(missing_ok=True)
        raise ValueError(f"download hash mismatch for {url}: expected {expected}, got {actual}")
    temporary.replace(path)


def main() -> int:
    lock = json.loads(LOCK_PATH.read_text(encoding="utf-8"))
    for name in ("vasm", "blastem", "scdtools"):
        item = lock[name]
        archive = REPO_ROOT / item["archive_path"]
        download(item["archive_url"], archive, item["archive_sha256"])
    source = lock["blastem"]
    source_archive = REPO_ROOT / source["source_path"]
    download(source["source_url"], source_archive, source["source_sha256"])

    extraction_jobs = [
        (lock["vasm"], REPO_ROOT / "dependencies" / "vasm-package"),
        (lock["blastem"], REPO_ROOT / "dependencies" / "blastem-package"),
        (lock["scdtools"], REPO_ROOT / "dependencies" / "scdtools-package"),
    ]
    for item, destination in extraction_jobs:
        required = REPO_ROOT / item.get("executable_path", item.get("disassembler_path"))
        if not required.exists():
            destination.mkdir(parents=True, exist_ok=True)
            with zipfile.ZipFile(REPO_ROOT / item["archive_path"]) as package:
                package.extractall(destination)
    debug_source = REPO_ROOT / source["debug_source_path"]
    if not debug_source.exists():
        destination = REPO_ROOT / "dependencies" / "blastem-source"
        destination.mkdir(parents=True, exist_ok=True)
        with tarfile.open(source_archive, "r:gz") as package:
            package.extractall(destination, filter="data")

    checked(lock["vasm"]["executable_path"], lock["vasm"]["executable_sha256"])
    checked(lock["blastem"]["executable_path"], lock["blastem"]["executable_sha256"])
    checked(lock["blastem"]["sdl_path"], lock["blastem"]["sdl_sha256"])
    checked(lock["blastem"]["default_config_path"], lock["blastem"]["default_config_sha256"])
    checked(lock["blastem"]["debug_source_path"], lock["blastem"]["debug_source_sha256"])
    checked(lock["scdtools"]["disassembler_path"], lock["scdtools"]["disassembler_sha256"])
    perl = Path(lock["perl"]["path"])
    if not perl.is_file() or sha256(perl) != lock["perl"]["sha256"]:
        raise ValueError("Git Perl is missing or differs from the lock")
    import capstone
    if capstone.__version__ != lock["capstone"]["version"]:
        raise ValueError(f"Capstone version mismatch: {capstone.__version__}")
    debug_text = debug_source.read_text(encoding="utf-8")
    if '"subcpu", NULL' not in debug_text or '.usage = "subcpu [COMMAND]"' not in debug_text:
        raise ValueError("pinned BlastEm source lacks the Sega CD subcpu debugger command")
    print("TOOLS VERIFIED: vasm 1.9a, BlastEm 1.0.0, scdtools 653b45e, Perl 5.42.3, Capstone 5.0.7")
    print("ACTIVE: vasmm68k_mot -Fbin -m68000 -no-opt; vbcc/vlink inactive")
    from .bootstrap_genesis_plus_gx import main as bootstrap_gx
    bootstrap_gx()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
