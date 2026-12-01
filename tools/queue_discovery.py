"""Discover indirect handlers and conservative unclaimed-code candidates.

This module augments the direct-call inventory. A discovered entry is only a
candidate: pointer-table membership or a clean CFG does not prove authorship.
Suspected shared/vendor code stays preserved and is ranked by the existing
exact-byte and instruction-template checks before any review.
"""
from __future__ import annotations

import argparse
import json
import math
from collections import defaultdict
from pathlib import Path

from . import queue_priority

CORE_FILES = ("SRUN_A.P", "SRUN_M.PRG", "SRUN_S.PRG", "SRUN_X.P")
SUB_FILE = "SRUN_S.PRG"
MAIN_BASE = 0xFF0000
SUB_BASE = 0x010000
MIN_POINTER_ENTRIES = 4
MIN_POINTER_TARGETS = 4
MIN_GAP_BYTES = 24
MIN_GAP_INSTRUCTIONS = 6
MAX_GAP_BODY = 2048
ALGORITHM_VERSION = 11


def _runtime_base(file_name: str, data: bytes) -> int | None:
    """Return a verified overlay load base, or None for an unknown layout."""
    if file_name == SUB_FILE:
        return SUB_BASE
    if len(data) >= 14 and data[4:14] == bytes.fromhex("41fafffa43f900ff0000"):
        return MAIN_BASE
    return None


def _runtime_target(file_name: str, value: int, data: bytes) -> int | None:
    base = _runtime_base(file_name, data)
    if base is None:
        return None
    low, high = ((SUB_BASE, 0x014000) if file_name == SUB_FILE
                 else (MAIN_BASE, 0x1000000))
    if not low <= value < high:
        return None
    offset = value - base
    if offset & 1 or offset < 0 or offset + 1 >= len(data):
        return None
    return offset


def scan_absolute_pointer_tables(file_name: str, data: bytes) -> list[dict]:
    """Find aligned runs of plausible 32-bit in-overlay runtime addresses.

    The scan checks both even longword alignments because packed overlay data
    is not guaranteed to begin on a four-byte boundary. A run is only retained
    when it has at least four entries and four distinct in-file targets.
    Target CFG validation happens in ``augment``.
    """
    if _runtime_base(file_name, data) is None:
        return []
    runs: dict[tuple[int, int], dict] = {}
    for alignment in (0, 2):
        current: list[tuple[int, int]] = []

        def finish() -> None:
            if len(current) < MIN_POINTER_ENTRIES:
                return
            unique = {target for _, target in current}
            if len(unique) < MIN_POINTER_TARGETS:
                return
            start = current[0][0]
            end = current[-1][0] + 4
            runs[(start, end)] = {
                "start": start,
                "end": end,
                "targets": [target for _, target in current],
            }

        for offset in range(alignment, len(data) - 3, 4):
            target = _runtime_target(file_name, int.from_bytes(data[offset:offset + 4], "big"), data)
            if target is None:
                finish()
                current.clear()
                continue
            current.append((offset, target))
        finish()
    return [runs[key] for key in sorted(runs)]


def _accepted_ranges(queue_data: dict, file_name: str, size: int) -> list[tuple[int, int]]:
    output = []
    for item in queue_data.get("accepted_coverage", []):
        if item.get("file") != file_name:
            continue
        status = item.get("status", "")
        if not (status.startswith("enrolled") or status.startswith("already_matched")):
            continue
        start = int(item["start"], 16) if isinstance(item.get("start"), str) else int(item["start"])
        end_value = item.get("end_exclusive", item.get("end"))
        if end_value is None:
            continue
        end = int(end_value, 16) if isinstance(end_value, str) else int(end_value)
        if 0 <= start < end <= size:
            output.append((start, end))
    return output


def _merge_intervals(intervals: list[tuple[int, int]], size: int) -> list[tuple[int, int]]:
    merged: list[tuple[int, int]] = []
    for start, end in sorted((max(0, a), min(size, b)) for a, b in intervals if b > a):
        if start >= end:
            continue
        if merged and start <= merged[-1][1]:
            merged[-1] = (merged[-1][0], max(merged[-1][1], end))
        else:
            merged.append((start, end))
    return merged


def _uncovered_intervals(size: int, covered: list[tuple[int, int]]) -> list[tuple[int, int]]:
    output = []
    cursor = 0
    for start, end in _merge_intervals(covered, size):
        if cursor < start:
            output.append((cursor, start))
        cursor = max(cursor, end)
    if cursor < size:
        output.append((cursor, size))
    return output


def _first_instruction(data: bytes, offset: int) -> str | None:
    md = queue_priority._decoder(False)
    insn = next(md.disasm(data[offset:offset + 12], offset, count=1), None)
    if insn is None or insn.mnemonic.lower() == "dc.w":
        return None
    return insn.mnemonic.lower()


def _valid_target_extent(data: bytes, target: int, known_entries: set[int]):
    extent = queue_priority.decoded_cfg_extent(data, target, known_entries)
    if extent is None or not extent.complete or extent.end - target < 4:
        return None
    signature = queue_priority.instruction_signature(data[target:extent.end], target)
    if signature is None:
        return None
    return extent, signature


