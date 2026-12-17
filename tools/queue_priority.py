"""Verified byte and instruction-template ranking for the matching queue.

Only hashes and Capstone mnemonic/size signatures are produced. This module
does not infer authorship or emit operands/assembly for suspected shared code.
"""
from __future__ import annotations

import hashlib
import json
import re
from collections import defaultdict
from functools import lru_cache
from dataclasses import dataclass
from pathlib import Path

RESULTS = {"MATCH", "NO_MATCH", "PARTIAL", "BLOCKED", "DEDUP_SKIPPED"}
RANGE_RE = re.compile(r"\[\s*0x([0-9a-f]+)\s*,\s*0x([0-9a-f]+)\s*\)", re.I)
HASH_RE = re.compile(r"\b[0-9a-f]{64}\b", re.I)
FUNCTION_RE = re.compile(r"^(.+?):\[(0x[0-9a-f]+),", re.I)
RESULT_RE = re.compile(r"[|·]\s*\x60?(MATCH|NO_MATCH|PARTIAL|BLOCKED|DEDUP_SKIPPED)\x60?\s*[|·]", re.I)
GAME_FILES = ("SRUN_A.P", "SRUN_M.PRG", "SRUN_S.PRG", "SRUN_X.P")


@dataclass(frozen=True)
class ScreenedSpan:
    file: str
    start: int
    end: int
    sha256: str
    attempt_id: str
    result: str
    source: str

    @property
    def length(self) -> int:
        return self.end - self.start


@dataclass(frozen=True)
class CFGExtent:
    start: int
    end: int
    basis: str
    complete: bool


@lru_cache(maxsize=2)
def _decoder(detail: bool):
    """Reuse Capstone instances during candidate-wide CFG and signature scans."""
    import capstone

    md = capstone.Cs(
        capstone.CS_ARCH_M68K,
        capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000,
    )
    md.detail = detail
    return md


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def load_corpus(root: Path, expected_count: int = 46) -> dict[str, bytes]:
    """Read inventory-listed executable extents and verify their hashes."""
    inventory = json.loads((root / "reference" / "inventory.json").read_text(encoding="utf-8"))
    records = [
        item for item in inventory["files"]
        if item.get("classification") in {"game_candidate", "suspected_vendor"}
    ]
    if expected_count is not None and len(records) != expected_count:
        raise ValueError(f"expected {expected_count} executable-bearing inventory files, found {len(records)}")
    folder = root / "extracted" / "full" / "files"
    corpus: dict[str, bytes] = {}
    for item in records:
        name = item["filename"]
        path = folder / name
        if not path.is_file():
            raise ValueError(f"missing extracted executable candidate: {name}")
        data = path.read_bytes()
        if len(data) != item["length"] or sha256(data) != item["sha256"]:
            raise ValueError(f"extracted candidate differs from verified inventory: {name}")
        corpus[name] = data
    if expected_count is not None and len(corpus) != expected_count:
        raise ValueError(f"expected {expected_count} extracted executable candidates, found {len(corpus)}")
    return corpus


def _function_identity(function_id: str) -> tuple[str, int] | None:
    match = FUNCTION_RE.match(function_id.strip(chr(96)))
    if not match:
        return None
    return match.group(1), int(match.group(2), 16)


def _record_if_verified(file_name, function_start, ranges, hashes, attempt_id, result, source, corpus):
    data = corpus.get(file_name)
    if data is None or not attempt_id or result not in RESULTS:
        return None
    declared_hashes = {value.lower() for value in hashes if re.fullmatch(r"[0-9a-f]{64}", value, re.I)}
    for start, end in ranges:
        if start != function_start or end <= start or end > len(data):
            continue
        actual = sha256(data[start:end])
        if actual in declared_hashes:
            return ScreenedSpan(file_name, start, end, actual, attempt_id, result, source)
    return None


