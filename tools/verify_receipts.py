"""Create and verify compact, portable historical matching receipts."""
from __future__ import annotations

import argparse
import hashlib
import json
import subprocess
import tempfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "reference" / "manifest.json"
RECEIPTS = ROOT / "reference" / "receipts"
STATIC = ROOT / "build" / "disc" / "static" / "gate_receipt.json"
RUNTIME = ROOT / "build" / "runtime" / "genesis-plus-gx"


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    return sha256_bytes(path.read_bytes())


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], cwd=ROOT, text=True).strip()


def head_and_manifest() -> tuple[str, dict, str]:
    head = git("rev-parse", "HEAD")
    manifest, manifest_sha = historical_manifest(head)
    return head, manifest, manifest_sha


def historical_manifest(head: str) -> tuple[dict, str]:
    raw = subprocess.check_output(["git", "show", f"{head}:reference/manifest.json"], cwd=ROOT)
    return json.loads(raw), sha256_bytes(raw)


def source_hash_at(head: str, path: str) -> str:
    if not path.startswith("src/") or ".." in Path(path).parts or ":" in path:
        raise ValueError("receipt source path is not a repository-relative src path")
    return sha256_bytes(subprocess.check_output(["git", "show", f"{head}:{path}"], cwd=ROOT))


def latest_runtime_receipt() -> tuple[Path, dict]:
    candidates = sorted(RUNTIME.glob("run-*/receipt.json"), key=lambda path: path.stat().st_mtime, reverse=True)
    if not candidates:
        raise ValueError("no GX runtime receipt exists; run the full gate first")
    return candidates[0], json.loads(candidates[0].read_text(encoding="utf-8"))


def write_current_receipts() -> None:
    """Snapshot the just-completed current gate without copying machine paths."""
    head, manifest, manifest_sha = head_and_manifest()
    dirty = subprocess.run(["git", "diff", "--quiet", "HEAD", "--", "reference/manifest.json", "src"], cwd=ROOT)
    if dirty.returncode:
        raise ValueError("manifest or maintained source differs from git_head")
    if not STATIC.is_file():
        raise ValueError("no static gate receipt exists; run the full gate first")
    static = json.loads(STATIC.read_text(encoding="utf-8"))
    runtime_path, runtime = latest_runtime_receipt()
    expected_units = manifest.get("assembly_units", [])
    unit_ids = [unit["id"] for unit in expected_units]
    if static.get("assembly_units") != ["legacy-pilot", *unit_ids]:
        raise ValueError("static gate receipt does not bind the current enrolled units")
    if runtime.get("static_gate", {}).get("receipt_sha256") != sha256_file(STATIC):
        raise ValueError("latest runtime receipt does not bind the current static receipt")
    if runtime["static_gate"].get("assembly_units") != static["assembly_units"]:
        raise ValueError("runtime receipt unit list differs from static gate")
    destination = RECEIPTS / head
    if destination.exists():
        raise ValueError(f"immutable receipt set already exists for {head}")
    RECEIPTS.mkdir(parents=True, exist_ok=True)
    # Readers see either no checkpoint or the complete verified directory.
    with tempfile.TemporaryDirectory(dir=RECEIPTS.parent) as scratch:
        staged = Path(scratch) / head
        staged.mkdir()
        write_members(staged, head, manifest, manifest_sha, static, runtime_path, runtime)
        for member in staged.iterdir():
            verify_receipt(member)
        staged.rename(destination)
    print(f"WROTE RECEIPTS units={len(expected_units)} runtime={runtime_path.parent.name}")