def _linear_terminal_instruction_count(data: bytes, start: int, end: int) -> int | None:
    """Count a clean linear decode ending exactly at RTS, RTE, or JMP."""
    md = queue_priority._decoder(False)
    pc = start
    count = 0
    final_mnemonic = None
    while pc < end:
        instruction = next(md.disasm(data[pc:min(end, pc + 12)], pc, count=1), None)
        if instruction is None or instruction.address != pc or instruction.size <= 0:
            return None
        if pc + instruction.size > end:
            return None
        final_mnemonic = instruction.mnemonic.lower().split(".", 1)[0]
        count += 1
        pc += instruction.size
    if pc != end or count < 3 or final_mnemonic not in {"rts", "rte", "jmp"}:
        return None
    return count


def _validated_pointer_tables(file_name: str, data: bytes, runs: list[dict],
                              known_entries: set[int]) -> list[dict]:
    raw_targets = {target for run in runs for target in run["targets"]}
    provisional_entries = known_entries | raw_targets
    valid_by_target = {}
    for target in raw_targets:
        valid_by_target[target] = _valid_target_extent(data, target, provisional_entries)

    qualified = []
    for run in runs:
        unique_targets = set(run["targets"])
        valid_targets = sorted(target for target in unique_targets if valid_by_target[target])
        required = max(MIN_POINTER_TARGETS, math.ceil(len(unique_targets) / 2))
        if len(valid_targets) < required:
            continue
        qualified.append({
            **run,
            "unique_target_count": len(unique_targets),
            "validated_targets": valid_targets,
        })
    return qualified


def _queue_key(item: dict) -> tuple[str, int]:
    return item["file"], int(item["offset"], 16)


def _add_candidate(items_by_key: dict, file_name: str, start: int, kind: str,
                   evidence: str, first_instruction: str | None) -> bool:
    key = (file_name, start)
    item = items_by_key.get(key)
    if item is None:
        item = {
            "file": file_name,
            "offset": f"0x{start:X}",
            "kind": kind,
            "ownership": "unknown",
            "priority": 60,
            "evidence": [],
        }
        if first_instruction:
            item["first_instruction"] = first_instruction
        items_by_key[key] = item
        created = True
    else:
        created = False
    if evidence not in item.setdefault("evidence", []):
        item["evidence"].append(evidence)
        item["evidence"].sort()
    return created


def _ghidra_body_ranges(function: dict) -> list[tuple[int, int]]:
    """Parse actual body blocks, falling back to the span for schema-1 entries."""
    ranges = function.get("body_ranges") or [{
        "file_start": function["file_start"], "file_end": function["file_end"],
    }]

    def address(value):
        return int(value, 0) if isinstance(value, str) else int(value)

    return [(address(block["file_start"]), address(block["file_end"])) for block in ranges]


def _merge_ghidra_functions(root: Path, output: dict, items_by_key: dict,
                            by_file: dict[str, set[int]], corpus: dict[str, bytes],
                            ghidra_ranges_by_file: dict[str, list[tuple[int, int]]] | None = None) -> dict:
    """Attach verified Ghidra function/xref evidence without changing queue state."""
    ghidra_ranges_by_file = ghidra_ranges_by_file if ghidra_ranges_by_file is not None else {}
    metadata_path = root / "reference" / "ghidra_function_discovery.json"
    summary = {
        "catalog_sha256": None,
        "files": 0,
        "function_entries": 0,
        "new_queue_candidates": 0,
        "merged_existing_candidates": 0,
        "skipped_accepted_overlap": 0,
    }
    if not metadata_path.is_file():
        return summary
    import hashlib
    metadata_bytes = metadata_path.read_bytes()
    metadata = json.loads(metadata_bytes)
    if metadata.get("schema_version") not in {1, 2} or metadata.get("processor") != "68000:BE:32:default":
        raise ValueError("Ghidra discovery catalog has an unsupported schema or processor")
    summary["catalog_sha256"] = hashlib.sha256(metadata_bytes).hexdigest()

    for file_record in metadata.get("files", []):
        file_name = file_record.get("file")
        if file_name not in corpus:
            raise ValueError(f"Ghidra catalog names an ineligible executable: {file_name}")
        data = corpus[file_name]
        if queue_priority.sha256(data) != file_record.get("input_sha256"):
            raise ValueError(f"Ghidra catalog input hash is stale for {file_name}")
        expected_base = 0x00010000 if file_name == "SRUN_S.PRG" else 0x00FF0000
        expected_start = 0 if file_name == "SRUN_S.PRG" else 0x2A
        try:
            recorded_base = int(str(file_record.get("image_base", "")), 0)
            recorded_start = int(file_record.get("code_start_file_offset", -1))
        except ValueError as exc:
            raise ValueError(f"Ghidra catalog has invalid load metadata for {file_name}") from exc
        if (file_record.get("processor") != "68000:BE:32:default" or
                recorded_base != expected_base or recorded_start != expected_start):
            raise ValueError(f"Ghidra catalog has incorrect processor/base/code start for {file_name}")
        summary["files"] += 1
        accepted = _accepted_ranges(output, file_name, len(data))
        for function in file_record.get("functions", []):
            start = int(function["file_start"])
            end = int(function["file_end"])
            summary["function_entries"] += 1
            if start < expected_start or start & 1 or not start < end <= len(data):
                raise ValueError(f"invalid Ghidra function span {file_name}:[0x{start:X},0x{end:X})")
            body_ranges = _ghidra_body_ranges(function)
            for body_start, body_end in body_ranges:
                if (body_start < expected_start or body_start & 1 or
                        not body_start < body_end <= len(data)):
                    raise ValueError(
                        f"invalid Ghidra body range {file_name}:[0x{body_start:X},0x{body_end:X})"
                    )
                ghidra_ranges_by_file.setdefault(file_name, []).append((body_start, body_end))
            if any(body_start < high and low < body_end
                   for body_start, body_end in body_ranges for low, high in accepted):
                summary["skipped_accepted_overlap"] += 1
                continue
            first_instruction = _first_instruction(data, start)
            if first_instruction is None:
                continue
            xrefs = int(function.get("incoming_xref_count", 0))
            table_reached = bool(function.get("reached_via_switch_or_jump_table", False))
            evidence = (
                f"Ghidra function span [0x{start:X},0x{end:X}); incoming XREFs={xrefs}; "
                f"switch/jump-table reach={'yes' if table_reached else 'not observed'}; "
                "heuristic discovery only, verify CFG boundary and ownership"
            )
            key = (file_name, start)
            item = items_by_key.get(key)
            if item is None:
                _add_candidate(items_by_key, file_name, start, "ghidra_function",
                               evidence, first_instruction)
                item = items_by_key[key]
                summary["new_queue_candidates"] += 1
            else:
                if evidence not in item.setdefault("evidence", []):
                    item["evidence"].append(evidence)
                    item["evidence"].sort()
                if item.get("kind") != "ghidra_function":
                    summary["merged_existing_candidates"] += 1
            item["ghidra"] = {
                "file_end": f"0x{end:X}",
                "function_name": str(function.get("function_name", "")),
                "incoming_xref_count": xrefs,
                "reached_via_switch_or_jump_table": table_reached,
                "switch_or_jump_table_evidence": sorted(
                    str(value) for value in function.get("switch_or_jump_table_evidence", [])
                ),
            }
            by_file[file_name].add(start)
    ghidra_keys = {
        (record["file"], int(function["file_start"]))
        for record in metadata.get("files", [])
        for function in record.get("functions", [])
        if record.get("file") in corpus
    }
    summary["new_queue_candidates"] = sum(
        1 for key in ghidra_keys
        if key in items_by_key and items_by_key[key].get("kind") == "ghidra_function"
    )
    summary["merged_existing_candidates"] = sum(
        1 for key in ghidra_keys
        if key in items_by_key and items_by_key[key].get("kind") != "ghidra_function"
        and items_by_key[key].get("ghidra")
    )
    return summary


