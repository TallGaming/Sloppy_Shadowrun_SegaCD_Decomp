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

from .function_census import callback_provenance
from .inventory import read_extent
from .track_d import code_ranges, matched_entries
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
            "authored_source": unit.get("authored_source"),
            **{key: unit[key] for key in ("file_lba", "length", "ranges", "entries", "primary_entry", "cross_range_edges", "image_sha256") if key in unit},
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
        root / "reference" / "code_map.json",
        root / "config" / "local.paths.json",
        root / "tools" / "build_function_queue.py",
        root / "tools" / "queue_discovery.py",
        root / "tools" / "queue_priority.py",
        root / "tools" / "track_d.py",
    )
    if (root / 'reference/track_e_evidence.json').is_file():
        paths += (root / 'reference/track_e_evidence.json', root / 'tools/track_e.py', root / 'tools/verify_boot_trace.py',
                  root / 'extracted/full/files/BTL_11.D')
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


def _refresh_incremental_code_gaps(result: dict, changed_files: set[str], root: Path) -> None:
    """Recompute gap statistics and candidates only for files with new coverage."""
    discovery = result.get("discovery")
    code_gaps = discovery.get("code_gaps") if isinstance(discovery, dict) else None
    if not isinstance(code_gaps, dict):
        return
    affected = sorted(changed_files & GAME_NAMES & set(code_gaps))
    if not affected:
        return

    from . import queue_discovery, queue_priority

    metadata_path = root / "reference" / "ghidra_function_discovery.json"
    ghidra_ranges: dict[str, list[tuple[int, int]]] = defaultdict(list)
    if metadata_path.is_file():
        metadata = json.loads(metadata_path.read_text(encoding="utf-8"))
        for file_record in metadata.get("files", []):
            file_name = file_record.get("file")
            for function in file_record.get("functions", []):
                body_ranges = function.get("body_ranges") or [{
                    "file_start": function["file_start"],
                    "file_end": function["file_end"],
                }]
                for body_range in body_ranges:
                    body_start = body_range["file_start"]
                    body_end = body_range["file_end"]
                    ghidra_ranges[file_name].append((
                        int(body_start, 0) if isinstance(body_start, str) else int(body_start),
                        int(body_end, 0) if isinstance(body_end, str) else int(body_end),
                    ))

    for file_name in affected:
        data_path = root / "extracted" / "full" / "files" / file_name
        data = data_path.read_bytes()
        old_items = [
            item for item in result.get("queue", [])
            if item["file"] == file_name and item.get("kind") != "unclaimed_code_gap"
        ]
        result["queue"] = [
            item for item in result.get("queue", [])
            if not (item["file"] == file_name and item.get("kind") == "unclaimed_code_gap")
        ]
        screened = queue_priority.screened_spans(root, {file_name: data})
        pointer_ranges = [
            (int(table["start"], 16), int(table["end_exclusive"], 16))
            for table in discovery.get("pointer_tables", [])
            if table.get("file") == file_name
        ]

        entries = {int(item["offset"], 16) for item in old_items}
        # Match queue_discovery.augment: accepted spans cover bytes, while
        # known entry fences come from queued roots and screened span starts.
        # Adding accepted starts here changes CFG extents and gap statistics.
        entries.update(span.start for span in screened)
        for start, end in pointer_ranges:
            entries.update((start, end))

        table_roots = {
            int(item["offset"], 16) for item in old_items
            if item.get("kind") in {"indirect_table_target", "indexed_dispatch_target"}
        }
        covered = list(queue_discovery._accepted_ranges(result, file_name, len(data)))
        covered.extend((span.start, span.end) for span in screened)
        covered.extend(pointer_ranges)
        for item in old_items:
            start = int(item["offset"], 16)
            extent = queue_priority.decoded_cfg_extent(data, start, entries)
            if extent and extent.complete:
                covered.append((start, extent.end))

        gaps = queue_discovery._uncovered_intervals(len(data), covered)
        candidates, scanned = queue_discovery._gap_candidates(
            file_name, data, gaps, entries, pointer_ranges,
            ghidra_ranges.get(file_name, []), table_roots,
        )
        items_by_key = {
            (item["file"], int(item["offset"], 16)): item
            for item in result.get("queue", [])
        }
        for candidate in candidates:
            call_sites = candidate.get("call_sites", ())
            call_evidence = (
                f"; repeated direct-call root with {len(call_sites)} aligned call sites "
                f"{', '.join(f'+0x{site:X}' for site in call_sites[:12])}"
                if call_sites else ""
            )
            evidence = (
                f"unclaimed gap [0x{candidate['gap_start']:X},0x{candidate['gap_end']:X}); "
                f"clean terminal CFG [0x{candidate['start']:X},0x{candidate['end']:X}), "
                f"{candidate['length']} bytes, {candidate['instruction_count']} instructions; "
                f"entry support={'validated table root' if candidate['table_root'] else 'incoming direct-call XREF'}"
                f"{call_evidence}; heuristic candidate, ownership needs review"
            )
            queue_discovery._add_candidate(
                items_by_key, file_name, candidate["start"], "unclaimed_code_gap",
                evidence, candidate["first_instruction"],
            )
        result["queue"] = sorted(
            items_by_key.values(),
            key=lambda item: (item.get("priority", 70), item["file"], int(item["offset"], 16)),
        )
        code_gaps[file_name] = {
            "uncovered_intervals": len(gaps),
            "uncovered_bytes": sum(end - start for start, end in gaps),
            "even_offsets_scanned": scanned,
            "candidate_entries_added": sum(
                1 for item in result["queue"]
                if item["file"] == file_name and item.get("kind") == "unclaimed_code_gap"
            ),
        }

    discovery["new_gap_candidates"] = sum(
        1 for item in result.get("queue", []) if item.get("kind") == "unclaimed_code_gap"
    )