def write_members(destination, head, manifest, manifest_sha, static, runtime_path, runtime):
    expected_units = manifest.get("assembly_units", [])
    for unit in expected_units:
        source_hash = source_hash_at(head, unit["authored_source"])
        directory = ROOT / "build" / "units" / unit["id"]
        comparison = json.loads((directory / "receipt.json").read_bytes())
        if (comparison.get("source_sha256") != sha256_file(ROOT / unit["authored_source"])
                or comparison.get("status") != "SOURCE/ASSEMBLY MATCH VERIFIED; runtime behavior pending"
                or comparison.get("output_sha256") != unit["sha256"]
                or sha256_file(directory / "unit.bin") != unit["sha256"]):
            raise ValueError(f"{unit['id']}: comparison does not bind the current source and output")
        receipt = {
            "schema_version": 1, "kind": "assembly_unit", "git_head": head,
            "manifest_sha256": manifest_sha, "unit": unit, "source_sha256": source_hash,
            "verification": {"component_exact": True, "canonical_sha256": unit["sha256"]},
        }
        (destination / f"{unit['id']}.json").write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    iso = next(entry for entry in manifest["files"] if entry["role"] == "track_1_data")
    trace_path = runtime_path.parent / "trace.json"
    if runtime["hashes"].get(str(trace_path)) != sha256_file(trace_path):
        raise ValueError("trace file differs from qualified runtime capture")
    trace_data = json.loads(trace_path.read_text(encoding="utf-8"))
    trace = trace_data.get("trace")
    if not isinstance(trace, list) or not trace:
        raise ValueError("latest runtime trace is missing")
    full = {
        "schema_version": 1, "kind": "full_natural_gate", "git_head": head,
        "manifest_sha256": manifest_sha, "assembly_units": static["assembly_units"],
        "static": {"iso_sha256": static["iso"]["sha256"], "non_target_bytes_verified": static["iso"]["non_target_bytes_verified"], "canonical_iso_sha256": iso["sha256"]},
        "runtime": {"first_frame": runtime["first_frame"], "last_frame": runtime["last_frame"], "instruction_count": runtime["instruction_count"], "static_receipt_sha256": runtime["static_gate"]["receipt_sha256"], "trace": trace, "trace_sha256": sha256_bytes(json.dumps(trace, separators=(",", ":")).encode())},
    }
    (destination / "full-natural-gate.json").write_text(json.dumps(full, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")



def verify_receipt(path: Path) -> None:
    receipt = json.loads(path.read_text(encoding="utf-8"))
    if receipt.get("schema_version") != 1 or receipt.get("kind") not in {"assembly_unit", "full_natural_gate"}:
        raise ValueError(f"{path.name}: unsupported receipt schema/kind")
    head = receipt.get("git_head")
    if not isinstance(head, str) or len(head) != 40 or any(char not in "0123456789abcdef" for char in head):
        raise ValueError(f"{path.name}: invalid git_head")
    try:
        historical, manifest_sha = historical_manifest(head)
    except subprocess.CalledProcessError as exc:
        raise ValueError(f"{path.name}: recorded git_head is unavailable") from exc
    if receipt.get("manifest_sha256") != manifest_sha:
        raise ValueError(f"{path.name}: manifest SHA-256 does not bind recorded git_head")
    units = {unit["id"]: unit for unit in historical.get("assembly_units", [])}
    if receipt["kind"] == "assembly_unit":
        unit = receipt.get("unit")
        if not isinstance(unit, dict) or unit.get("id") not in units or unit != units[unit["id"]]:
            raise ValueError(f"{path.name}: unit identity differs from recorded manifest")
        if receipt.get("source_sha256") != source_hash_at(head, unit["authored_source"]):
            raise ValueError(f"{path.name}: source SHA-256 does not bind recorded git_head")
        if receipt.get("verification", {}).get("canonical_sha256") != unit["sha256"] or receipt["verification"].get("component_exact") is not True:
            raise ValueError(f"{path.name}: component verification is incomplete")
        return
    expected = ["legacy-pilot", *units]
    if receipt.get("assembly_units") != expected:
        raise ValueError(f"{path.name}: full gate unit list differs from recorded manifest")
    iso = next(entry for entry in historical["files"] if entry["role"] == "track_1_data")
    static = receipt.get("static", {})
    runtime = receipt.get("runtime", {})
    expected_complement = iso["length"] - historical["pilot"]["length"] - sum(unit["length"] for unit in units.values())
    if static.get("iso_sha256") != iso["sha256"] or static.get("canonical_iso_sha256") != iso["sha256"] or static.get("non_target_bytes_verified") != expected_complement:
        raise ValueError(f"{path.name}: static receipt is not canonically bound")
    trace = runtime.get("trace")
    first = runtime.get("first_frame")
    count = runtime.get("instruction_count")
    if (type(first) is not int or not 0 < first < 28000
            or runtime.get("last_frame") != first + 120
            or type(count) is not int or not 2 <= count < 8192
            or not isinstance(trace, list) or len(trace) != count):
        raise ValueError(f"{path.name}: runtime capture length or frame window is invalid")
    for item in trace:
        if (not isinstance(item, list) or len(item) != 2
                or any(type(value) is not int for value in item)
                or not 0xFF002A <= item[0] < 0xFF0308 or item[0] % 2
                or not 0 <= item[1] <= 0xFFFF):
            raise ValueError(f"{path.name}: invalid pilot instruction")
    if trace[0][0] != 0xFF002A or runtime.get("trace_sha256") != sha256_bytes(
            json.dumps(trace, separators=(",", ":")).encode()):
        raise ValueError(f"{path.name}: runtime trace or entry mismatch")


def verify_all() -> int:
    if not RECEIPTS.is_dir():
        raise ValueError("reference/receipts is missing")
    paths = sorted(RECEIPTS.glob("*/*.json"))
    if not paths:
        raise ValueError("reference/receipts has no JSON receipts")
    for path in paths:
        verify_receipt(path)
        data = json.loads(path.read_bytes())
        member = "full-natural-gate" if data["kind"] == "full_natural_gate" else data["unit"]["id"]
        if path.parent.name != data["git_head"] or path.stem != member:
            raise ValueError(f"{path}: receipt is filed under the wrong revision or member")
    heads = {json.loads(path.read_text(encoding="utf-8"))["git_head"] for path in paths}
    for head in heads:
        names = {path.name for path in paths if json.loads(path.read_text(encoding="utf-8"))["git_head"] == head}
        historical, _ = historical_manifest(head)
        required = {"full-natural-gate.json", *(f"{unit['id']}.json" for unit in historical.get("assembly_units", []))}
        if names != required:
            raise ValueError(f"{head}: receipt member set is incomplete or contains unexpected files")
    print(f"RECEIPTS VERIFIED count={len(paths)}")
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m tools.verify_receipts")
    parser.add_argument("--write-current", action="store_true")
    args = parser.parse_args(argv)
    try:
        if args.write_current:
            write_current_receipts()
        return verify_all()
    except (OSError, ValueError, KeyError, json.JSONDecodeError, subprocess.CalledProcessError) as exc:
        print(f"RECEIPTS FAILED: {exc}")
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
