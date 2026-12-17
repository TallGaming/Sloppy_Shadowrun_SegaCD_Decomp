"""Strict, file-relative evidence for disjoint and multi-entry 68000 bodies."""
from __future__ import annotations

import hashlib
import re
from collections import deque

from capstone import m68k_const as m68k

VENDOR_FILES = frozenset({"MSCDM.BIN", "MSCDS.BIN"})


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def validate_source(text: str) -> None:
    """Allow instruction source plus literal zero-filled byte reservations."""
    source = "\n".join(line.split(";", 1)[0] for line in text.splitlines())
    source = re.sub(r"(?im)^\s*ds\.b\s+[0-9]+\s*$", "", source)
    if re.search(r"(?i)\b(?:dc|dcb|ds)(?:\.[bwl])?\b|\b(?:incbin|include|incdir|even|cnop|align)\b", source):
        raise ValueError("Track D source contains a data, binary, include, or alignment directive")


def code_ranges(unit: dict) -> list[tuple[int, int]]:
    return ranges_from_manifest(unit) if "ranges" in unit else [(unit["start"], unit["end_exclusive"])]


def matched_entries(manifest: dict, name: str) -> set[int]:
    """List separately enrolled entries that can receive calls or tail branches."""
    entries = set()
    for unit in [*manifest.get("assembly_units", []), manifest.get("pilot", {})]:
        if unit.get("file") != name:
            continue
        if "ranges" in unit:
            ranges_from_manifest(unit)
            entries.update(unit["entries"])
        else:
            entries.add(unit["start"])
    return entries


def ranges_from_manifest(unit: dict) -> list[tuple[int, int]]:
    """Validate exact ranges; intervening gaps contribute no authored bytes."""
    raw = unit.get("ranges")
    if not isinstance(raw, list) or not raw:
        raise ValueError("Track D ranges must be a nonempty list")
    result = []
    for item in raw:
        if not isinstance(item, dict):
            raise ValueError("Track D range must be an object")
        start, end, value = item.get("start"), item.get("end_exclusive"), item.get("sha256")
        if (type(start) is not int or type(end) is not int or start < 0 or
                start & 1 or end & 1 or end <= start or
                result and start <= result[-1][1]):
            raise ValueError("Track D ranges must be sorted, nonempty and disjoint")
        if not isinstance(value, str) or not re.fullmatch(r"[0-9a-f]{64}", value):
            raise ValueError("Track D range SHA-256 is invalid")
        result.append((start, end))
    if unit.get("start") != result[0][0] or unit.get("end_exclusive") != result[-1][1]:
        raise ValueError("Track D envelope disagrees with its ranges")
    if unit.get("length") != sum(end - start for start, end in result):
        raise ValueError("Track D code length disagrees with its ranges")
    if not re.fullmatch(r"[0-9a-f]{64}", str(unit.get("image_sha256", ""))):
        raise ValueError("Track D image SHA-256 is invalid")
    entries = unit.get("entries")
    primary = unit.get("primary_entry")
    if (not isinstance(entries, list) or not entries or
            any(type(x) is not int for x in entries) or
            type(primary) is not int or primary not in entries or entries != sorted(set(entries)) or
            any(not any(a <= x < b for a, b in result) for x in entries)):
        raise ValueError("Track D entries must be sorted code offsets, including the primary entry")
    if len(result) == 1 and len(entries) == 1:
        raise ValueError("Track D unit needs multiple ranges or entries")
    return result


def check_hashes(unit: dict, blob: bytes) -> list[tuple[int, int]]:
    ranges = ranges_from_manifest(unit)
    name = str(unit.get("file", "")).replace("\\", "/").rsplit("/", 1)[-1].upper()
    if name in VENDOR_FILES:
        raise ValueError(f"Track D vendor target {name} is protected")
    if digest(blob) != unit["image_sha256"]:
        raise ValueError("Track D image SHA-256 mismatch")
    if ranges[-1][1] > len(blob):
        raise ValueError("Track D range exceeds image")
    for spec, (start, end) in zip(unit["ranges"], ranges):
        if digest(blob[start:end]) != spec["sha256"]:
            raise ValueError("Track D range SHA-256 mismatch")
    if digest(b"".join(blob[a:b] for a, b in ranges)) != unit.get("sha256"):
        raise ValueError("Track D combined code SHA-256 mismatch")
    return ranges


def _target(insn, base: int) -> int | None:
    from .build_function_queue import direct_target
    if not insn.operands:
        return None
    value = direct_target(insn, base)
    operand = insn.operands[-1]
    if value is not None and (operand.type == m68k.M68K_OP_BR_DISP or
                              operand.address_mode == m68k.M68K_AM_PCI_DISP):
        value -= base
    return value