def _apply_manifest_additions(result: dict, additions: list[dict], root: Path | None = None) -> dict:
    """Advance accepted coverage without rescanning immutable executable bytes."""
    from .queue_discovery import _ghidra_body_ranges
    if not additions:
        return result
    root = root or REPO_ROOT
    ranges: dict[str, list[tuple[int, int]]] = defaultdict(list)
    accepted = result.setdefault("accepted_coverage", [])
    for unit in additions:
        for start, end in code_ranges(unit):
            ranges[unit["file"]].append((start, end))
            accepted.append({
                "file": unit["file"], "start": hex(start), "end_exclusive": hex(end),
                "status": "enrolled_exclude_from_assignment",
                "evidence": unit.get("authored_source", f"src manifest: {unit['id']}"),
            })
    ghidra_spans: dict[tuple[str, int], list[tuple[int, int]]] = {}
    metadata_path = root / "reference" / "ghidra_function_discovery.json"
    if metadata_path.is_file():
        metadata = json.loads(metadata_path.read_text(encoding="utf-8"))
        for file_record in metadata.get("files", []):
            file_name = file_record.get("file")
            for function in file_record.get("functions", []):
                ghidra_spans[(file_name, int(function["file_start"]))] = _ghidra_body_ranges(function)
    retained = []
    for item in result.get("queue", []):
        offset = int(item["offset"], 16)
        if item.get("kind") == "ghidra_function" and (item["file"], offset) in ghidra_spans:
            covered = any(
                item["file"] == file_name and body_start < end and start < body_end
                for file_name, spans in ranges.items() for start, end in spans
                for body_start, body_end in ghidra_spans[(item["file"], offset)]
            )
        else:
            covered = any(
                item["file"] == file_name and start <= offset < end
                for file_name, spans in ranges.items() for start, end in spans
            )
        if not covered:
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
        if isinstance(ghidra, dict) and metadata_path.is_file():
            # Recompute the candidate counters from the remaining queue and
            # complete catalog. This mirrors _merge_ghidra_functions without
            # re-indexing any executable or rescanning other files.
            catalog_keys = {
                (record["file"], int(function["file_start"]))
                for record in metadata.get("files", [])
                for function in record.get("functions", [])
            }
            queue_by_key = {
                (item["file"], int(item["offset"], 16)): item
                for item in result.get("queue", [])
            }
            ghidra["new_queue_candidates"] = sum(
                1 for key in catalog_keys
                if key in queue_by_key and queue_by_key[key].get("kind") == "ghidra_function"
            )
            ghidra["merged_existing_candidates"] = sum(
                1 for key in catalog_keys
                if key in queue_by_key
                and queue_by_key[key].get("kind") != "ghidra_function"
                and queue_by_key[key].get("ghidra")
            )
            accepted_by_file: dict[str, list[tuple[int, int]]] = defaultdict(list)
            for item in result.get("accepted_coverage", []):
                if item.get("status", "").startswith(("enrolled", "already_matched")):
                    start, end = item.get("start"), item.get("end_exclusive", item.get("end"))
                    if start is not None and end is not None:
                        accepted_by_file[item["file"]].append((
                            int(start, 16) if isinstance(start, str) else int(start),
                            int(end, 16) if isinstance(end, str) else int(end),
                        ))
            ghidra["skipped_accepted_overlap"] = sum(
                1 for (file_name, _), body_ranges in ghidra_spans.items()
                if any(body_start < high and low < body_end
                       for body_start, body_end in body_ranges
                       for low, high in accepted_by_file.get(file_name, []))
            )
        _refresh_incremental_code_gaps(result, set(ranges), root)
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
        code_map_path = root / "reference" / "code_map.json"
        if code_map_path.is_file():
            _check_code_map_bindings(root, json.loads(code_map_path.read_text(encoding="utf-8")))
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
    # Enrollment reserves each declared code range; an interior label cannot
    # become another unit. Gate receipts carry the separate proof of matching.
    for unit in manifest.get("assembly_units", []):
        for start, end in code_ranges(unit):
            entries = [e for e in entries if not (
                e["file"] == unit["file"] and start <= int(e["offset"], 16) < end
            )]
            accepted_coverage.append({
                "file": unit["file"], "start": hex(start), "end_exclusive": hex(end),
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
    result = augment_to_fixed_point(ROOT, result, corpus=blob)
    attach_track_d(result, blob, ROOT)
    attach_track_c2(result, blob, ROOT)
    attach_track_e(result, ROOT)
    return result



class TrackC2Rejected(ValueError):
    """A callback cannot be represented as a safe independent queue body."""


class TrackC2Image:
    """Rebuild callback bodies from hash-bound map evidence and canonical bytes.

    A direct branch to a separately established function or callback is a
    tail exit. Other branch targets stay in the body. An entire disjoint
    code alone is reserved, as in Track D2.
    """

    def __init__(self, image, blob, catalog_record, manifest):
        from .function_census import _strict_decoder
        name = image['file']
        if name.replace('\\', '/').rsplit('/', 1)[-1].upper() in VENDOR_NAMES:
            raise ValueError('Track C2 vendor image is protected')
        if (sha(blob) != image.get('sha256') or catalog_record.get('input_sha256') != image.get('sha256')
                or int(catalog_record.get('file_length', -1)) != len(blob)):
            raise ValueError(f'Track C2 image or catalog SHA-256 mismatch: {name}')
        self.image, self.blob, self.base = image, blob, image['load_base']
        self.starts = {pc - self.base for pc in image['instruction_starts']}
        self.entries = {e['file_offset']: e for e in image['entries']}
        resolution = image.get('record_callback_resolution', {})
        self.edges = {e['id']: e for e in resolution.get('possible_edges', [])}
        self.bindings = {b['id']: b for b in resolution.get('bindings', [])}
        self.functions = {e['file_offset'] for e in image['entries']
                          if 'function' in e.get('kinds', []) or e.get('record_callback_edge_ids')}
        self.claimed_ranges = []
        self.gap_entries = matched_entries(manifest, name)
        self.alternate_units = {}
        units = list(manifest.get('assembly_units', []))
        if manifest.get('pilot'):
            units.append(manifest['pilot'])
        for unit in units:
            if unit.get('file') == name:
                self.claimed_ranges.extend((a, b, unit.get('id')) for a, b in code_ranges(unit))
                self.functions.add(unit.get('primary_entry', unit['start']))
                for entry in unit.get('entries', []):
                    if 'ranges' in unit and entry != unit['primary_entry']:
                        self.alternate_units[entry] = unit
        self.catalog = bytearray(len(blob))
        for function in catalog_record.get('functions', []):
            for part in function.get('body_ranges') or [
                    {'file_start': function['file_start'], 'file_end': function['file_end']}]:
                lo, hi = int(part['file_start']), int(part['file_end'])
                if lo < 0 or hi > len(blob) or lo >= hi:
                    raise ValueError('invalid Track C2 catalog body')
                self.catalog[lo:hi] = b'\x01' * (hi - lo)
        self.kinds = [None] * len(blob)
        for region in image['regions']:
            lo, hi = region['start'], region['end']
            if lo < 0 or hi > len(blob) or lo >= hi or any(x is not None for x in self.kinds[lo:hi]):
                raise ValueError('invalid Track C2 region partition')
            self.kinds[lo:hi] = [region['kind']] * (hi - lo)
        if any(x is None for x in self.kinds):
            raise ValueError('incomplete Track C2 region partition')
        self.decoder = _strict_decoder()
        self.decoded = {}
        self.checked_bindings = set()

    def _instruction(self, offset):
        if offset not in self.decoded:
            window = self.blob[offset:min(offset + 22, len(self.blob))] + bytes(16)
            self.decoded[offset] = next(self.decoder.disasm(window, self.base + offset, count=1), None)
        return self.decoded[offset]

    def _check_evidence_bytes(self, offset, encoded):
        try:
            raw = bytes.fromhex(encoded)
        except (TypeError, ValueError) as exc:
            raise ValueError('invalid Track C2 registration evidence') from exc
        if type(offset) is not int or not raw or offset < 0 or self.blob[offset:offset + len(raw)] != raw:
            raise ValueError('Track C2 registration evidence differs from canonical image')

    def body(self, target, *, ignore_unit_id=None):
        from capstone import m68k_const as m68k
        from .code_map import RECORD_CALLBACK_LAYOUTS, strict_block
        from .track_d import _target, inspect_body
        entry = self.entries.get(target)
        edge_ids = entry.get('record_callback_edge_ids', []) if entry else []
        if not edge_ids or target not in self.starts:
            raise TrackC2Rejected('target lacks mapped callback evidence')
        evidence_ranges = None
        for edge_id in edge_ids:
            edge = self.edges.get(edge_id)
            binding = self.bindings.get(edge.get('binding_id')) if edge else None
            if (not edge or not binding or edge.get('target_file_offset') != target
                    or edge.get('image_sha256') != self.image['sha256']
                    or binding.get('image_sha256') != self.image['sha256']
                    or edge.get('status') != 'POSSIBLE_TARGET_CFG_VERIFIED'
                    or binding.get('status') != 'REGISTRATION_PATHS_VERIFIED'
                    or not binding.get('primary_verified') or not binding.get('secondary_verified')
                    or edge.get('helper_file_offset') not in (binding['primary_helper_file_offset'], binding['secondary_helper_file_offset'])
                    or edge.get('scheduler_call_file_offset') != binding['scheduler_call_file_offset']):
                raise ValueError('Track C2 callback registration evidence is inconsistent')
            for offset_key, bytes_key in (('producer_file_offset', 'producer_instruction_bytes'),
                                          ('call_file_offset', 'call_instruction_bytes')):
                self._check_evidence_bytes(edge[offset_key], edge[bytes_key])
                if edge[offset_key] not in self.starts:
                    raise ValueError('Track C2 registration is not mapped')
            if binding['id'] not in self.checked_bindings:
                pool = binding['scheduler_pool_file_offset']
                layout = next((candidate for candidate in RECORD_CALLBACK_LAYOUTS
                               if candidate['pool'] == binding.get('pool_address')
                               and pool + candidate['call_offset'] == binding['scheduler_call_file_offset']
                               and pool + candidate['primary_offset'] == binding['primary_helper_file_offset']
                               and pool + candidate['secondary_offset'] == binding['secondary_helper_file_offset']
                               and candidate['scheduler'].hex() == binding['scheduler_instruction_bytes']
                               and candidate['primary'].hex() == binding['primary_instruction_bytes']
                               and candidate['secondary'].hex() == binding['secondary_instruction_bytes']), None)
                if layout is None:
                    raise ValueError('Track C2 scheduler or helper layout is not proven')
                for offset_key, bytes_key in (('scheduler_pool_file_offset', 'scheduler_instruction_bytes'),
                                              ('primary_helper_file_offset', 'primary_instruction_bytes'),
                                              ('secondary_helper_file_offset', 'secondary_instruction_bytes')):
                    start = binding[offset_key]
                    encoded = binding[bytes_key]
                    self._check_evidence_bytes(start, encoded)
                    for insn in strict_block(self.blob, start, start + len(bytes.fromhex(encoded)),
                                             self.base, self.decoder):
                        off = insn.address - self.base
                        if off not in self.starts or any(k != 'code' for k in self.kinds[off:off + insn.size]):
                            raise ValueError('Track C2 scheduler or helper is not mapped code')
                self.checked_bindings.add(binding['id'])
            producer = self._instruction(edge['producer_file_offset'])
            call = self._instruction(edge['call_file_offset'])
            if (producer is None or producer.mnemonic != 'lea.l' or producer.size != 6
                    or producer.operands[0].address_mode != m68k.M68K_AM_ABSOLUTE_DATA_LONG
                    or producer.op_str.split(',')[-1].strip() != 'a1'
                    or int(producer.operands[0].imm) - self.base != target
                    or edge['producer_file_offset'] + producer.size != edge['call_file_offset']
                    or call is None or call.mnemonic.lower().split('.', 1)[0] not in ('bsr', 'jsr')
                    or _target(call, self.base) != edge['helper_file_offset']):
                raise ValueError('Track C2 producer does not register this callback')
            candidate_ranges = edge.get('cfg_ranges')
            if not isinstance(candidate_ranges, list) or not candidate_ranges:
                raise ValueError('Track C2 callback CFG ranges are missing')
            if evidence_ranges is not None and evidence_ranges != candidate_ranges:
                raise ValueError('Track C2 callback CFG evidence disagrees')
            evidence_ranges = candidate_ranges
        pending, decoded = [target], {}
        while pending:
            offset = pending.pop()
            if offset in decoded:
                continue
            if offset < 0 or offset >= len(self.blob) or offset & 1 or offset not in self.starts:
                raise TrackC2Rejected('control flow is not a mapped instruction boundary')
            insn = self._instruction(offset)
            if (insn is None or insn.address != self.base + offset or insn.size <= 0 or insn.size & 1
                    or insn.mnemonic.lower() in ('dc.w', 'illegal')
                    or not any(lo <= offset and offset + insn.size <= hi for lo, hi in evidence_ranges)
                    or any(kind != 'code' for kind in self.kinds[offset:offset + insn.size])):
                raise TrackC2Rejected('invalid or unmapped callback instruction')
            decoded[offset] = insn
            if len(decoded) > 2048:
                raise TrackC2Rejected('callback exceeds decode limit')
            mnemonic = insn.mnemonic.lower().split('.', 1)[0]
            following = offset + insn.size
            if mnemonic in ('trap', 'trapv', 'stop', 'reset'):
                raise TrackC2Rejected('unsupported callback control flow')
            if mnemonic in ('rts', 'rte', 'rtr'):
                continue
            dest = _target(insn, self.base)
            if mnemonic in ('bsr', 'jsr'):
                if dest is None or dest < 0 or dest >= len(self.blob) or dest & 1:
                    raise TrackC2Rejected('unresolved callback call')
                pending.append(following)
            elif mnemonic in ('bra', 'jmp'):
                if dest is None:
                    raise TrackC2Rejected('unresolved callback jump')
                # A direct JMP may leave through a labeled secondary entry.
                # Authenticate the other unit before cutting off traversal.
                alternate = self.alternate_units.get(dest) if mnemonic == 'jmp' else None
                if alternate and alternate.get('id') != ignore_unit_id and dest != target:
                    from .track_d import check_hashes
                    check_hashes(alternate, self.blob)
                    if dest not in self.starts or self.kinds[dest] != 'code':
                        raise TrackC2Rejected('alternate exit is not mapped code')
                elif dest == target or dest not in self.functions:
                    pending.append(dest)
                elif dest not in self.starts or self.kinds[dest] != 'code':
                    raise TrackC2Rejected('tail exit is not mapped code')
            else:
                if insn.operands and insn.operands[-1].type == m68k.M68K_OP_BR_DISP:
                    if dest is None:
                        raise TrackC2Rejected('unresolved callback branch')
                    if dest == target or dest not in self.functions:
                        pending.append(dest)
                    elif dest not in self.starts or self.kinds[dest] != 'code':
                        raise TrackC2Rejected('branch exit is not mapped code')
                pending.append(following)
        ranges = []
        for offset, insn in sorted(decoded.items()):
            if ranges and ranges[-1][1] == offset:
                ranges[-1][1] += insn.size
            else:
                ranges.append([offset, offset + insn.size])
        if any(any(self.catalog[lo:hi]) for lo, hi in ranges):
            raise TrackC2Rejected('callback code overlaps a catalog body')
        if any(lo < b and a < hi and (ignore_unit_id is None or unit_id != ignore_unit_id)
               for lo, hi, unit_id in self.claimed_ranges for a, b in ranges):
            raise TrackC2Rejected('callback code overlaps a manifest unit')
        entries = sorted({offset for offset in self.entries
                          if any(lo <= offset < hi for lo, hi in ranges)} | {target})
        try:
            cross = inspect_body(self.blob, ranges, entries, self.base, self.starts, code_kinds=self.kinds,
                                 gap_entries=self.gap_entries)
        except ValueError as exc:
            raise TrackC2Rejected(str(exc)) from exc
        pieces = [self.blob[lo:hi] for lo, hi in ranges]
        return {'status': 'COMPLETE_STATIC_CFG; provenance requires review',
                'eligibility': 'PROVENANCE_REVIEW_REQUIRED', 'primary_entry': target,
                'image_sha256': self.image['sha256'], 'callback_edge_ids': sorted(edge_ids),
                'ranges': [{'start': lo, 'end_exclusive': hi, 'sha256': sha(part)}
                           for (lo, hi), part in zip(ranges, pieces)],
                'entries': entries, 'cross_range_edges': cross,
                'length': sum(map(len, pieces)), 'sha256': sha(b''.join(pieces))}



def validate_track_c2_unit(unit: dict, context: TrackC2Image) -> dict:
    """Require the manifest to match current independently proved callback bytes."""
    evidence = unit.get('track_c2')
    if not isinstance(evidence, dict) or set(evidence) != {'callback_edge_ids'}:
        raise ValueError('Track C2 unit requires exact callback edge identities')
    primary = unit.get('primary_entry')
    if type(primary) is not int:
        raise ValueError('Track C2 unit requires a primary entry')
    body = context.body(primary, ignore_unit_id=unit.get('id'))
    expected = {'start': body['ranges'][0]['start'],
                'end_exclusive': body['ranges'][-1]['end_exclusive'],
                'length': body['length'], 'sha256': body['sha256'],
                'image_sha256': body['image_sha256'], 'primary_entry': body['primary_entry']}
    if any(unit.get(key) != value for key, value in expected.items()):
        raise ValueError('Track C2 unit differs from the proved callback body')
    if evidence['callback_edge_ids'] != body['callback_edge_ids']:
        raise ValueError('Track C2 unit differs from callback registration evidence')
    if len(body['ranges']) > 1 or len(body['entries']) > 1:
        for key in ('ranges', 'entries', 'cross_range_edges'):
            if unit.get(key) != body[key]:
                raise ValueError('Track C2 disjoint or multi-entry evidence differs')
    elif 'ranges' in unit:
        raise ValueError('single-entry contiguous Track C2 unit must use a normal span')
    return body

def attach_track_c2(result: dict, corpus: dict[str, bytes], root: Path) -> None:
    """Add new callback identities without changing historical queue items."""
    map_path = root / 'reference' / 'code_map.json'
    raw_map = map_path.read_bytes()
    map_sha256 = sha(raw_map)
    code_map = json.loads(raw_map)
    _check_code_map_bindings(root, code_map)
    catalog = json.loads((root / 'reference' / 'ghidra_function_discovery.json').read_text(encoding='utf-8'))
    manifest = json.loads((root / 'reference' / 'manifest.json').read_text(encoding='utf-8'))
    by_name = {item['file']: item for item in catalog['files']}
    present = {(item['file'], int(item['offset'], 16)) for item in result['queue']}
    added = []
    for image in code_map['images']:
        name = image['file']
        callback_entries = [entry for entry in image.get('entries', []) if entry.get('record_callback_edge_ids')]
        if not callback_entries:
            continue
        if name not in corpus or name not in by_name:
            raise ValueError(f'Track C2 callback in non-game image: {name}')
        context = TrackC2Image(image, corpus[name], by_name[name], manifest)
        for entry in callback_entries:
            target = entry['file_offset']
            if (name, target) in present:
                continue
            try:
                body = context.body(target)
            except TrackC2Rejected:
                continue
            body['code_map_sha256'] = map_sha256
            added.append({'file': name, 'offset': f'0x{target:X}', 'kind': 'track_c2_callback',
                          'ownership': 'unknown', 'priority': 60,
                          'first_instruction': context._instruction(target).mnemonic.lower(),
                          'evidence': ['strict callback registration and CFG; game ownership requires review'],
                          'track_c2': body})
            present.add((name, target))
    result['queue'].extend(added)
    result['queue'].sort(key=lambda item: (item['priority'], item['file'], int(item['offset'], 16)))
    result['method'] += '; Track C2 uses hash-bound record-callback evidence with mapped direct tail exits'

def attach_track_d(result: dict, corpus: dict[str, bytes], root: Path) -> None:
    """Add strict map evidence without changing single-range queue identities."""
    from .track_d import check_hashes
    code_map = json.loads((root / "reference" / "code_map.json").read_text(encoding="utf-8"))
    _check_code_map_bindings(root, code_map)
    indexed = {(item["file"], int(item["offset"], 16)): item for item in result["queue"]}
    accepted = defaultdict(list)
    for item in result.get("accepted_coverage", []):
        if item.get("status", "").startswith(("enrolled", "already_matched")):
            def offset(value):
                return int(value, 0) if isinstance(value, str) else int(value)
            accepted[item["file"]].append((offset(item["start"]), offset(item["end_exclusive"])))
    for image in code_map["images"]:
        name = image["file"]
        if name not in corpus:
            if image.get("track_d_bodies"):
                raise ValueError(f"Track D map includes non-game image {name}")
            continue
        if sha(corpus[name]) != image["sha256"]:
            raise ValueError(f"Track D map image hash mismatch: {name}")
        for body in image.get("track_d_bodies", []):
            item = indexed.get((name, body["primary_entry"]))
            if item is None:
                continue  # Enrolled bodies remain excluded from the queue.
            unit = {"file": name, "start": body["ranges"][0]["start"], "primary_entry": body["primary_entry"],
                    "end_exclusive": body["ranges"][-1]["end_exclusive"],
                    "ranges": body["ranges"], "entries": [e["offset"] for e in body["entries"]],
                    "image_sha256": body["image_sha256"], "sha256": body["sha256"], "length": body["length"]}
            declared = check_hashes(unit, corpus[name])
            overlaps = sorted((a, b) for a, b in accepted[name]
                              if any(lo < b and a < hi for lo, hi in declared))
            item["track_d"] = dict(body, eligibility=("BLOCKED_ENROLLED_RANGE_OVERLAP" if overlaps
                                                        else "PROVENANCE_REVIEW_REQUIRED"),
                                   enrolled_range_overlaps=[list(pair) for pair in overlaps])


def attach_track_e(result: dict, root: Path) -> None:
    """Queue supported BTL vector CFGs under the observed resident context."""
    from . import track_e
    path = root / 'reference/code_map.json'
    raw = path.read_bytes()
    code_map = json.loads(raw)
    if 'track_e' not in code_map:
        return
    _check_code_map_bindings(root, code_map)
    com, blob, _, _ = track_e.load_inputs(root)
    if 'track_f' in code_map:
        from . import track_f
        present = {int(e['offset'], 16) for e in result['queue'] if e['file'] == track_e.COM}
        spans = [(int(e['start'], 0), int(e['end_exclusive'], 0))
                 for e in result['accepted_coverage'] if e['file'] == track_e.COM]
        for start, end in track_f.BODIES.items():
            if start in present or any(start < b and a < end for a, b in spans):
                continue
            if start not in code_map['track_f']['targets']:
                raise ValueError('missing Track F root')
            result['queue'].append(dict(file=track_e.COM, offset=f'0x{start:X}',
                kind='track_f_handler', priority=55, ownership='unknown',
                first_instruction=decode_prefix(com, start),
                evidence=['COM_11 trace-bound handler ' + track_f.BOOT_HASH]))
        if 'victory' in code_map:
            from . import victory_trace
            proof = json.loads((root / victory_trace.PROOF).read_bytes())
            edges = victory_trace.resolve(track_e.COM, com, blob, proof)
            evidence = json.loads((root / track_f.EVIDENCE).read_bytes())
            track_f.resolve(track_e.COM, com, blob, evidence)
            image = next(i for i in code_map['images'] if i['file'] == track_e.COM)
            starts = {pc - track_f.RAM for pc in image['instruction_starts']}
            for ranges, roots in track_f.contextual_roots(com, evidence, edges):
                if not starts.issuperset(roots):
                    raise ValueError('missing COM_11 mapped resume')
                for start, end in ranges:
                    if start in present or any(start < b and a < end for a, b in spans):
                        continue
                    if start not in starts:
                        raise ValueError('unmapped COM_11 range')
                    result['queue'].append(dict(file=track_e.COM, offset=f'0x{start:X}',
                        kind='battle_resume', priority=55, ownership='unknown',
                        first_instruction=decode_prefix(com, start),
                        evidence=[f'COM_11 static path from +0x{roots[0]:X}. Review boundaries.']))
    existing = {(item['file'], int(item['offset'], 16)) for item in result['queue']}
    as_offset = lambda value: int(value, 0) if isinstance(value, str) else int(value)
    from . import scenario_one
    manifest = json.loads((root / 'reference/manifest.json').read_bytes())
    com10, btl10, _, _ = scenario_one.load_inputs(root)
    spans = [span for unit in manifest['assembly_units'] if unit['file'] == scenario_one.COM
             for span in code_ranges(unit)]
    for start, end in scenario_one.RANGES.items():
        if (scenario_one.COM, start) in existing or any(start < b and a < end for a, b in spans):
            continue
        result['queue'].append(dict(file=scenario_one.COM, offset=f'0x{start:X}',
            kind='scenario_one_actor', priority=55, ownership='unknown',
            first_instruction=decode_prefix(com10, start),
            evidence=['COM_10 contextual actor CFG ' + scenario_one.EVIDENCE_HASH]))
    for pair, blob in ((track_e, blob), (scenario_one, btl10)):
        enrolled = [(u['start'], u['end_exclusive']) for u in manifest['assembly_units']
                    if u['file'] == pair.BTL]
        accepted = [(as_offset(item['start']), as_offset(item['end_exclusive']))
                    for item in result.get('accepted_coverage', []) if item['file'] == pair.BTL]
        for body in code_map[pair.MAP_KEY]['bodies']:
            start, end = body['start'], body['end_exclusive']
            if (pair.BTL, start) in existing or any(start < b and a < end for a, b in accepted + enrolled):
                continue
            if sha(blob[start:end]) != body['sha256'] or body['image_sha256'] != pair.BTL_HASH:
                raise ValueError('Track E queue body hash mismatch')
            evidence = dict(body, code_map_sha256=sha(raw))
            result['queue'].append({'file': pair.BTL, 'offset': f'0x{start:X}',
                                    'kind': 'track_e_battle_vector', 'ownership': 'unknown', 'priority': 55,
                                    'first_instruction': decode_prefix(blob, start),
                                    'evidence': ['contextual vector CFG; ownership and residency require review'],
                                    'track_e': evidence})
    result['queue'].sort(key=lambda item: (item['priority'], item['file'], int(item['offset'], 16)))
    result['method'] += '; Track E adds conditional, hash-bound BTL vectors'


def _check_code_map_bindings(root: Path, code_map: dict) -> None:
    paths = ("reference/inventory.json", "reference/ghidra_function_discovery.json",
                     "reference/function_census.json", "reference/manifest.json",
                     "tools/code_map.py", "tools/track_d.py")
    if 'scenario_one' in code_map:
        paths += ('tools/scenario_one.py', 'reference/scenario_one_evidence.json')
    if 'victory' in code_map:
        paths += ('tools/victory_trace.py', 'reference/victory_evidence.json')
    if 'combat' in code_map:
        paths += ('tools/combat_trace.py', 'reference/combat_evidence.json')
    if 'track_f' in code_map:
        paths += ('tools/track_f.py', 'reference/track_f_evidence.json')
    if 'track_e' in code_map:
        paths += ('tools/track_e.py', 'tools/verify_boot_trace.py', 'reference/track_e_evidence.json')
    for relative in paths:
        if code_map.get("inputs", {}).get(relative) != sha((root / relative).read_bytes()):
            raise ValueError(f"stale Track D code-map input: {relative}")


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
