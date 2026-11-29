"""Create one auditable batch of exact-byte duplicate queue closures."""
from __future__ import annotations

import hashlib
import json
import os
import re
from collections import defaultdict
from datetime import date, datetime
from pathlib import Path

from . import queue
from .queue_priority import ScreenedSpan, load_corpus, screened_spans, sha256

ELIGIBLE_KINDS = {"direct_call_target", "post_copy_entry", "entry_root"}
FUNCTION_RE = re.compile(r"^(.+?):\[(0x[0-9a-f]+),", re.I)
RESULT_RE = re.compile(r"\|\s*(MATCH|NO_MATCH|PARTIAL|BLOCKED|DEDUP_SKIPPED)\s*\|", re.I)
ATTEMPT_RE = re.compile(r"attempt_id\s+\x60?([A-Za-z0-9_.-]+)", re.I)


def _json_digest(value) -> str:
    encoded = json.dumps(value, sort_keys=True, separators=(",", ":")).encode("utf-8")
    return hashlib.sha256(encoded).hexdigest()


def _offset(value: str) -> int:
    return int(value, 16)


def _fid(file_name: str, start: int) -> str:
    return f"{file_name}:[0x{start:X},extent-pending)"


def _family(file_name: str) -> str:
    return "COM_OVERLAY" if file_name.startswith("COM_") else file_name


def _eligible_items(root: Path) -> tuple[list[dict], int]:
    raw = json.loads((root / "reference" / "function_queue.json").read_text(encoding="utf-8"))
    accepted = set()
    for item in raw.get("accepted_coverage", []):
        if item.get("status", "").startswith(("enrolled", "already_matched")):
            accepted.add((item["file"], _offset(item["start"])))
    output = []
    for item in raw["queue"]:
        key = (item["file"], _offset(item["offset"]))
        if key in accepted or item.get("ownership") == "unknown_shared_helper":
            continue
        if item.get("kind") in ELIGIBLE_KINDS:
            output.append(item)
    return output, len(raw["queue"])


def _attempted_parks(root: Path) -> dict[str, set[str]]:
    parks: dict[str, set[str]] = defaultdict(set)
    journal = root / "config" / "function_queue_attempts.jsonl"
    if journal.is_file():
        for line in journal.read_text(encoding="utf-8").splitlines():
            try:
                event = json.loads(line)
            except json.JSONDecodeError:
                continue
            if event.get("result") not in {"NO_MATCH", "PARTIAL"} or not event.get("attempt_id"):
                continue
            match = FUNCTION_RE.match(event.get("function_id", ""))
            if match:
                parks[_fid(match.group(1), int(match.group(2), 16))].add(event["attempt_id"])
    for path in sorted((root / "docs").glob("pre-park-*.md")):
        for line in path.read_text(encoding="utf-8").splitlines():
            result = RESULT_RE.search(line)
            attempt = ATTEMPT_RE.search(line)
            identity = re.search(r"function_id\s+([^\s|]+)", line)
            if not result or result.group(1).upper() not in {"NO_MATCH", "PARTIAL"} or not attempt or not identity:
                continue
            match = FUNCTION_RE.match(identity.group(1))
            if match:
                parks[_fid(match.group(1), int(match.group(2), 16))].add(attempt.group(1))
    return parks


def _dedup_anchors(root: Path, corpus: dict[str, bytes]) -> list[ScreenedSpan]:
    """Only PARTIAL/BLOCKED ranges may seed an automatic duplicate closure."""
    return [span for span in screened_spans(root, corpus) if span.result in {"PARTIAL", "BLOCKED"}]


