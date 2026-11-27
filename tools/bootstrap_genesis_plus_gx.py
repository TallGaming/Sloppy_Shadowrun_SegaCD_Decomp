"""Fetch and verify the pinned GX source and Windows compiler without replacing existing files."""
from __future__ import annotations
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

from .bootstrap_tools import download, sha256

ROOT = Path(__file__).resolve().parents[1]
LOCK = ROOT / 'config/genesis_plus_gx.lock.json'


def verify_checkout(path: Path, lock: dict) -> None:
    revision = subprocess.check_output(['git', '-C', str(path), 'rev-parse', 'HEAD'], text=True, timeout=30).strip()
    if revision != lock['source_revision']:
        raise ValueError(f'GX checkout revision mismatch: {path}')
    # Hash the immutable Git tree, not a potentially dirty user worktree.
    with tempfile.TemporaryDirectory(prefix='gx-archive-', dir=ROOT / 'build/scratch') as temporary:
        archive = Path(temporary) / 'source.tar'
        subprocess.run(['git', '-C', str(path), 'archive', '--format=tar', '--output=' + str(archive), revision], check=True, timeout=60)
        if sha256(archive) != lock['source_archive_sha256']:
            raise ValueError('GX source tree archive hash mismatch')


def bootstrap_source(destination: Path, lock: dict) -> None:
    if destination.exists():
        verify_checkout(destination, lock)
        return
    destination.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='gx-fetch-', dir=destination.parent) as temporary:
        checkout = Path(temporary) / 'checkout'
        subprocess.run(['git', 'init', str(checkout)], check=True, capture_output=True, timeout=30)
        subprocess.run(['git', '-C', str(checkout), 'remote', 'add', 'origin', lock['source_url']], check=True, timeout=30)
        subprocess.run(['git', '-c', 'http.sslBackend=openssl', '-C', str(checkout), 'fetch', '--depth=1', 'origin', lock['source_revision']], check=True, timeout=120)
        subprocess.run(['git', '-C', str(checkout), 'checkout', '--detach', lock['source_revision']], check=True, timeout=60)
        verify_checkout(checkout, lock)
        # Same filesystem, and never replace an existing destination.
        if destination.exists():
            raise FileExistsError(destination)
        checkout.rename(destination)


def verify_toolchain(toolroot: Path, lock: dict) -> None:
    for name, expected in lock['tools'].items():
        path = toolroot / name
        if not path.is_file() or sha256(path) != expected:
            raise ValueError(f'GX toolchain missing or hash mismatch: {path}')


def bootstrap_toolchain(destination: Path, lock: dict) -> None:
    toolroot = destination / 'w64devkit'
    if destination.exists():
        verify_toolchain(toolroot, lock)
        return
    archive = ROOT / lock['toolchain_archive']
    download(lock['toolchain_archive_url'], archive, lock['toolchain_archive_sha256'])
    destination.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='gx-toolchain-', dir=destination.parent) as temporary:
        extracted = Path(temporary) / 'extract'
        extracted.mkdir()
        # Official self-extracting 7z executable is hash-checked before execution.
        subprocess.run([str(archive), '-y', '-o' + str(extracted)], check=True, timeout=180, capture_output=True)
        verify_toolchain(extracted / 'w64devkit', lock)
        if destination.exists():
            raise FileExistsError(destination)
        extracted.rename(destination)


def main() -> int:
    lock = json.loads(LOCK.read_text(encoding='utf-8'))
    (ROOT / 'build/scratch').mkdir(parents=True, exist_ok=True)
    bootstrap_source(ROOT / lock['source_repository'], lock)
    bootstrap_toolchain((ROOT / lock['toolchain_root']).parent, lock)
    print(f"GX BOOTSTRAP VERIFIED source={lock['source_revision']} and pinned w64devkit")
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
