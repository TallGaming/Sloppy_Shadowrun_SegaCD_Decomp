"""Build a conservative, reproducible 68000 function-entry inventory.

This is a catalogue, not a provenance claim. File roots and direct BSR/JSR
destinations are augmented with validated runtime pointer tables, bounded
indexed instruction slots and conservative core-code-gap candidates. Unknown
indirect targets remain unresolved; every candidate needs a manual boundary
and ownership review before matching.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import tempfile
import time
from collections import defaultdict, deque
from pathlib import Path

from .inventory import read_extent
from .iso9660 import parse_iso

ROOT = Path(__file__).resolve().parents[1]
INVENTORY = ROOT / "reference" / "inventory.json"
PATHS = ROOT / "config" / "local.paths.json"
OUTPUT = ROOT / "reference" / "function_queue.json"
CACHE = ROOT / "build" / "cache" / "function_queue_incremental.json"
GAME_NAMES = {"SRUN_A.P", "SRUN_M.PRG", "SRUN_S.PRG", "SRUN_X.P"}
VENDOR_NAMES = {"MSCDM.BIN", "MSCDS.BIN"}
OVERLAY_RUNTIME_BASE = 0xFF0000
INCREMENTAL_SCHEMA = 1


def direct_target(insn, runtime_base):
    """Return Capstone's resolved direct target, never a register target."""
    from capstone import m68k_const as m68k
    if not insn.operands:
        return None
    # DBcc has its branch displacement in its final (second) operand.
    operand = insn.operands[-1]
    # Capstone 5 represents 68K branch displacements as M68K_OP_BR_DISP
    # (type 8), and PC-relative effective addresses as memory operands.  The
    # displacement is relative to the extension-word address (PC + 2).
    if operand.type == m68k.M68K_OP_BR_DISP:
        return insn.address + 2 + int(operand.br_disp.disp)
    if operand.type == m68k.M68K_OP_MEM and operand.address_mode == m68k.M68K_AM_PCI_DISP:
        return insn.address + 2 + int(operand.mem.disp)
    if runtime_base is not None and operand.type == m68k.M68K_OP_MEM:
        if operand.address_mode == m68k.M68K_AM_ABSOLUTE_DATA_LONG:
            return (int(operand.imm) & 0xFFFFFF) - runtime_base
        if operand.address_mode == m68k.M68K_AM_ABSOLUTE_DATA_SHORT:
            value = int(operand.imm) & 0xFFFF
            address = value | 0xFF0000 if value & 0x8000 else value
            return address - runtime_base
    return None


def cfg_calls(data: bytes, roots: list[int], runtime_base: int | None = None) -> tuple[set[int], dict[int, list[int]], int]:
    """Walk only direct fallthrough/branch edges and collect direct call sites."""
    import capstone
    from capstone.m68k_const import M68K_OP_BR_DISP

    md = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    md.detail = True
    pending = deque(roots)
    seen: set[int] = set()
    callers: dict[int, list[int]] = defaultdict(list)
    while pending:
        pc = pending.popleft()
        while pc not in seen and 0 <= pc < len(data):
            decoded = next(md.disasm(data[pc:pc + 12], pc, count=1), None)
            if decoded is None or decoded.address != pc or decoded.mnemonic == "dc.w" or pc + decoded.size > len(data):
                break
            seen.add(pc)
            mnemonic = decoded.mnemonic.lower()
            target = direct_target(decoded, runtime_base)
            next_pc = pc + decoded.size
            # BSR and JSR are the only evidence used for a discovered function
            # entry.  A direct branch is an intra-function CFG edge.
            if mnemonic.startswith(("bsr", "jsr")):
                if target is not None and 0 <= target < len(data) and target % 2 == 0:
                    callers[target].append(pc)
                    pending.append(target)
                pc = next_pc
                continue
            if mnemonic.startswith("bra") or mnemonic.startswith("jmp"):
                if target is not None and 0 <= target < len(data) and target % 2 == 0:
                    pending.append(target)
                break
            # Only actual branches have a displacement operand. Bit operations
            # such as BTST also begin with "b" and may name data in this file.
            if decoded.operands and decoded.operands[-1].type == M68K_OP_BR_DISP:
                if target is not None and 0 <= target < len(data) and target % 2 == 0:
                    pending.append(target)
                pc = next_pc
                continue
            if mnemonic in {"rts", "rte", "rtr", "rtd", "stop", "illegal"}:
                break
            pc = next_pc
    return seen, callers, len(seen)