def _batch_candidates(items, corpus, spans, state, parks, batch_id, timestamp, queue_digest, inventory_digest):
    starts_by_file: dict[str, list[int]] = defaultdict(list)
    for item in items:
        starts_by_file[item["file"]].append(_offset(item["offset"]))
    for starts in starts_by_file.values():
        starts[:] = sorted(set(starts))

    known_lengths: dict[tuple[str, int], set[int]] = defaultdict(set)
    known_bodies: dict[tuple[int, str], list[ScreenedSpan]] = defaultdict(list)
    for span in spans:
        known_lengths[(_family(span.file), span.start)].add(span.length)
        known_bodies[(span.length, span.sha256)].append(span)
    for sources in known_bodies.values():
        sources.sort(key=lambda span: (span.result == "DEDUP_SKIPPED", span.attempt_id, span.file, span.start))

    planned = []
    for item in items:
        file_name = item["file"]
        start = _offset(item["offset"])
        function_id = queue.fid(item)
        if function_id in state["claims"] or function_id in state["closed"]:
            continue
        data = corpus[file_name]
        next_start = next((value for value in starts_by_file[file_name] if value > start), len(data))
        peer_lengths = known_lengths.get((_family(file_name), start), set())
        window_length = next_start - start

        # Prefer a confirmed peer extent. Otherwise a queue window is usable only
        # when its end equals the next direct-call candidate boundary.
        if len(peer_lengths) == 1:
            length = next(iter(peer_lengths))
        elif window_length in peer_lengths:
            length = window_length
        elif not peer_lengths and any(span.length == window_length for span in spans):
            length = window_length
        else:
            continue

        end = start + length
        if end > next_start or end > len(data):
            continue
        if any(start < other < end for other in starts_by_file[file_name]):
            continue

        body = data[start:end]
        body_hash = sha256(body)
        sources = known_bodies.get((length, body_hash), [])
        source = next(
            (span for span in sources if not (span.file == file_name and span.start == start)),
            None,
        )
        if source is None:
            continue

        evidence_digest = _json_digest({
            "candidate_file": file_name,
            "candidate_start": start,
            "candidate_end": end,
            "candidate_sha256": body_hash,
            "source_attempt_id": source.attempt_id,
            "source_file": source.file,
            "source_start": source.start,
            "source_end": source.end,
            "queue_sha256": queue_digest,
            "inventory_sha256": inventory_digest,
        })
        dedup_key = _json_digest([
            "exact-byte-batch-dedup-v1", function_id, body_hash,
            source.attempt_id, evidence_digest,
        ])
        attempt_id = f"dedup-{dedup_key[:16]}"
        parks_before = len(parks.get(function_id, set()))
        planned.append({
            "event": "CLOSE",
            "result": "DEDUP_SKIPPED",
            "at": timestamp,
            "batch_id": batch_id,
            "attempt_id": attempt_id,
            "function_id": function_id,
            "owner": "deterministic-batch",
            "parks": parks_before,
            "parks_after": parks_before,
            "ladder": {"model": "none", "effort": "none", "budget_minutes": 0},
            "dedup_key": dedup_key,
            "hypothesis": "candidate-is-exact-screened-byte-alias",
            "approach": "deterministic exact SHA-256 slice comparison; no helper call",
            "toolchain": "Python hashlib; verified inventory bytes",
            "canonical_target_sha256": body_hash,
            "evidence_digest": evidence_digest,
            "source_attempt_id": source.attempt_id,
            "source_result": source.result,
            "source_file": source.file,
            "source_start": source.start,
            "source_end": source.end,
            "candidate_start": start,
            "candidate_end": end,
            "evidence": (
                f"Exact {length}-byte canonical slice SHA-256 {body_hash} matches "
                f"{source.file} [0x{source.start:X},0x{source.end:X}) screened by "
                f"{source.attempt_id} ({source.result}); candidate end is supported "
                "by a verified peer boundary or the next listed candidate. "
                "No helper call, source write, or ownership claim."
            ),
        })
    return planned


def build_plan(root: Path, state: dict, run_date: date | None = None, timestamp: str | None = None):
    """Build a stable exact-byte closure plan from verified inputs and logs."""
    run_date = run_date or datetime.now().astimezone().date()
    timestamp = timestamp or datetime.now().astimezone().isoformat(timespec="seconds")
    corpus = load_corpus(root)
    spans = _dedup_anchors(root, corpus)
    queue_path = root / "reference" / "function_queue.json"
    inventory_path = root / "reference" / "inventory.json"
    queue_digest = sha256(queue_path.read_bytes())
    inventory_digest = sha256(inventory_path.read_bytes())
    source_digest = _json_digest(sorted((x.file, x.start, x.end, x.sha256, x.attempt_id) for x in spans))
    batch_id = f"exact-dedup-{run_date.isoformat()}-{source_digest[:12]}"
    items, queue_count = _eligible_items(root)
    planned = _batch_candidates(
        items, corpus, spans, state, _attempted_parks(root), batch_id,
        timestamp, queue_digest, inventory_digest,
    )
    return {
        "batch_id": batch_id,
        "timestamp": timestamp,
        "queue_entries": queue_count,
        "eligible_entries": len(items),
        "executable_files": len(corpus),
        "verified_screened_spans": len(spans),
        "planned_skips": planned,
    }