def _call_roots_in_gaps(file_name: str, data: bytes,
                        gaps: list[tuple[int, int]]) -> dict[int, tuple[int, ...]]:
    """Recover repeated direct-call roots whose callers are in unclaimed gaps.

    The original direct-CFG inventory only follows calls from seeded roots, so
    call destinations in otherwise-unclaimed caller regions can be missed.
    Require at least two aligned call encodings to the same in-gap target, and
    leave full CFG, uniqueness, and ownership review to the normal pipeline.
    """
    import capstone
    from capstone import m68k_const as m68k

    sites_by_target: dict[int, set[int]] = defaultdict(set)
    runtime_base = _runtime_base(file_name, data)
    md = queue_priority._decoder(True)
    gap_membership = lambda target: any(start <= target < end for start, end in gaps)
    for gap_start, gap_end in gaps:
        offset = gap_start + (gap_start & 1)
        while offset + 2 <= gap_end:
            opcode = int.from_bytes(data[offset:offset + 2], "big")
            target = None
            if opcode >> 8 == 0x61:  # BSR.B / BSR.W (68000)
                displacement = opcode & 0xFF
                if displacement == 0 and offset + 4 <= gap_end:
                    displacement = int.from_bytes(data[offset + 2:offset + 4], "big", signed=True)
                elif displacement == 0xFF:
                    displacement = None  # BSR.L is not available on 68000.
                elif displacement & 0x80:
                    displacement -= 0x100
                if displacement is not None:
                    target = offset + 2 + displacement
            elif opcode == 0x4EBA and offset + 4 <= gap_end:  # JSR d16(PC)
                displacement = int.from_bytes(data[offset + 2:offset + 4], "big", signed=True)
                target = offset + 2 + displacement
            elif opcode in {0x4EB8, 0x4EB9} and runtime_base is not None:
                width = 2 if opcode == 0x4EB8 else 4
                if offset + 2 + width <= gap_end:
                    value = int.from_bytes(data[offset + 2:offset + 2 + width], "big")
                    if width == 2 and value & 0x8000:
                        value |= 0xFF0000
                    target = _runtime_target(file_name, value, data)
            # The aligned opcode pattern may occur inside an instruction
            # operand. Validate the candidate instruction and its decoded
            # destination before treating it as caller evidence.
            if target is not None:
                insn = next(md.disasm(data[offset:min(gap_end, offset + 12)], offset, count=1), None)
                if insn is None or insn.address != offset:
                    target = None
                else:
                    mnemonic = insn.mnemonic.lower().split(".", 1)[0]
                    decoded_target = None
                    if mnemonic == "bsr":
                        decoded_target = queue_priority._branch_target(insn, capstone)
                    elif mnemonic == "jsr" and insn.operands:
                        operand = insn.operands[-1]
                        if operand.type == m68k.M68K_OP_MEM:
                            if operand.address_mode == m68k.M68K_AM_PCI_DISP:
                                decoded_target = insn.address + 2 + int(operand.mem.disp)
                            elif (runtime_base is not None
                                  and operand.address_mode in {
                                      m68k.M68K_AM_ABSOLUTE_DATA_LONG,
                                      m68k.M68K_AM_ABSOLUTE_DATA_SHORT,
                                  }):
                                value = int(operand.imm)
                                if operand.address_mode == m68k.M68K_AM_ABSOLUTE_DATA_SHORT and value & 0x8000:
                                    value |= 0xFF0000
                                decoded_target = _runtime_target(file_name, value, data)
                    if decoded_target != target:
                        target = None
            if (target is not None and target % 2 == 0
                    and 0 <= target < len(data) and gap_membership(target)):
                sites_by_target[target].add(offset)
            offset += 2
    return {
        target: tuple(sorted(sites))
        for target, sites in sites_by_target.items()
        if len(sites) >= 2
    }