def inspect_body(blob: bytes, ranges: list[tuple[int, int]], entries: list[int],
                 base: int, known_starts: set[int], *, instructions=None,
                 code_kinds=None, gap_entries=frozenset()) -> list[dict]:
    """Decode every byte and prove all reachable edges and entries are bounded.

    A branch outside the envelope must land at an independently mapped start.
    A call or direct BRA into a gap requires a separately matched, mapped entry.
    A disjoint range may end immediately before such an entry, including
    at the end of the envelope. Never decode through the preserved bytes.
    """
    from .function_census import _strict_decoder
    md = _strict_decoder()
    decoded = {}
    owner = {}
    for index, (start, end) in enumerate(ranges):
        if start < 0 or end > len(blob) or start & 1 or end & 1 or end <= start:
            raise ValueError("invalid Track D code range")
        if index and start <= ranges[index - 1][1]:
            raise ValueError("overlapping or unsorted Track D ranges")
        if code_kinds is not None and any(kind != "code" for kind in code_kinds[start:end]):
            raise ValueError("Track D range overlaps non-code")
        cursor = start
        while cursor < end:
            # Capstone can report a truncated extension word as a shorter
            # instruction with an invented 0xAA operand. Decode with enough
            # padding, then require the true extent to stay in this range.
            window = bytes(blob[cursor:min(cursor + 22, len(blob))]) + bytes(16)
            insn = next(md.disasm(window, base + cursor, count=1), None)
            if (insn is None or insn.address != base + cursor or insn.size <= 0 or insn.size & 1 or
                    cursor + insn.size > end or insn.mnemonic.lower() == "dc.w"):
                raise ValueError(f"incomplete Track D decode at 0x{cursor:X}")
            mapped = instructions.get(cursor) if instructions is not None else insn
            if mapped is None or mapped.size != insn.size or bytes(mapped.bytes) != bytes(insn.bytes):
                raise ValueError(f"Track D decode differs from mapped instruction at 0x{cursor:X}")
            decoded[cursor] = insn
            owner[cursor] = index
            cursor += insn.size
    if not entries or any(x not in decoded for x in entries):
        raise ValueError("Track D entry is not a code instruction boundary")
    envelope_start, envelope_end = ranges[0][0], ranges[-1][1]
    edges = []
    reachable = set()
    pending = deque(entries)

    def route(source, target, kind):
        if target in decoded:
            if owner[source] != owner[target]:
                edges.append({"source": source, "target": target, "kind": kind})
            pending.append(target)
        elif envelope_start <= target < envelope_end:
            raise ValueError(f"Track D {kind} lands in a gap or instruction at 0x{target:X}")
        elif target not in known_starts:
            raise ValueError(f"unresolved Track D {kind} target 0x{target:X}")

    while pending:
        offset = pending.popleft()
        if offset in reachable:
            continue
        if offset not in decoded:
            raise ValueError(f"Track D fallthrough leaves code at 0x{offset:X}")
        reachable.add(offset)
        insn = decoded[offset]
        mnemonic = insn.mnemonic.lower().split(".", 1)[0]
        following = offset + insn.size
        if mnemonic in {"rts", "rte", "rtr", "rtd", "stop", "illegal"}:
            continue
        target = _target(insn, base)
        if mnemonic in {"bsr", "jsr"}:
            if target is None:
                raise ValueError(f"unresolved Track D call at 0x{offset:X}")
            if target is not None and envelope_start <= target < envelope_end:
                if target in decoded:
                    if owner[offset] != owner[target]:
                        edges.append({"source": offset, "target": target, "kind": "call"})
                    pending.append(target)
                elif (target not in gap_entries or target not in known_starts or
                      any(a <= target < b for a, b in ranges)):
                    raise ValueError("Track D call lands in a gap or instruction")
            pending.append(following)
            continue
        if mnemonic in {"bra", "jmp"}:
            if target is None:
                raise ValueError(f"unresolved Track D {mnemonic} at 0x{offset:X}")
            # A direct tail transfer to a separate routine has no return
            # edge. Require both the manifest entry and its mapped boundary.
            if (mnemonic == "bra" and envelope_start <= target < envelope_end
                    and target in gap_entries and target in known_starts
                    and not any(a <= target < b for a, b in ranges)):
                continue
            route(offset, target, "branch")
            continue
        if insn.operands and insn.operands[-1].type == m68k.M68K_OP_BR_DISP:
            if target is None:
                raise ValueError(f"unresolved Track D branch at 0x{offset:X}")
            route(offset, target, "branch")
        elif (len(ranges) > 1 and following == ranges[owner[offset]][1]
              and following in gap_entries and following in known_starts):
            # Ordinary sequential execution enters independently matched code.
            # Calls and conditional branches still require a local successor.
            continue
        pending.append(following)
    if reachable != set(decoded):
        raise ValueError("Track D code contains unreachable or incomplete CFG instructions")
    return sorted(edges, key=lambda e: (e["source"], e["target"], e["kind"]))


def validate_placeholder(unit: dict, built: bytes) -> None:
    ranges = ranges_from_manifest(unit)
    if len(built) != ranges[-1][1] - ranges[0][0]:
        raise ValueError("Track D assembled envelope length mismatch")
    for (_, left), (right, _) in zip(ranges, ranges[1:]):
        if any(built[left - ranges[0][0]:right - ranges[0][0]]):
            raise ValueError("Track D assembled gap is not a zero reservation")


def validate_payload(unit: dict, built: bytes) -> None:
    """Recheck code hashes immediately before insertion or comparison."""
    validate_placeholder(unit, built)
    pieces = []
    for spec in unit["ranges"]:
        part = built[spec["start"] - unit["start"]:spec["end_exclusive"] - unit["start"]]
        if digest(part) != spec["sha256"]:
            raise ValueError("Track D assembled range SHA-256 mismatch")
        pieces.append(part)
    if digest(b"".join(pieces)) != unit["sha256"]:
        raise ValueError("Track D assembled code SHA-256 mismatch")


def internal_resume(unit, blob, pc, observed, starts):
    """Check an observed resume against declared code, never the envelope."""
    if type(pc) is not int or pc & 1 or pc not in observed or pc not in starts:
        raise ValueError('unproved or misaligned Track D resume')
    ranges = check_hashes(unit, blob)
    if pc in unit['entries'] or not any(lo <= pc < hi for lo, hi in ranges):
        raise ValueError('resume is not internal to a declared code range')
    return dict(unit=unit['id'], offset=pc, image_sha256=unit['image_sha256'],
                body_sha256=unit['sha256'])