def _ledger_section(batch: dict) -> str:
    events = batch["planned_skips"]
    lines = [
        f"## {batch['timestamp'][:10]} deterministic exact-byte dedup batch {batch['batch_id']}",
        "",
        (
            f"Inspected {batch['queue_entries']} catalog entries across {batch['executable_files']} "
            f"hash-verified executable-bearing files; {batch['verified_screened_spans']} logged spans "
            f"had canonical bytes and SHA-256 verified. Closed {len(events)} exact aliases in one "
            "journal/ledger batch. This pass used exact bytes only: zero helper calls, zero parks, "
            "no near-match skips, no source writes, and no ownership or vendor attribution."
        ),
        "",
    ]
    for event in events:
        lines.append(
            f"- {event['at']} | DEDUP_SKIPPED | attempt_id {event['attempt_id']} | "
            f"function_id {event['function_id']} confirmed "
            f"[0x{event['candidate_start']:04X},0x{event['candidate_end']:04X}) | "
            f"definitions {event.get('definitions_revision', batch.get('definitions_revision', 'rev3'))} | "
            "worker/model/effort deterministic batch / none / none | "
            f"budget/actual 0m / 0m, helper calls 0 | parks {event['parks']} -> {event['parks_after']} | "
            f"dedup_key sha256:{event['dedup_key']} | evidence_digest {event['evidence_digest']} | "
            "approach exact SHA-256 byte-slice match against a verified closed span | "
            "result/reason DEDUP_SKIPPED / exact bytes already screened; no new ownership evidence | "
            f"proof SHA-256 {event['canonical_target_sha256']}; prior attempt "
            f"{event['source_attempt_id']} at {event['source_file']} "
            f"[0x{event['source_start']:04X},0x{event['source_end']:04X}); "
            "candidate end verified; no helper or decompilation."
        )
    return "\n".join(lines) + "\n"


def _append_ledger(root: Path, batch: dict) -> None:
    if not batch["planned_skips"]:
        return
    day = batch["timestamp"][:10]
    path = root / "docs" / f"pre-park-{day}.md"
    section = _ledger_section(batch)
    current = path.read_text(encoding="utf-8") if path.exists() else f"# Pre-park log â€” {day}\n"
    if batch["batch_id"] in current:
        return
    tmp = path.with_suffix(path.suffix + ".tmp")
    with tmp.open("w", encoding="utf-8", newline="\n") as stream:
        stream.write(current.rstrip() + "\n\n" + section)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(tmp, path)


def _recover_missing_ledgers(root: Path) -> int:
    """Rebuild a dated batch ledger if a prior process stopped after journaling."""
    groups: dict[str, list[dict]] = defaultdict(list)
    for event in queue.events():
        batch_id = event.get("batch_id")
        if batch_id and event.get("event") == "CLOSE" and event.get("result") == "DEDUP_SKIPPED":
            groups[batch_id].append(event)
    recovered = 0
    for batch_id, events in sorted(groups.items()):
        timestamp = min(event["at"] for event in events)
        path = root / "docs" / f"pre-park-{timestamp[:10]}.md"
        current = path.read_text(encoding="utf-8") if path.exists() else ""
        if batch_id in current:
            continue
        metadata = events[0].get("batch_counts", {})
        if metadata:
            queue_entries = metadata["queue_entries"]
            executable_files = metadata["executable_files"]
            verified_screened_spans = metadata["verified_screened_spans"]
        else:
            _, queue_entries = _eligible_items(root)
            executable_files = len(load_corpus(root))
            batch_attempts = {event["attempt_id"] for event in events}
            verified_screened_spans = sum(
                span.attempt_id not in batch_attempts
                for span in screened_spans(root, load_corpus(root))
            )
        batch = {
            "timestamp": timestamp,
            "batch_id": batch_id,
            "queue_entries": queue_entries,
            "executable_files": executable_files,
            "verified_screened_spans": verified_screened_spans,
            "planned_skips": sorted(events, key=lambda event: event["function_id"]),
        }
        _append_ledger(root, batch)
        recovered += 1
    reopen_groups: dict[str, list[dict]] = defaultdict(list)
    for event in queue.events():
        batch_id = event.get("batch_id")
        if batch_id and event.get("event") == "REOPEN":
            reopen_groups[batch_id].append(event)
    for batch_id, events in sorted(reopen_groups.items()):
        timestamp = min(event["at"] for event in events)
        path = root / "docs" / f"pre-park-{timestamp[:10]}.md"
        current = path.read_text(encoding="utf-8") if path.exists() else ""
        if batch_id in current:
            continue
        _append_reconciliation_ledger(root, batch_id, timestamp, events)
        recovered += 1
    return recovered