def _bounded_indexed_slots(data: bytes, insn, operand, preceding: list, runtime_base):
    """Resolve a masked/scaled index into fixed-width BRA/JMP instruction slots.

    Accept only a contiguous local ANDI/shift/LEA sequence. Unknown index
    bounds, register writes, table encodings, or non-68000 scale factors remain
    unresolved. In particular, nearby data is never assumed to be offsets.
    """
    from capstone import m68k_const as m68k
    from .build_function_queue import direct_target

    index = operand.mem.index_reg
    if not m68k.M68K_REG_D0 <= index <= m68k.M68K_REG_D7 or operand.mem.scale not in (0, 1):
        return None
    bound = None
    stride = 1
    base = None
    for previous in preceding:
        mnemonic = previous.mnemonic.lower().split(".", 1)[0]
        ops = previous.operands
        if (mnemonic == "andi" and len(ops) == 2
                and ops[0].type == m68k.M68K_OP_IMM
                and ops[1].type == m68k.M68K_OP_REG and ops[1].reg == index):
            mask = int(ops[0].imm)
            bound = mask + 1 if 1 <= mask <= 63 and mask & (mask + 1) == 0 else None
            stride = 1
            continue
        if mnemonic == "lea" and len(ops) == 2 and ops[1].reg == operand.mem.base_reg:
            source = ops[0]
            if source.address_mode == m68k.M68K_AM_PCI_DISP:
                base = previous.address + 2 + int(source.mem.disp)
            elif source.address_mode == m68k.M68K_AM_ABSOLUTE_DATA_LONG and runtime_base is not None:
                base = (int(source.imm) & 0xFFFFFF) - runtime_base
            else:
                base = None
            continue
        if bound is None:
            continue
        if (mnemonic in {"lsl", "asl"} and len(ops) == 2
                and ops[0].type == m68k.M68K_OP_IMM
                and ops[1].type == m68k.M68K_OP_REG and ops[1].reg == index
                and 1 <= int(ops[0].imm) <= 2):
            stride *= 1 << int(ops[0].imm)
        elif (mnemonic == "add" and len(ops) == 2
              and all(op.type == m68k.M68K_OP_REG and op.reg == index for op in ops)):
            stride *= 2
        elif mnemonic != "nop":
            # A branch, call, or unknown register write invalidates the local
            # bound. A later ANDI may establish a fresh one.
            bound = None
            base = None
    if bound is None or stride not in (2, 4, 6):
        return None
    if operand.address_mode in {m68k.M68K_AM_PCI_INDEX_8_BIT_DISP,
                                m68k.M68K_AM_PCI_INDEX_BASE_DISP}:
        base = insn.address + 2
    if base is None:
        return None
    start = base + int(operand.mem.disp)
    end = start + bound * stride
    if start & 1 or not 0 <= start < end <= len(data):
        return None
    md = queue_priority._decoder(True)
    targets = []
    for slot in range(start, end, stride):
        branch = next(md.disasm(data[slot:slot + stride], slot, count=1), None)
        if (branch is None or branch.size != stride
                or branch.mnemonic.lower().split(".", 1)[0] not in {"bra", "jmp"}):
            return None
        target = direct_target(branch, runtime_base)
        if target is None or target & 1 or not 0 <= target < len(data) or start <= target < end:
            return None
        targets.append(target)
    return {"start": start, "end": end, "stride": stride, "targets": targets}