def screened_spans(root: Path, corpus: dict[str, bytes]) -> list[ScreenedSpan]:
    """Collect logged extents only when their recorded SHA-256 matches canonical bytes."""
    found = {}
    journal = root / "config" / "function_queue_attempts.jsonl"
    if journal.is_file():
        for line in journal.read_text(encoding="utf-8").splitlines():
            try:
                event = json.loads(line)
            except json.JSONDecodeError:
                continue
            if event.get("event") != "CLOSE" or event.get("result") not in RESULTS:
                continue
            identity = _function_identity(event.get("function_id", ""))
            if identity is None:
                continue
            file_name, function_start = identity
            evidence = str(event.get("evidence", ""))
            # A boundary-failure BLOCKED record can describe a byte span that
            # is actually an internal block of its parent routine. Do not let
            # such a rejected identity fence the enclosing code gap.
            if event.get("result") == "BLOCKED" and "not a complete function" in evidence.lower():
                continue
            ranges = [(int(a, 16), int(b, 16)) for a, b in RANGE_RE.findall(evidence)]
            hashes = [str(event.get("canonical_target_sha256", "")), *HASH_RE.findall(evidence)]
            span = _record_if_verified(
                file_name, function_start, ranges, hashes,
                str(event.get("attempt_id", "")), str(event["result"]), "queue journal", corpus,
            )
            if span:
                key = (span.file, span.start, span.end, span.sha256, span.attempt_id)
                found[key] = span

    for path in sorted((root / "docs").glob("pre-park-*.md")):
        for line in path.read_text(encoding="utf-8").splitlines():
            identity_match = re.search(r"function_id\s+([^\s|]+)", line)
            attempt_match = re.search(r"attempt_id\s+\x60?([A-Za-z0-9_.-]+)", line)
            result_match = RESULT_RE.search(line)
            if not identity_match or not attempt_match or not result_match:
                continue
            if (result_match.group(1).upper() == "BLOCKED"
                    and "not a complete function" in line.lower()):
                continue
            identity = _function_identity(identity_match.group(1))
            if identity is None:
                continue
            file_name, function_start = identity
            ranges = [(int(a, 16), int(b, 16)) for a, b in RANGE_RE.findall(line)]
            span = _record_if_verified(
                file_name, function_start, ranges, HASH_RE.findall(line),
                attempt_match.group(1), result_match.group(1).upper(), path.name, corpus,
            )
            if span:
                key = (span.file, span.start, span.end, span.sha256, span.attempt_id)
                found[key] = span
    return sorted(found.values(), key=lambda x: (x.length, x.sha256, x.file, x.start, x.attempt_id))


def _family(file_name: str) -> str:
    return "COM_OVERLAY" if file_name.startswith("COM_") else file_name


def known_function_entries(root: Path, items, spans=()):
    """Collect catalog, enrolled, and screened starts that bound CFG traversal."""
    by_file = defaultdict(set)
    queue_path = root / "reference" / "function_queue.json"
    raw = json.loads(queue_path.read_text(encoding="utf-8"))
    names = corpus_names(root)
    for item in raw.get("queue", []):
        name = item.get("file")
        value = item.get("offset")
        if name in names and value is not None:
            by_file[name].add(int(value, 16))
    for item in raw.get("accepted_coverage", []):
        name = item.get("file")
        value = item.get("start")
        if name in names and value is not None:
            by_file[name].add(int(value, 16) if isinstance(value, str) else int(value))
    for item in items:
        by_file[item["file"]].add(int(item["offset"], 16))
    for span in spans:
        by_file[span.file].add(span.start)
    return {name: sorted(values) for name, values in by_file.items()}


def corpus_names(root: Path) -> set[str]:
    """Return names from the inventory without rereading or hashing extracted files."""
    inventory = json.loads((root / "reference" / "inventory.json").read_text(encoding="utf-8"))
    return {
        item["filename"] for item in inventory["files"]
        if item.get("classification") in {"game_candidate", "suspected_vendor"}
    }


def _branch_target(insn, capstone) -> int | None:
    branch_type = getattr(capstone.m68k, "M68K_OP_BR_DISP", None)
    if branch_type is None:
        return None
    for operand in insn.operands:
        if operand.type == branch_type:
            # 68000 branch displacements are based at the extension word, two
            # bytes after the opcode, even when the encoded displacement is .W.
            return insn.address + 2 + int(operand.br_disp.disp)
    return None