def decode_prefix(data: bytes, start: int) -> str | None:
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    insn = next(md.disasm(data[start:start + 12], start, count=1), None)
    return None if insn is None or insn.address != start or insn.mnemonic == "dc.w" else insn.mnemonic.lower()


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _manifest_snapshot(root: Path) -> list[dict]:
    manifest = json.loads((root / "reference" / "manifest.json").read_text(encoding="utf-8"))
    return [
        {
            "id": unit["id"], "file": unit["file"], "start": int(unit["start"]),
            "end_exclusive": int(unit["end_exclusive"]), "sha256": unit["sha256"],
        }
        for unit in manifest.get("assembly_units", [])
    ]


def _binary_fingerprints(root: Path) -> dict[str, dict]:
    """Hash/stat all 46 verified executable inputs for the incremental ledger."""
    inventory = json.loads((root / "reference" / "inventory.json").read_text(encoding="utf-8"))
    wanted = [
        item for item in inventory["files"]
        if item["filename"] in GAME_NAMES
        or item["filename"].startswith("COM_")
        or item["filename"] in VENDOR_NAMES
    ]
    if len(wanted) != 46:
        raise ValueError(f"incremental queue cache expects 46 executable inputs, got {len(wanted)}")
    binary_root = root / "extracted" / "full" / "files"
    result = {}
    for item in wanted:
        name = item["filename"]
        path = binary_root / name
        if not path.is_file():
            raise FileNotFoundError(f"incremental queue cache requires verified extracted binary {path}")
        stat = path.stat()
        data = path.read_bytes()
        digest = sha(data)
        if len(data) != item["length"] or digest != item["sha256"]:
            raise ValueError(f"executable input differs from canonical inventory; refusing incremental re-index: {name}")
        result[name] = {
            "mtime_ns": stat.st_mtime_ns,
            "size": len(data),
            "sha256": digest,
            "binary_metadata": {
                "classification": item["classification"],
                "canonical_length": item["length"],
                "canonical_sha256": item["sha256"],
            },
        }
    return result


def _incremental_context_sha256(root: Path) -> str:
    """Invalidate the cache when discovery logic or non-manifest inputs change."""
    paths = (
        root / "reference" / "inventory.json",
        root / "reference" / "ghidra_function_discovery.json",
        root / "config" / "local.paths.json",
        root / "tools" / "build_function_queue.py",
        root / "tools" / "queue_discovery.py",
        root / "tools" / "queue_priority.py",
    )
    digest = hashlib.sha256()
    for path in paths:
        digest.update(path.relative_to(root).as_posix().encode("utf-8"))
        digest.update(b"\0")
        digest.update(path.read_bytes())
        digest.update(b"\0")
    return digest.hexdigest()


def _json_bytes(value: dict) -> bytes:
    return (json.dumps(value, indent=2, sort_keys=True) + "\n").encode("utf-8")


def _atomic_write(path: Path, content: bytes) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix=f".{path.name}.", suffix=".tmp", dir=path.parent)
    try:
        with os.fdopen(fd, "wb") as stream:
            stream.write(content)
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def _manifest_additions(old_units: list[dict], new_units: list[dict]) -> list[dict] | None:
    old_by_id = {unit["id"]: unit for unit in old_units}
    new_by_id = {unit["id"]: unit for unit in new_units}
    if any(new_by_id.get(unit_id) != unit for unit_id, unit in old_by_id.items()):
        return None
    return [unit for unit in new_units if unit["id"] not in old_by_id]


