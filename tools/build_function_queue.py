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
from collections import defaultdict, deque
from pathlib import Path

from .inventory import read_extent
from .iso9660 import parse_iso

ROOT = Path(__file__).resolve().parents[1]
INVENTORY = ROOT / "reference" / "inventory.json"
PATHS = ROOT / "config" / "local.paths.json"
OUTPUT = ROOT / "reference" / "function_queue.json"
GAME_NAMES = {"SRUN_A.P", "SRUN_M.PRG", "SRUN_S.PRG", "SRUN_X.P"}
OVERLAY_RUNTIME_BASE = 0xFF0000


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
    parser.add_argument("--check", action="store_true", help="verify the saved candidate inventory without rewriting it")
    args = parser.parse_args()
    result = build()
    if args.check:
        if not args.output.exists() or json.loads(args.output.read_text(encoding="utf-8")) != result:
            parser.exit(1, "candidate inventory is stale; regenerate with python -m tools.build_function_queue\n")
        print(f"candidate inventory current: {len(result['queue'])} entries")
        return
    args.output.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    print(f"wrote {args.output}: {len(result['queue'])} entries across {len(result['coverage'])} files")


if __name__ == "__main__":
    main()