def decoded_cfg_extent(data: bytes, start: int, known_entries=()) -> CFGExtent | None:
    """Follow reachable 68000 control flow and stop at returns, JMPs, or known entries.

    Direct calls are treated as calls: the callee is not part of this body, and
    traversal continues at the instruction following BSR/JSR. Unknown or
    overlapping control flow is marked incomplete so callers cannot hash a
    guessed next-entry window as a function.
    """
    import capstone

    if start < 0 or start >= len(data) or start & 1:
        return None
    # Discovery passes probe many even offsets. Preserve an already-normalized
    # set so each probe does not copy thousands of catalog entries.
    entries = known_entries if isinstance(known_entries, (set, frozenset)) else {
        int(value) for value in known_entries
    }
    next_entry = min((value for value in entries if value > start), default=len(data))
    limit = min(next_entry, len(data))
    md = _decoder(True)
    work = [start]
    decoded: dict[int, int] = {}
    exits: set[str] = set()
    incomplete = False

    def route(target: int, *, explicit_branch: bool) -> None:
        nonlocal incomplete
        if target == limit and limit < len(data):
            exits.add("next-entry")
        elif target in entries and target != start:
            # A tail branch to a separately established entry is an exit even
            # when that helper lives before the routine in the overlay.
            exits.add("next-entry")
        elif target < start:
            incomplete = True
        elif target >= limit:
            if explicit_branch and target >= len(data):
                exits.add("external-exit")
            else:
                incomplete = True
        elif target & 1:
            incomplete = True
        elif any(address < target < end for address, end in decoded.items()):
            incomplete = True
        else:
            work.append(target)

    while work:
        cursor = work.pop()
        if cursor < start or cursor >= limit:
            route(cursor, explicit_branch=False)
            continue
        if cursor in entries and cursor != start:
            exits.add("next-entry")
            continue
        if any(address < cursor < end for address, end in decoded.items()):
            incomplete = True
            continue
        while cursor < limit:
            if cursor in decoded:
                break
            if any(address < cursor < end for address, end in decoded.items()):
                incomplete = True
                break
            if cursor in entries and cursor != start:
                exits.add("next-entry")
                break
            insn = next(md.disasm(data[cursor:limit], cursor, count=1), None)
            if insn is None or insn.size <= 0 or cursor + insn.size > limit:
                incomplete = True
                break
            decoded[cursor] = cursor + insn.size
            mnemonic = insn.mnemonic.lower().split(".", 1)[0]
            fallthrough = cursor + insn.size

            if mnemonic in {"rts", "rte", "rtr", "rtd"} or mnemonic == "jmp":
                exits.add("terminal")
                break
            if mnemonic in {"bsr", "jsr"}:
                cursor = fallthrough
                continue
            if mnemonic == "bra":
                target = _branch_target(insn, capstone)
                if target is None:
                    incomplete = True
                else:
                    route(target, explicit_branch=True)
                break

            is_dbcc = mnemonic.startswith("db")
            try:
                is_jump = insn.group(capstone.CS_GRP_JUMP) or is_dbcc
            except capstone.CsError:
                # A decoded data word is not a control-flow instruction.
                incomplete = True
                break
            if is_jump:
                target = _branch_target(insn, capstone)
                if target is None:
                    incomplete = True
                else:
                    route(target, explicit_branch=True)
                route(fallthrough, explicit_branch=False)
                break

            cursor = fallthrough
        else:
            # Reaching the next catalog entry is a usable conservative boundary;
            # reaching the physical end of the file without an exit is not.
            if limit < len(data):
                exits.add("next-entry")
            else:
                incomplete = True

    if not decoded:
        return None
    end = max(decoded.values())
    if end <= start:
        return None
    if incomplete or not exits:
        basis = "cfg-boundary-incomplete"
        complete = False
    elif "next-entry" in exits:
        basis = "decoded-cfg-next-entry"
        complete = True
    elif "external-exit" in exits:
        basis = "decoded-cfg-external-exit"
        complete = True
    else:
        basis = "decoded-cfg-terminators"
        complete = True
    return CFGExtent(start, end, basis, complete)