def _apply_manifest_additions(result: dict, additions: list[dict], root: Path | None = None) -> dict:
    """Advance accepted coverage without rescanning immutable executable bytes."""
    if not additions:
        return result
    root = root or REPO_ROOT
    ranges: dict[str, list[tuple[int, int]]] = defaultdict(list)
    accepted = result.setdefault("accepted_coverage", [])
    for unit in additions:
        start, end = unit["start"], unit["end_exclusive"]
        ranges[unit["file"]].append((start, end))
        accepted.append({
            "file": unit["file"], "start": hex(start), "end_exclusive": hex(end),
            "status": "enrolled_exclude_from_assignment",
            "evidence": f"src manifest: {unit['id']}",
        })
    retained = []
    removed_ghidra = 0
    for item in result.get("queue", []):
        covered = any(
            item["file"] == file_name
            and start <= int(item["offset"], 16) < end
            for file_name, spans in ranges.items() for start, end in spans
        )
        if covered:
            removed_ghidra += item.get("kind") == "ghidra_function"
        else:
            retained.append(item)
    result["queue"] = retained
    discovery = result.get("discovery")
    if isinstance(discovery, dict):
        kinds = defaultdict(int)
        by_file = defaultdict(int)
        for item in result["queue"]:
            kinds[item.get("kind", "unknown")] += 1
            if item.get("kind") == "unclaimed_code_gap":
                by_file[item["file"]] += 1
        discovery["new_gap_candidates"] = kinds["unclaimed_code_gap"]
        discovery["new_pointer_candidates"] = kinds["indirect_table_target"]
        ghidra = discovery.get("ghidra_function_discovery")
        if isinstance(ghidra, dict):
            ghidra["new_queue_candidates"] = max(
                0, ghidra.get("new_queue_candidates", 0) - removed_ghidra
            )
            metadata_path = root / "reference" / "ghidra_function_discovery.json"
            if metadata_path.is_file():
                metadata = json.loads(metadata_path.read_text(encoding="utf-8"))
                overlap_count = 0
                for file_record in metadata.get("files", []):
                    file_name = file_record.get("file")
                    if file_name not in ranges:
                        continue
                    for function in file_record.get("functions", []):
                        start, end = int(function["file_start"]), int(function["file_end"])
                        if any(start < high and low < end
                               for low, high in ranges[file_name]):
                            overlap_count += 1
                ghidra["skipped_accepted_overlap"] = (
                    ghidra.get("skipped_accepted_overlap", 0) + overlap_count
                )
        for file_name, stats in discovery.get("code_gaps", {}).items():
            stats["candidate_entries_added"] = by_file[file_name]
    return result


def _cache_file_metadata(result: dict, fingerprints: dict[str, dict], old_cache: dict | None) -> dict[str, dict]:
    queue_counts: dict[str, dict] = defaultdict(lambda: {"candidate_entries": 0, "kind_counts": {}})
    for item in result.get("queue", []):
        info = queue_counts[item["file"]]
        info["candidate_entries"] += 1
        kind = item.get("kind", "unknown")
        info["kind_counts"][kind] = info["kind_counts"].get(kind, 0) + 1
    old_files = (old_cache or {}).get("files", {})
    output = {}
    for name, current in fingerprints.items():
        prior = old_files.get(name, {})
        same_content = prior.get("sha256") == current["sha256"]
        output[name] = {
            **current,
            "binary_metadata": prior.get("binary_metadata", current["binary_metadata"]) if same_content else current["binary_metadata"],
            "index_metadata": queue_counts.get(name, {"candidate_entries": 0, "kind_counts": {}}),
        }
    return output


def _read_incremental_cache(output: Path, cache_path: Path, root: Path,
                            fingerprints: dict[str, dict] | None = None):
    """Reuse a verified queue snapshot; return None when a full rebuild is needed."""
    if not cache_path.is_file() or not output.is_file():
        return None
    try:
        cache = json.loads(cache_path.read_text(encoding="utf-8"))
        output_bytes = output.read_bytes()
        if cache.get("schema_version") != INCREMENTAL_SCHEMA:
            return None
        if cache.get("output_sha256") != sha(output_bytes):
            return None
        if cache.get("context_sha256") != _incremental_context_sha256(root):
            return None
        current_files = fingerprints if fingerprints is not None else _binary_fingerprints(root)
        old_files = cache.get("files", {})
        if set(current_files) != set(old_files):
            return None
        if any(current_files[name]["sha256"] != old_files[name].get("sha256") for name in current_files):
            # Input hashes have already been checked against the immutable
            # inventory. Any legitimate new binary set requires a full build.
            return None
        new_manifest = _manifest_snapshot(root)
        additions = _manifest_additions(cache.get("manifest_units", []), new_manifest)
        if additions is None:
            return None
        result = json.loads(output_bytes.decode("utf-8"))
        _apply_manifest_additions(result, additions, root)
        cache["files"] = _cache_file_metadata(result, current_files, cache)
        cache["manifest_units"] = new_manifest
        return result, cache, len(additions)
    except (OSError, KeyError, TypeError, ValueError, json.JSONDecodeError):
        return None


