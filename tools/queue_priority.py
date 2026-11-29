"""Verified byte and instruction-template ranking for the matching queue.

Only hashes and Capstone mnemonic/size signatures are produced. This module
does not infer authorship or emit operands/assembly for suspected shared code.
"""
from __future__ import annotations

import hashlib
import json
import re
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

RESULTS = {"MATCH", "NO_MATCH", "PARTIAL", "BLOCKED", "DEDUP_SKIPPED"}
RANGE_RE = re.compile(r"\[\s*0x([0-9a-f]+)\s*,\s*0x([0-9a-f]+)\s*\)", re.I)
HASH_RE = re.compile(r"\b[0-9a-f]{64}\b", re.I)
FUNCTION_RE = re.compile(r"^(.+?):\[(0x[0-9a-f]+),", re.I)
RESULT_RE = re.compile(r"\|\s*(MATCH|NO_MATCH|PARTIAL|BLOCKED|DEDUP_SKIPPED)\s*\|", re.I)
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
    match = FUNCTION_RE.match(function_id)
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


def candidate_slices(items, corpus, spans):
    """Use a verified peer boundary when one exists; otherwise use a provisional window."""
    by_file = defaultdict(list)
    for item in items:
        by_file[item["file"]].append(int(item["offset"], 16))
    for values in by_file.values():
        values[:] = sorted(set(values))
    known_lengths = defaultdict(set)
    for span in spans:
        known_lengths[(_family(span.file), span.start)].add(span.length)
    output = []
    for item in items:
        file_name = item["file"]
        data = corpus[file_name]
        start = int(item["offset"], 16)
        next_start = next((value for value in by_file[file_name] if value > start), len(data))
        provisional_length = next_start - start
        peer_lengths = known_lengths.get((_family(file_name), start), set())
        if len(peer_lengths) == 1:
            length = next(iter(peer_lengths))
            basis = "reviewed-peer-boundary"
        elif provisional_length in peer_lengths:
            length = provisional_length
            basis = "next-candidate-boundary-matches-reviewed-length"
        else:
            length = provisional_length
            basis = "provisional-next-candidate-window"
        end = min(start + length, next_start, len(data))
        if end > start:
            if end != start + length:
                basis = "provisional-next-candidate-window"
            output.append((item, start, end, data[start:end], basis))
    return output


def instruction_signature(data: bytes, offset: int = 0):
    """Return a complete mnemonic/size sequence without operands or comments."""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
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


def rank_candidates(items, root: Path):
    """Rank entries by byte and instruction-template uniqueness across 46 files."""
    corpus = load_corpus(root)
    spans = screened_spans(root, corpus)
    slices = candidate_slices(items, corpus, spans)
    signatures = {
        signature for _, start, _, body, _ in slices
        if (signature := instruction_signature(body, start)) is not None
    }
    token_ids, token_specs, index = _instruction_index(corpus)
    signature_counts = {
        signature: _signature_occurrences(signature, token_ids, token_specs, index)
        for signature in signatures
    }
    byte_counts = {}
    ranked = []
    for item, start, end, body, extent_basis in slices:
        body_hash = sha256(body)
        if body_hash not in byte_counts:
            byte_counts[body_hash] = _byte_occurrences(body, corpus)
        byte_occurrences, byte_files = byte_counts[body_hash]
        signature = instruction_signature(body, start)
        signature_occurrences, signature_files, signature_com_files = signature_counts.get(
            signature, (None, None, None)
        )
        tier = uniqueness_tier(
            byte_occurrences, signature_occurrences, signature_files,
        )
        # A provisional next-entry window is not yet a verified function body.
        # Keep it out of Tier 1 until a reviewed or corroborated boundary exists.
        if extent_basis == "provisional-next-candidate-window":
            tier = max(tier, 2)
        out = dict(item)
        out.update({
            "priority": tier,
            "priority_tier": tier,
            "candidate_sha256": body_hash,
            "candidate_length": end - start,
            "byte_occurrences": byte_occurrences,
            "byte_file_count": byte_files,
            "signature_occurrences": signature_occurrences,
            "signature_file_count": signature_files,
            "signature_com_file_count": signature_com_files,
            "signature_complete": signature is not None,
            "extent_basis": extent_basis,
        })
        ranked.append(out)
    kind_order = {"direct_call_target": 0, "post_copy_entry": 1, "entry_root": 2}
    boundary_order = {
        "reviewed-peer-boundary": 0,
        "next-candidate-boundary-matches-reviewed-length": 1,
        "provisional-next-candidate-window": 2,
    }
    ranked.sort(key=lambda item: (
        item["priority_tier"],
        *_file_order(item["file"]),
        kind_order.get(item.get("kind"), 3),
        boundary_order.get(item["extent_basis"], 3),
        item["candidate_length"],
        int(item["offset"], 16),
    ))
    return ranked