def candidate_slices(items, corpus, spans, root: Path | None = None):
    """Return CFG-bounded candidate bodies; incomplete CFGs have no hashable body."""
    root = root or Path(__file__).resolve().parents[1]
    entries = known_function_entries(root, items, spans)
    output = []
    for item in items:
        file_name = item["file"]
        start = int(item["offset"], 16)
        if 'track_e' in item:
            evidence = item['track_e']
            data = corpus[file_name]
            end = evidence.get('end_exclusive')
            if (evidence.get('primary_entry') != start or evidence.get('start') != start or
                    evidence.get('status') != 'COMPLETE_CONTEXTUAL_CFG; provenance requires review' or
                    type(end) is not int or not start < end <= len(data) or
                    sha256(data) != evidence.get('image_sha256') or
                    end - start != evidence.get('length') or sha256(data[start:end]) != evidence.get('sha256') or
                    not evidence.get('caller_sites')):
                raise ValueError('invalid Track E queue evidence')
            output.append((item, start, end, data[start:end], 'track-e-contextual'))
            continue
        if "track_c2" in item:
            evidence = item["track_c2"]
            data = corpus[file_name]
            if (evidence.get("primary_entry") != start or
                    evidence.get("status") != "COMPLETE_STATIC_CFG; provenance requires review" or
                    evidence.get("eligibility") != "PROVENANCE_REVIEW_REQUIRED" or
                    sha256(data) != evidence.get("image_sha256")):
                raise ValueError("invalid Track C2 queue evidence")
            ranges = evidence.get("ranges", [])
            if not ranges or any(part["start"] < 0 or part["end_exclusive"] > len(data)
                                 or part["start"] >= part["end_exclusive"]
                                 or sha256(data[part["start"]:part["end_exclusive"]]) != part["sha256"]
                                 for part in ranges):
                raise ValueError("invalid Track C2 range hash")
            body = b"".join(data[part["start"]:part["end_exclusive"]] for part in ranges)
            if len(body) != evidence["length"] or sha256(body) != evidence["sha256"]:
                raise ValueError("invalid Track C2 body hash")
            output.append((item, start, ranges[-1]["end_exclusive"], body,
                           "track-c2-disjoint" if len(ranges) > 1 else "track-c2-contiguous"))
            continue
        if "track_d" in item:
            from .track_d import check_hashes
            evidence = item["track_d"]
            if evidence.get("primary_entry") != start or evidence.get("status") != 'COMPLETE_STATIC_CFG; provenance requires review':
                raise ValueError("invalid Track D queue evidence")
            unit = {"file": file_name, "start": evidence["ranges"][0]["start"], "primary_entry": start, "ranges": evidence["ranges"],
                    "end_exclusive": evidence["ranges"][-1]["end_exclusive"],
                    "length": evidence["length"], "sha256": evidence["sha256"],
                    "image_sha256": evidence["image_sha256"],
                    "entries": [entry["offset"] for entry in evidence["entries"]]}
            ranges = check_hashes(unit, corpus[file_name])
            if evidence.get("eligibility") == "BLOCKED_ENROLLED_RANGE_OVERLAP":
                output.append((item, start, None, b"", "track-d-enrolled-range-overlap"))
                continue
            if evidence.get("eligibility") != "PROVENANCE_REVIEW_REQUIRED":
                raise ValueError("unknown Track D queue eligibility")
            body = b"".join(corpus[file_name][lo:hi] for lo, hi in ranges)
            output.append((item, start, ranges[-1][1], body, "track-d-strict-mapped-cfg"))
            continue
        extent = decoded_cfg_extent(data=corpus[file_name], start=start,
                                    known_entries=entries.get(file_name, ()))
        if extent is None or not extent.complete:
            output.append((item, start, None, b"", "cfg-boundary-incomplete"))
            continue
        ghidra_end = ghidra_span_end(item, len(corpus[file_name]))
        if ghidra_end is not None and ghidra_end != extent.end:
            output.append((item, start, None, b"", "ghidra-span-cfg-disagreement"))
            continue
        basis = f"ghidra-span-confirmed:{extent.basis}" if ghidra_end is not None else extent.basis
        output.append((item, start, extent.end, corpus[file_name][start:extent.end], basis))
    return output


def ghidra_span_end(item: dict, file_length: int) -> int | None:
    """Parse an imported Ghidra end offset and validate its half-open range."""
    metadata = item.get("ghidra")
    if not isinstance(metadata, dict) or metadata.get("file_end") is None:
        return None
    value = metadata["file_end"]
    try:
        end = int(value, 0) if isinstance(value, str) else int(value)
    except (TypeError, ValueError) as exc:
        raise ValueError(f"invalid Ghidra function end for {item.get('file')}+{item.get('offset')}") from exc
    start = int(item["offset"], 16)
    if start < 0 or not start < end <= file_length:
        raise ValueError(f"invalid Ghidra function span for {item.get('file')}+{item.get('offset')}")
    return end