def _append_reconciliation_ledger(root: Path, batch_id: str, timestamp: str, reopened: list[dict]) -> None:
    if not reopened:
        return
    path = root / "docs" / f"pre-park-{timestamp[:10]}.md"
    current = path.read_text(encoding="utf-8") if path.exists() else f"# Pre-park log — {timestamp[:10]}\n"
    if batch_id in current:
        return
    lines = [
        f"## {timestamp[:10]} exact-dedup anchor reconciliation {batch_id}",
        "",
        (
            f"Rechecked {len(reopened)} earlier batch closures against the task's permitted direct source set: "
            "canonical spans closed PARTIAL or BLOCKED. Reopened candidates whose exact length/hash had no "
            "direct match in that set; the previous source was a DEDUP_SKIPPED alias. No bytes were changed, "
            "no parks were added, and no helper was called. Definitions rev4 applies. The original batch rows remain as historical events."
        ),
        "",
    ]
    for event in reopened:
        prior_attempt = event.get("attempt_id") or event.get("reopens_attempt_id")
        lines.append(
            f"- {timestamp} | REOPENED | function_id {event['function_id']} | "
            f"prior DEDUP attempt {prior_attempt} | SHA-256 {event['canonical_target_sha256']} | "
            f"prior source {event.get('source_result')} {event.get('source_attempt_id')} | "
            "reason no direct exact-length/hash anchor in a canonical PARTIAL/BLOCKED span | parks unchanged 0"
        )
    section = "\n".join(lines) + "\n"
    tmp = path.with_suffix(path.suffix + ".tmp")
    with tmp.open("w", encoding="utf-8", newline="\n") as stream:
        stream.write(current.rstrip() + "\n\n" + section)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(tmp, path)