def _indexed_dispatch_sites(corpus: dict[str, bytes], queue_data: dict) -> list[dict]:
    """Record indexed JMP/JSR sites that static analysis can see.

    A register-indexed address is not promoted to a target without a recovered
    base and bound. This avoids treating arbitrary neighboring words as a jump
    table. Absolute longword tables are handled by the separate validated scan.
    """
    import capstone
    from capstone import m68k_const as m68k

    indexed_modes = {
        m68k.M68K_AM_AREGI_INDEX_8_BIT_DISP,
        m68k.M68K_AM_AREGI_INDEX_BASE_DISP,
        m68k.M68K_AM_PCI_INDEX_8_BIT_DISP,
        m68k.M68K_AM_PCI_INDEX_BASE_DISP,
    }
    md = capstone.Cs(capstone.CS_ARCH_M68K,
                     capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    md.detail = True
    sites = []
    from .build_function_queue import cfg_calls, direct_target

    for file_name, data in sorted(corpus.items()):
        roots = {int(item["offset"], 16) for item in queue_data.get("queue", [])
                 if item.get("file") == file_name}
        roots.add(0)
        base = _runtime_base(file_name, data)
        if base == MAIN_BASE:
            roots.update((4, 0x2A))
        reachable, _, _ = cfg_calls(data, sorted(roots), base)
        instructions = {}
        ends = defaultdict(list)
        for offset in sorted(reachable):
            decoded = next(md.disasm(data[offset:offset + 12], offset, count=1), None)
            if decoded:
                instructions[offset] = decoded
                ends[offset + decoded.size].append(decoded)
        for offset in sorted(reachable):
            insn = instructions.get(offset)
            if not insn or insn.mnemonic.lower().split(".", 1)[0] not in {"jmp", "jsr"}:
                continue
            operand = next((op for op in insn.operands
                            if op.type == m68k.M68K_OP_MEM and op.address_mode in indexed_modes), None)
            if operand is None:
                continue
            mode = operand.address_mode
            table_base = None
            if mode in {m68k.M68K_AM_PCI_INDEX_8_BIT_DISP,
                        m68k.M68K_AM_PCI_INDEX_BASE_DISP}:
                table_base = insn.address + 2 + int(operand.mem.disp)
                if not 0 <= table_base < len(data):
                    table_base = None
            preceding = []
            cursor = offset
            while len(preceding) < 8 and len(ends.get(cursor, [])) == 1:
                previous = ends[cursor][0]
                preceding.insert(0, previous)
                cursor = previous.address
            resolved = _bounded_indexed_slots(data, insn, operand, preceding, base)
            if resolved:
                masks = [previous.address for previous in preceding
                         if previous.mnemonic.lower().split(".", 1)[0] == "andi"
                         and previous.operands[-1].reg == operand.mem.index_reg]
                mask_start = max(masks)
                # An independent entry or branch into the middle can bypass
                # the mask. A local straight-line predecessor alone is then
                # insufficient to prove the index bound.
                bypass = any(mask_start < entry <= offset for entry in roots)
                for previous in instructions.values():
                    mnemonic = previous.mnemonic.lower().split(".", 1)[0]
                    if mnemonic in {"bsr", "jsr", "lea"}:
                        continue
                    target = direct_target(previous, base)
                    if target is not None and mask_start < target <= offset:
                        bypass = True
                        break
                if bypass:
                    resolved = None
            site = {
                "file": file_name,
                "offset": f"0x{offset:X}",
                "instruction": insn.mnemonic.lower(),
                "operand": insn.op_str,
                "address_mode": int(mode),
                "table_base": f"0x{table_base:X}" if table_base is not None else None,
                "status": "unresolved_index_or_bound",
                "reason": "no statically established index range and table encoding",
            }
            if resolved:
                site.update({
                    "status": "resolved_bounded_instruction_slots",
                    "reason": "contiguous index mask/scale and complete fixed-width BRA/JMP slots",
                    "table_base": f"0x{resolved['start']:X}",
                    "table_end_exclusive": f"0x{resolved['end']:X}",
                    "slot_bytes": resolved["stride"],
                    "targets": [f"0x{target:X}" for target in resolved["targets"]],
                })
            sites.append(site)
    return sites


def _gap_candidates(file_name: str, data: bytes, gaps: list[tuple[int, int]],
                    known_entries: set[int], table_ranges: list[tuple[int, int]],
                    ghidra_ranges: list[tuple[int, int]] | None = None,
                    supported_entries: set[int] | None = None) -> tuple[list[dict], int]:
    """Return disjoint terminal CFG candidates at linear boundaries in uncovered gaps.

    Gap scans are heuristic, so require a start to agree with a sequential
    instruction boundary from the verified left edge and to follow a terminal
    instruction unless another discovery pass established it as an entry.
    Omit conditional-branch targets without independent entry evidence. This
    avoids ranking operand words, ordinary fallthrough blocks, and internal
    branches as standalone functions.
    """
    import capstone

    ghidra_ranges = ghidra_ranges or []
    output = []
    scanned = 0
    prologues = {"link", "movem", "move", "movea", "pea", "lea", "tst", "cmp", "cmpi", "clr", "subq"}
    likely_entries = prologues | {"moveq", "cmpi", "btst", "addq", "jsr", "bsr"}
    # Branch target discovery needs Capstone detail data. With detail disabled,
    # instruction.group(CS_GRP_JUMP) raises CsError and the guarded check below
    # silently misses internal conditional targets (including split blocks
    # that also follow an unconditional branch).
    md = queue_priority._decoder(True)
    direct_call_roots = _call_roots_in_gaps(file_name, data, gaps)
    table_roots = set(supported_entries or ())
    explicit_xrefs = set(direct_call_roots) | table_roots
    independent_entries = set(known_entries) | explicit_xrefs
    for gap_start, gap_end in gaps:
        if gap_end - gap_start < MIN_GAP_BYTES:
            continue
        start = gap_start + (gap_start & 1)
        boundaries = set(independent_entries)
        boundaries.add(gap_end - (gap_end & 1))
        for table_start, table_end in table_ranges:
            boundaries.add(table_start)
            boundaries.add(table_end)
        linear_boundaries: set[int] = set()
        entry_boundaries: set[int] = {start}
        entry_boundaries.update(target for target in explicit_xrefs if gap_start <= target < gap_end)
        internal_branch_targets: set[int] = set()
        cursor = start
        previous_terminates = True
        while cursor < gap_end:
            instruction = next(md.disasm(data[cursor:min(gap_end, cursor + 12)], cursor, count=1), None)
            if instruction is None or instruction.size <= 0 or cursor + instruction.size > gap_end:
                break
            linear_boundaries.add(cursor)
            if previous_terminates or cursor in known_entries:
                entry_boundaries.add(cursor)
            mnemonic = instruction.mnemonic.lower().split(".", 1)[0]
            try:
                is_direct_branch = instruction.group(capstone.CS_GRP_JUMP)
            except capstone.CsError:
                is_direct_branch = False
            if is_direct_branch and mnemonic not in {"bra", "jmp"}:
                target = queue_priority._branch_target(instruction, capstone)
                if target is not None and gap_start <= target < gap_end:
                    internal_branch_targets.add(target)
            previous_terminates = mnemonic in {"rts", "rte", "rtr", "rtd", "bra", "jmp"}
            cursor += instruction.size
        found = []
        for offset in range(start, gap_end - 1, 2):
            scanned += 1
            first = next(md.disasm(data[offset:min(gap_end, offset + 12)], offset, count=1), None)
            if first is not None:
                try:
                    is_conditional_branch = first.group(capstone.CS_GRP_JUMP)
                except capstone.CsError:
                    is_conditional_branch = False
                mnemonic = first.mnemonic.lower().split(".", 1)[0]
                if is_conditional_branch and mnemonic not in {"bra", "jmp"}:
                    target = queue_priority._branch_target(first, capstone)
                    if target is not None and gap_start <= target < gap_end:
                        internal_branch_targets.add(target)
            if offset not in linear_boundaries and offset not in direct_call_roots:
                continue
            if offset not in entry_boundaries and offset not in known_entries:
                continue
            # Discovery v6 accepts code gaps only with an explicit incoming
            # call XREF or a separately validated function/jump-table root.
            if offset not in explicit_xrefs:
                continue
            if offset in internal_branch_targets and offset not in independent_entries:
                continue
            if any(a <= offset < b for a, b in table_ranges):
                continue
            if first is None or first.mnemonic.lower() == "dc.w":
                continue
            first_mnemonic = first.mnemonic.lower().split(".", 1)[0]
            if first_mnemonic not in likely_entries:
                continue
            result = _valid_target_extent(data, offset, boundaries)
            if result is None:
                continue
            extent, signature = result
            length = extent.end - offset
            instruction_count = _linear_terminal_instruction_count(data, offset, extent.end)
            if (extent.basis != "decoded-cfg-terminators"
                    or instruction_count is None
                    or length < MIN_GAP_BYTES or length > MAX_GAP_BODY
                    or extent.end > gap_end or len(signature) < MIN_GAP_INSTRUCTIONS
                    or any(offset < function_end and function_start < extent.end
                           for function_start, function_end in ghidra_ranges)):
                continue
            mnemonics = [mnemonic.split(".", 1)[0] for mnemonic, _ in signature]
            if mnemonics[0] in {"rts", "rte", "rtr", "rtd", "bra", "jmp"}:
                continue
            has_call_or_branch = any(m.startswith("b") or m in {"jsr", "jmp"} for m in mnemonics)
            score = (2 if mnemonics[0] in prologues else 0)
            score += 1 if has_call_or_branch else 0
            score += 1 if length >= 48 else 0
            if score < 3:
                continue
            found.append({
                "start": offset,
                "end": extent.end,
                "score": score,
                "length": length,
                "first_instruction": first_mnemonic,
                "gap_start": gap_start,
                "gap_end": gap_end,
                "call_sites": direct_call_roots.get(offset, ()),
                "table_root": offset in table_roots,
                "instruction_count": instruction_count,
            })

        # Multiple even offsets inside one body can decode to the same return.
        # Keep strong, longest candidates first and suppress overlapping starts.
        selected: list[dict] = []
        for candidate in sorted(found, key=lambda item: (-item["score"], -item["length"], item["start"])):
            if any(candidate["start"] < old["end"] and old["start"] < candidate["end"]
                   for old in selected):
                continue
            selected.append(candidate)
        for candidate in sorted(selected, key=lambda item: item["start"]):
            output.append(candidate)
    return output, scanned


def augment(root: Path, queue_data: dict, corpus: dict[str, bytes] | None = None) -> dict:
    """Add validated table targets and code-gap candidates deterministically."""
    corpus = corpus or queue_priority.load_corpus(root)
    # The two suspected vendor modules remain comparison-only and are never
    # subjected to candidate discovery or source reconstruction.
    corpus = {name: data for name, data in corpus.items()
              if name in CORE_FILES or name.startswith("COM_")}
    output = json.loads(json.dumps(queue_data))
    items = output.setdefault("queue", [])
    # Heuristic gap candidates are never hard entry fences. Recompute them
    # from independently rooted entries so an internal block cannot truncate
    # its parent routine on a later discovery pass.
    items[:] = [item for item in items if item.get("kind") != "unclaimed_code_gap"]
    spans = queue_priority.screened_spans(root, corpus)
    by_file: dict[str, set[int]] = defaultdict(set)
    items_by_key = {}
    for item in items:
        by_file[item["file"]].add(int(item["offset"], 16))
        items_by_key[_queue_key(item)] = item
    for item in output.get("accepted_coverage", []):
        file_name = item.get("file")
        if file_name in corpus and item.get("start") is not None:
            value = item["start"]
            by_file[file_name].add(int(value, 16) if isinstance(value, str) else int(value))
    for span in spans:
        by_file[span.file].add(span.start)

    ghidra_ranges_by_file: dict[str, list[tuple[int, int]]] = defaultdict(list)
    ghidra_summary = _merge_ghidra_functions(
        root, output, items_by_key, by_file, corpus, ghidra_ranges_by_file,
    )

    indexed_sites = _indexed_dispatch_sites(corpus, output)
    for site in indexed_sites:
        if site["status"] != "resolved_bounded_instruction_slots":
            continue
        file_name = site["file"]
        data = corpus[file_name]
        targets = {int(target, 16) for target in site["targets"]}
        boundaries = by_file[file_name] | targets
        for target in sorted(targets):
            if (any(a <= target < b for a, b in _accepted_ranges(output, file_name, len(data)))
                    or any(span.file == file_name and span.start <= target < span.end for span in spans)):
                continue
            if _valid_target_extent(data, target, boundaries):
                _add_candidate(items_by_key, file_name, target, "indexed_dispatch_target",
                               f"bounded indexed {site['instruction']} at {site['offset']}; "
                               f"instruction slots [{site['table_base']},{site['table_end_exclusive']})",
                               _first_instruction(data, target))
                by_file[file_name].add(target)

    raw_runs = {name: scan_absolute_pointer_tables(name, data)
                for name, data in corpus.items()}
    raw_target_entries: dict[str, set[int]] = defaultdict(set)
    for name, runs in raw_runs.items():
        raw_target_entries[name].update(target for run in runs for target in run["targets"])
    pointer_tables: list[dict] = []
    qualified_ranges: dict[str, list[tuple[int, int]]] = defaultdict(list)
    pointer_valid_count = 0
    pointer_candidate_count = 0

    for file_name, data in sorted(corpus.items()):
        runs = raw_runs.get(file_name, [])
        if not runs:
            continue
        qualified = _validated_pointer_tables(
            file_name, data, runs, by_file[file_name] | raw_target_entries[file_name],
        )
        for table_number, table in enumerate(qualified, 1):
            start, end = table["start"], table["end"]
            qualified_ranges[file_name].append((start, end))
            pointer_tables.append({
                "file": file_name,
                "table_id": f"{file_name}:0x{start:X}-0x{end:X}",
                "start": f"0x{start:X}",
                "end_exclusive": f"0x{end:X}",
                "entry_count": len(table["targets"]),
                "unique_target_count": table["unique_target_count"],
                "validated_target_count": len(table["validated_targets"]),
            })
            for entry_index, target in enumerate(table["targets"]):
                if target not in table["validated_targets"]:
                    continue
                if any(a <= target < b for a, b in _accepted_ranges(output, file_name, len(data))):
                    continue
                if any(span.file == file_name and span.start <= target < span.end for span in spans):
                    continue
                valid = _valid_target_extent(
                    data, target,
                    by_file[file_name] | raw_target_entries[file_name],
                )
                if not valid:
                    continue
                extent, _ = valid
                pointer_valid_count += 1
                evidence = (
                    f"validated 32-bit runtime pointer table {file_name}:[0x{start:X},0x{end:X}) "
                    f"entry {entry_index}/{len(table['targets'])}; target CFG [0x{target:X},0x{extent.end:X})"
                )
                _add_candidate(
                    items_by_key, file_name, target, "indirect_table_target", evidence,
                    _first_instruction(data, target),
                )

    # Rebuild the candidate list before gap detection so pointer roots bound
    # one another and their complete extents are treated as already mapped.
    items = list(items_by_key.values())
    known_by_file: dict[str, set[int]] = defaultdict(set)
    for item in items:
        known_by_file[item["file"]].add(int(item["offset"], 16))
    for span in spans:
        known_by_file[span.file].add(span.start)
    for file_name, ranges in qualified_ranges.items():
        for start, end in ranges:
            known_by_file[file_name].update((start, end))

    gap_totals = {}
    gap_candidate_count = 0
    table_roots_by_file: dict[str, set[int]] = defaultdict(set)
    for item in items:
        if item.get("kind") in {"indirect_table_target", "indexed_dispatch_target"}:
            table_roots_by_file[item["file"]].add(int(item["offset"], 16))
    for file_name in CORE_FILES:
        data = corpus.get(file_name)
        if data is None:
            continue
        entries = known_by_file[file_name]
        covered = list(_accepted_ranges(output, file_name, len(data)))
        covered.extend((span.start, span.end) for span in spans if span.file == file_name)
        covered.extend(qualified_ranges.get(file_name, []))
        for item in items:
            if item["file"] != file_name:
                continue
            start = int(item["offset"], 16)
            extent = queue_priority.decoded_cfg_extent(data, start, entries)
            if extent and extent.complete:
                covered.append((start, extent.end))
        gaps = _uncovered_intervals(len(data), covered)
        candidates, scanned = _gap_candidates(
            file_name, data, gaps, entries, qualified_ranges.get(file_name, []),
            ghidra_ranges_by_file.get(file_name, []),
            table_roots_by_file.get(file_name, set()),
        )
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
            _add_candidate(
                items_by_key, file_name, candidate["start"], "unclaimed_code_gap",
                evidence, candidate["first_instruction"],
            )
        added = sum(1 for item in items_by_key.values()
                    if item["file"] == file_name and item.get("kind") == "unclaimed_code_gap")
        gap_candidate_count += added
        gap_totals[file_name] = {
            "uncovered_intervals": len(gaps),
            "uncovered_bytes": sum(end - start for start, end in gaps),
            "even_offsets_scanned": scanned,
            "candidate_entries_added": added,
        }

    # A second discovery pass over an already-enriched queue should preserve
    # the original scan statistics. A fresh build starts without this block
    # and recomputes them from the canonical manifest and inventory.
    previous_discovery = queue_data.get("discovery", {})
    if previous_discovery.get("algorithm_version") == ALGORITHM_VERSION:
        gap_totals = previous_discovery.get("code_gaps", gap_totals)
        gap_candidate_count = previous_discovery.get("new_gap_candidates", gap_candidate_count)
        pointer_candidate_count = previous_discovery.get("new_pointer_candidates", pointer_candidate_count)
    else:
        pointer_candidate_count = sum(
            1 for item in items_by_key.values()
            if item.get("kind") == "indirect_table_target"
        )

    # Scan decoded instruction positions in a direct-CFG walk for indexed
    # indirect JMP/JSR sites. The only sites not already resolved by absolute
    # pointer runs remain explicitly unresolved until their index range and
    # table representation can be proven.
    indexed_sites = _indexed_dispatch_sites(corpus, {**output, "queue": list(items_by_key.values())})
    output["queue"] = sorted(
        items_by_key.values(),
        key=lambda item: (item.get("priority", 70), item["file"], int(item["offset"], 16)),
    )
    output["method"] = (
        "Capstone 68000 direct CFG plus validated absolute runtime pointer tables and "
        "Discovery v6 code-gap candidates require at least three clean linear instructions ending in RTS/RTE/JMP, explicit incoming call/table-root evidence, and no overlap with a Ghidra body range"
    )
    output["limitations"] = sorted(set(output.get("limitations", [])) | {
        "indexed JMP/JSR sites without a proven index bound or table encoding are recorded as unresolved evidence, not guessed targets",
        "Discovery v6 code-gap candidates require three or more valid linear instructions ending at RTS, RTE, or JMP; a complete CFG alone is insufficient",
        "Discovery v6 code-gap candidates require explicit incoming direct-call XREFs or validated pointer/jump-table roots and must not overlap any Ghidra function body",
        "repeated aligned direct-call encodings in uncovered gaps are decoded and destination-checked before they count as XREF evidence",
        "unclaimed-code-gap entries remain heuristic candidates requiring boundary, uniqueness, and ownership review",
        "pointer-table targets and CFG uniqueness do not establish game authorship or vendor provenance",
    })
    output["discovery"] = {
        "schema_version": 1,
        "algorithm_version": ALGORITHM_VERSION,
        "pointer_tables": pointer_tables,
        "validated_pointer_targets": pointer_valid_count,
        "new_pointer_candidates": pointer_candidate_count,
        "indexed_dispatch_sites": indexed_sites,
        "code_gaps": gap_totals,
        "new_gap_candidates": gap_candidate_count,
        "ghidra_function_discovery": ghidra_summary,
    }
    return output


def augment_to_fixed_point(root: Path, queue_data: dict,
                           corpus: dict[str, bytes] | None = None,
                           max_passes: int = 12) -> dict:
    """Repeat discovery until new entries no longer reveal more boundaries."""
    corpus = corpus or queue_priority.load_corpus(root)
    current = json.loads(json.dumps(queue_data))
    for _ in range(max_passes):
        working = dict(current)
        working.pop("discovery", None)
        updated = augment(root, working, corpus)
        if updated == current:
            return updated
        current = updated
    raise ValueError(f"queue discovery did not converge after {max_passes} passes")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="write enriched function_queue.json")
    parser.add_argument("--check", action="store_true", help="check that the saved queue includes current discoveries")
    parser.add_argument("--output", type=Path, default=Path(__file__).resolve().parents[1] / "reference" / "function_queue.json")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    saved = json.loads(args.output.read_text(encoding="utf-8"))
    enriched = augment_to_fixed_point(root, saved)
    report = enriched.get("discovery", {})
    summary = {
        "pointer_tables": len(report.get("pointer_tables", [])),
        "validated_pointer_targets": report.get("validated_pointer_targets", 0),
        "new_pointer_candidates": report.get("new_pointer_candidates", 0),
        "indexed_dispatch_sites": len(report.get("indexed_dispatch_sites", [])),
        "new_gap_candidates": report.get("new_gap_candidates", 0),
        "queue_entries": len(enriched.get("queue", [])),
    }
    if args.check:
        if enriched != saved:
            raise SystemExit("saved function queue is missing or differs from current indirect/code-gap discoveries")
        print(json.dumps({**summary, "matches": True}, indent=2, sort_keys=True))
        return
    if args.apply:
        args.output.write_text(json.dumps(enriched, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    print(json.dumps({**summary, "applied": args.apply}, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