def instruction_signature(data: bytes, offset: int = 0):
    """Return a complete mnemonic/size sequence without operands or comments."""
    md = _decoder(False)
    instructions = list(md.disasm(data, offset))
    if not instructions or sum(insn.size for insn in instructions) != len(data):
        return None
    if any(insn.mnemonic.lower() == "dc.w" for insn in instructions):
        return None
    return tuple((insn.mnemonic.lower(), insn.size) for insn in instructions)


def _instruction_index(corpus):
    """Index possible 68000 instruction starts at even offsets in all candidates."""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    token_ids = {}
    token_specs = []
    index = {}
    for file_name, data in sorted(corpus.items()):
        tokens = [-1] * ((len(data) + 1) // 2)
        first_positions = defaultdict(list)
        for slot in range(len(tokens)):
            offset = slot * 2
            if offset + 1 >= len(data):
                continue
            insn = next(md.disasm(data[offset:offset + 12], offset, count=1), None)
            if insn is None or insn.mnemonic.lower() == "dc.w":
                continue
            spec = (insn.mnemonic.lower(), insn.size)
            token = token_ids.get(spec)
            if token is None:
                token = len(token_specs)
                token_ids[spec] = token
                token_specs.append(spec)
            tokens[slot] = token
            first_positions[token].append(slot)
        index[file_name] = (tokens, first_positions)
    return token_ids, token_specs, index


def _signature_occurrences(signature, token_ids, token_specs, index):
    wanted = tuple(token_ids.get(spec, -1) for spec in signature)
    if not wanted or wanted[0] < 0:
        return 0, 0, 0
    count = 0
    files = 0
    com_files = 0
    for file_name, (tokens, first_positions) in index.items():
        file_count = 0
        for start in first_positions.get(wanted[0], ()):
            slot = start
            matched = True
            for token in wanted:
                if slot >= len(tokens) or tokens[slot] != token:
                    matched = False
                    break
                slot += token_specs[token][1] // 2
            if matched:
                file_count += 1
        count += file_count
        if file_count:
            files += 1
            if file_name.startswith("COM_"):
                com_files += 1
    return count, files, com_files


def _byte_occurrences(needle: bytes, corpus):
    count = 0
    files = 0
    for data in corpus.values():
        position = 0
        file_count = 0
        while True:
            position = data.find(needle, position)
            if position < 0:
                break
            file_count += 1
            position += 1
        count += file_count
        if file_count:
            files += 1
    return count, files


def _track_d_occurrences(item, corpus, evidence_key="track_d"):
    """Count exact code copies with the same relative range layout; ignore gaps."""
    source = corpus[item["file"]]
    ranges = item[evidence_key]["ranges"]
    origin = ranges[0]["start"]
    pieces = [(r["start"] - origin, source[r["start"]:r["end_exclusive"]]) for r in ranges]
    occurrences, files = 0, set()
    for name, data in corpus.items():
        position = data.find(pieces[0][1])
        while position >= 0:
            if not position & 1 and all(data[position + relative:position + relative + len(part)] == part
                                        for relative, part in pieces):
                occurrences += 1
                files.add(name)
            position = data.find(pieces[0][1], position + 1)
    return occurrences, len(files)


def uniqueness_tier(
    byte_occurrences: int,
    signature_occurrences: int | None,
    signature_file_count: int | None = 0,
) -> int:
    """Rank by exact-byte and cross-file instruction-template uniqueness."""
    if byte_occurrences == 1 and signature_occurrences == 1:
        return 1
    if byte_occurrences == 1:
        # A template shared across files takes Tier 3 even when operands make
        # the exact byte slice unique. Repetition inside one file stays Tier 2.
        if signature_file_count is not None and signature_file_count >= 2:
            return 3
        return 2
    return 3


def _file_order(name):
    game_files = ("SRUN_A.P", "SRUN_M.PRG", "SRUN_S.PRG", "SRUN_X.P")
    try:
        return game_files.index(name), name
    except ValueError:
        if name.startswith("COM_"):
            return len(game_files), name
        return len(game_files) + 1, name


def candidate_sort_key(item):
    """Rank Tier 3 globally by byte/template recurrence before module order."""
    tier = item["priority_tier"]
    kind_order = {
        "direct_call_target": 0,
        "indirect_table_target": 1,
        "indexed_dispatch_target": 2,
        "unclaimed_code_gap": 3,
        "post_copy_entry": 4,
        "entry_root": 5,
        "track_e_battle_vector": 0,
    }
    boundary_order = {
        "decoded-cfg-terminators": 0,
        "decoded-cfg-external-exit": 0,
        "decoded-cfg-next-entry": 1,
        "cfg-boundary-incomplete": 2,
    }
    offset = int(item["offset"], 16)
    length = item.get("candidate_length")
    if tier == 3:
        byte_occurrences = item.get("byte_occurrences")
        signature_files = item.get("signature_file_count")
        signature_occurrences = item.get("signature_occurrences")
        specificity = (
            byte_occurrences if byte_occurrences is not None else float("inf"),
            signature_files if signature_files is not None else float("inf"),
            signature_occurrences if signature_occurrences is not None else float("inf"),
            -int(length) if length is not None else float("inf"),
        )
        return (
            tier,
            *specificity,
            *_file_order(item["file"]),
            kind_order.get(item.get("kind"), 3),
            boundary_order.get(item.get("extent_basis"), 3),
            offset,
        )
    prefix = (
        tier,
        *_file_order(item["file"]),
        kind_order.get(item.get("kind"), 3),
        boundary_order.get(item.get("extent_basis"), 3),
    )
    return (*prefix, int(length) if length is not None else float("inf"), offset)


def rank_candidates(items, root: Path):
    """Rank entries by byte and instruction-template uniqueness across 46 files."""
    corpus = load_corpus(root)
    if any('track_e' in item for item in items):
        from . import track_e
        _, btl, _, _ = track_e.load_inputs(root)
        corpus[track_e.BTL] = btl
        from . import scenario_one
        corpus[scenario_one.BTL] = scenario_one.load_inputs(root)[1]
    spans = screened_spans(root, corpus)
    slices = candidate_slices(items, corpus, spans, root)
    signatures = {
        signature for _, start, _, body, basis in slices
        if body and not (basis.startswith("track-d-") or basis == "track-c2-disjoint") and (signature := instruction_signature(body, start)) is not None
    }
    token_ids, token_specs, index = _instruction_index(corpus)
    signature_counts = {
        signature: _signature_occurrences(signature, token_ids, token_specs, index)
        for signature in signatures
    }
    byte_counts = {}
    ranked = []
    for item, start, end, body, extent_basis in slices:
        if end is None:
            out = dict(item)
            out.update({
                "priority": 3,
                "priority_tier": 3,
                "candidate_sha256": None,
                "candidate_length": None,
                "byte_occurrences": None,
                "byte_file_count": None,
                "signature_occurrences": None,
                "signature_file_count": None,
                "signature_com_file_count": None,
                "signature_complete": False,
                "extent_basis": extent_basis,
            })
            ranked.append(out)
            continue
        body_hash = sha256(body)
        is_track_d = extent_basis.startswith("track-d-")
        is_disjoint = is_track_d or extent_basis == "track-c2-disjoint"
        evidence_key = "track_d" if is_track_d else "track_c2"
        layout = tuple((r["start"] - start, r["end_exclusive"] - r["start"])
                       for r in item[evidence_key]["ranges"]) if is_disjoint else None
        key = (body_hash, layout)
        if key not in byte_counts:
            byte_counts[key] = _track_d_occurrences(item, corpus, evidence_key) if is_disjoint else _byte_occurrences(body, corpus)
        byte_occurrences, byte_files = byte_counts[key]
        signature = None if is_disjoint else instruction_signature(body, start)
        signature_occurrences, signature_files, signature_com_files = signature_counts.get(
            signature, (None, None, None)
        )
        tier = uniqueness_tier(
            byte_occurrences, signature_occurrences, signature_files,
        )
        out = dict(item)
        out.update({
            "priority": tier,
            "priority_tier": tier,
            "candidate_sha256": body_hash,
            "candidate_length": len(body),
            "byte_occurrences": byte_occurrences,
            "byte_file_count": byte_files,
            "signature_occurrences": signature_occurrences,
            "signature_file_count": signature_files,
            "signature_com_file_count": signature_com_files,
            "signature_complete": signature is not None,
            "extent_basis": extent_basis,
        })
        ranked.append(out)
    ranked.sort(key=candidate_sort_key)
    return ranked