def reconcile_batch(root: Path, state: dict, timestamp: str | None = None) -> dict:
    """Reopen prior batch skips lacking a direct PARTIAL/BLOCKED byte anchor."""
    timestamp = timestamp or datetime.now().astimezone().isoformat(timespec="seconds")
    corpus = load_corpus(root)
    anchors = _dedup_anchors(root, corpus)
    anchor_keys = {(span.length, span.sha256) for span in anchors}
    journal = queue.events()
    prior_reopens = {
        event.get("reopens_attempt_id") for event in journal if event.get("event") == "REOPEN"
    }
    to_reopen = []
    for event in journal:
        if event.get("batch_id") is None or event.get("event") != "CLOSE" or event.get("result") != "DEDUP_SKIPPED":
            continue
        if event.get("attempt_id") in prior_reopens:
            continue
        file_name = event["function_id"].split(":", 1)[0]
        start, end = int(event["candidate_start"]), int(event["candidate_end"])
        data = corpus.get(file_name)
        if data is None or end <= start or end > len(data):
            raise ValueError(f"batch candidate range is invalid: {event['function_id']}")
        body_hash = sha256(data[start:end])
        if body_hash != event.get("canonical_target_sha256"):
            raise ValueError(f"batch candidate no longer matches its recorded hash: {event['function_id']}")
        if (end - start, body_hash) not in anchor_keys:
            to_reopen.append(event)
    reconcile_digest = _json_digest([
        timestamp[:10], sorted(event["attempt_id"] for event in to_reopen),
        sorted((span.length, span.sha256, span.attempt_id) for span in anchors),
    ])
    batch_id = f"dedup-anchor-reconcile-{timestamp[:10]}-{reconcile_digest[:12]}"
    if not to_reopen:
        return {"reopened": 0, "anchor_spans": len(anchors), "batch_id": batch_id}
    records = []
    for previous in to_reopen:
        records.append({
            "event": "REOPEN",
            "at": timestamp,
            "batch_id": batch_id,
            "definitions_revision": "rev4",
            "function_id": previous["function_id"],
            "reopens_attempt_id": previous["attempt_id"],
            "prior_batch_id": previous["batch_id"],
            "canonical_target_sha256": previous["canonical_target_sha256"],
            "candidate_start": previous["candidate_start"],
            "candidate_end": previous["candidate_end"],
            "source_result": previous.get("source_result"),
            "source_attempt_id": previous.get("source_attempt_id"),
            "reason": "no direct exact-length/hash anchor in a canonical PARTIAL/BLOCKED span",
            "parks_added": 0,
        })
    with queue.LOG.open("a", encoding="utf-8", newline="\n") as stream:
        for record in records:
            stream.write(queue.canonical(record) + "\n")
        stream.flush()
        os.fsync(stream.fileno())
    for record in records:
        state["claims"].pop(record["function_id"], None)
        state["closed"].pop(record["function_id"], None)
    queue.save_state(state)
    _append_reconciliation_ledger(root, batch_id, timestamp, to_reopen)
    return {"reopened": len(records), "anchor_spans": len(anchors), "batch_id": batch_id}


def run(apply: bool = False, run_date: date | None = None, reconcile: bool = False) -> dict:
    """Preview or apply one journal/ledger batch under the queue lock."""
    if reconcile:
        with queue.locked():
            recovered = _recover_missing_ledgers(queue.ROOT)
            result = reconcile_batch(queue.ROOT, queue.load_state())
            result["recovered_ledgers"] = recovered
            print(json.dumps(result, indent=2, sort_keys=True))
            return result
    if not apply:
        plan = build_plan(queue.ROOT, queue.load_state(), run_date=run_date)
        print(json.dumps({
            "batch_id": plan["batch_id"],
            "queue_entries": plan["queue_entries"],
            "eligible_entries": plan["eligible_entries"],
            "executable_files": plan["executable_files"],
            "verified_screened_spans": plan["verified_screened_spans"],
            "planned_skips": len(plan["planned_skips"]),
            "sample": plan["planned_skips"][:8],
            "applied": False,
        }, indent=2, sort_keys=True))
        return plan

    with queue.locked():
        state = queue.load_state()
        plan = build_plan(queue.ROOT, state, run_date=run_date)
        events = plan["planned_skips"]
        if not events:
            recovered = _recover_missing_ledgers(queue.ROOT)
            print(json.dumps({"batch_id": plan["batch_id"], "planned_skips": 0,
                              "recovered_ledgers": recovered, "applied": True}, indent=2))
            return plan
        counts = {
            "queue_entries": plan["queue_entries"],
            "executable_files": plan["executable_files"],
            "verified_screened_spans": plan["verified_screened_spans"],
            "definitions_revision": "rev4",
        }
        for event in events:
            event["batch_counts"] = counts
            event["definitions_revision"] = "rev4"
        with queue.LOG.open("a", encoding="utf-8", newline="\n") as stream:
            for event in events:
                stream.write(queue.canonical(event) + "\n")
            stream.flush()
            import os
            os.fsync(stream.fileno())
        for event in events:
            state["claims"].pop(event["function_id"], None)
            state["closed"][event["function_id"]] = event
        queue.save_state(state)
        _append_ledger(queue.ROOT, plan)
        print(json.dumps({
            "batch_id": plan["batch_id"],
            "queue_entries": plan["queue_entries"],
            "eligible_entries": plan["eligible_entries"],
            "executable_files": plan["executable_files"],
            "verified_screened_spans": plan["verified_screened_spans"],
            "closed": len(events),
            "helper_calls": 0,
            "parks_added": 0,
            "applied": True,
        }, indent=2, sort_keys=True))
        return plan