def _write_incremental_cache(output: Path, cache_path: Path, result: dict,
                             old_cache: dict | None = None,
                             fingerprints: dict[str, dict] | None = None) -> None:
    root = ROOT
    fingerprints = fingerprints if fingerprints is not None else _binary_fingerprints(root)
    cache = {
        "schema_version": INCREMENTAL_SCHEMA,
        "context_sha256": _incremental_context_sha256(root),
        "manifest_units": _manifest_snapshot(root),
        "files": _cache_file_metadata(result, fingerprints, old_cache),
        "output_sha256": sha(output.read_bytes()),
    }
    _atomic_write(cache_path, _json_bytes(cache))


def build() -> dict:
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    local = json.loads(PATHS.read_text(encoding="utf-8"))
    reference_root = Path(local["reference_root"])
    manifest = json.loads((ROOT / "reference" / "manifest.json").read_text(encoding="utf-8"))
    iso = reference_root / next(f["name"] for f in manifest["files"] if f["role"] == "track_1_data")
    records = {record.filename: record for record in parse_iso(iso).files}
    files = [item for item in inventory["files"] if item["filename"] in GAME_NAMES or item["filename"].startswith("COM_")]
    if len(files) != 44:
        raise ValueError(f"expected 44 game executable files, got {len(files)}")
    blob: dict[str, bytes] = {}
    with iso.open("rb") as stream:
        for item in files:
            data = read_extent(stream, records[item["filename"]])
            if len(data) != item["length"] or sha(data) != item["sha256"]:
                raise ValueError(f"canonical inventory mismatch: {item['filename']}")
            blob[item["filename"]] = data

    # This exact routine is already a reviewed shared/unknown region.  Exclude
    # every occurrence from the candidate queue, not just SRUN_A's exemplar.
    helper = blob["SRUN_A.P"][0x308:0x32C]
    helper_occurrences = []
    helper_offsets: dict[str, set[int]] = defaultdict(set)
    for name, data in sorted(blob.items()):
        pos = data.find(helper)
        while pos >= 0:
            helper_occurrences.append({"file": name, "offset": f"0x{pos:X}"})
            helper_offsets[name].add(pos)
            pos = data.find(helper, pos + 1)

    entries = []
    accepted_coverage = [{
        "file": "SRUN_A.P", "start": "0x2A", "end_exclusive": "0x308",
        "status": "already_matched_not_a_new_queue_target",
        "evidence": "accepted source assembly and natural runtime trace",
    }]
    coverage = []
    for item in sorted(files, key=lambda x: x["filename"]):
        name, data = item["filename"], blob[item["filename"]]
        # These 43 relocation-shaped files share a boot-copy header at +4;
        # after copying itself to $FF0000 it tail-jumps to +0x2A.  SRUN_S has
        # no such header, so it retains only its file-start PRG root.
        relocation_shaped = len(data) >= 14 and data[4:14] == bytes.fromhex("41fafffa43f900ff0000")
        roots = [0]
        if relocation_shaped:
            roots += [4, 0x2A]
        decoded, callers, count = cfg_calls(data, roots, OVERLAY_RUNTIME_BASE if relocation_shaped else None)
        coverage.append({
            "file": name, "classification": item["classification"], "length": len(data),
            "cfg_roots": [f"0x{x:X}" for x in roots], "decoded_instruction_starts": count,
            "coverage_status": "partial_direct_cfg_only",
        })
        root_evidence = "file entry root; bounded direct CFG decode"
        if name == "SRUN_S.PRG":
            root_evidence += "; PRG-specific root only (no overlay-copy root assumed)"
        entries.append({"file": name, "offset": "0x0", "kind": "entry_root", "ownership": "unknown" if name != "SRUN_A.P" else "game_candidate", "evidence": [root_evidence], "priority": 90})
        if relocation_shaped and name != "SRUN_A.P":
            entries.append({"file": name, "offset": "0x2A", "kind": "post_copy_entry", "ownership": "unknown", "evidence": ["verified relocation/copy header at +0x4 tail-jumps to runtime $FF002A", "bounded CFG seeded at the post-copy entry"], "priority": 80, "first_instruction": decode_prefix(data, 0x2A)})
        for target, sites in sorted(callers.items()):
            # The whole accepted pilot is already matched.  Its local labels
            # must not be presented as independent new matching work.
            if name == "SRUN_A.P" and 0x2A <= target < 0x308:
                continue
            if target in helper_offsets[name]:
                continue
            ownership = "unknown"
            priority = 70
            evidence = ["direct BSR/JSR target reached by bounded CFG", "call_sites=" + ",".join(f"0x{x:X}" for x in sorted(sites))]
            entries.append({"file": name, "offset": f"0x{target:X}", "kind": "direct_call_target", "ownership": ownership, "evidence": evidence, "priority": priority, "first_instruction": decode_prefix(data, target)})

    # Cross-overlay identity is deliberately byte-only: a match says reuse,
    # never supplier or ownership.  The known helper is the only bounded full
    # routine identity established by the existing audit.
    parked = [{
        "file": "SRUN_A.P", "start": "0x308", "end_exclusive": "0x32C",
        "classification": "unknown_shared_helper", "sha256": sha(helper),
        "reason": "36-byte callable routine shared across executable candidates; supplier and wider boundary unknown; preserve and do not match as authored code",
        "occurrences": helper_occurrences,
    }, {
        "file": "MSCDM.BIN", "classification": "suspected_vendor_unknown",
        "reason": "excluded from the 44 game-executable queue; preserve pending provenance and boundary evidence",
    }, {
        "file": "MSCDS.BIN", "classification": "suspected_vendor_unknown",
        "reason": "excluded from the 44 game-executable queue; preserve pending provenance and boundary evidence",
    }]
    # Enrollment reserves the entire byte range; an interior label cannot
    # become another unit. Gate receipts carry the separate proof of matching.
    for unit in manifest.get("assembly_units", []):
        entries = [e for e in entries if not (
            e["file"] == unit["file"] and unit["start"] <= int(e["offset"], 16) < unit["end_exclusive"]
        )]
        accepted_coverage.append({
            "file": unit["file"], "start": hex(unit["start"]), "end_exclusive": hex(unit["end_exclusive"]),
            "status": "enrolled_exclude_from_assignment", "evidence": unit["authored_source"],
        })
    entries.sort(key=lambda e: (e["priority"], e["file"], int(e["offset"], 16)))
    result = {
        "schema_version": 1,
        "purpose": "conservative matching queue, not a provenance or complete-function map",
        "method": "Capstone 68000 bounded CFG from file roots; direct calls are augmented by validated indirect table targets and unclaimed-code-gap candidates",
        "limitations": ["identical bytes across overlays are reuse evidence only", "ownership labels are not supplier attribution"],
        "coverage": coverage,
        "accepted_coverage": accepted_coverage,
        "queue": entries,
        "parked_regions": parked,
    }
    from .queue_discovery import augment_to_fixed_point
    return augment_to_fixed_point(ROOT, result, corpus=blob)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--incremental", action="store_true",
                        help="reuse the hash-verified 46-binary cache; apply additive manifest coverage without a corpus rescan")
    parser.add_argument("--check", action="store_true", help="verify the saved candidate inventory without rewriting it")
    args = parser.parse_args()
    output = args.output if args.output.is_absolute() else ROOT / args.output
    cache_path = CACHE if output == OUTPUT else output.with_name(output.name + ".incremental.json")
    started = time.perf_counter()
    old_cache = None
    if cache_path.is_file():
        try:
            old_cache = json.loads(cache_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            old_cache = None
    fingerprints = _binary_fingerprints(ROOT) if args.incremental else None
    manifest_updates = 0
    cache_hit = False
    cached = (
        _read_incremental_cache(output, cache_path, ROOT, fingerprints=fingerprints)
        if args.incremental else None
    )
    if cached is not None:
        result, old_cache, manifest_updates = cached
        cache_hit = True
    else:
        result = build()
    if args.check:
        if not output.exists() or json.loads(output.read_text(encoding="utf-8")) != result:
            parser.exit(1, "candidate inventory is stale; regenerate with python -m tools.build_function_queue\n")
        print(f"candidate inventory current: {len(result['queue'])} entries")
        return
    _atomic_write(output, _json_bytes(result))
    _write_incremental_cache(output, cache_path, result, old_cache, fingerprints=fingerprints)
    elapsed = time.perf_counter() - started
    if args.incremental and cache_hit:
        print(
            f"incremental cache hit: re-indexed 0/46 binaries; applied {manifest_updates} additive manifest units; "
            f"{len(result['queue'])} queue entries in {elapsed:.2f}s"
        )
    elif args.incremental:
        print(
            f"incremental cache miss: full verified rebuild; {len(result['queue'])} queue entries "
            f"across {len(result['coverage'])} files in {elapsed:.2f}s"
        )
    else:
        print(f"wrote {output}: {len(result['queue'])} entries across {len(result['coverage'])} files")


if __name__ == "__main__":
    main()
