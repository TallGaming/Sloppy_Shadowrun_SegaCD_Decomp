"""Portable, claimable function-matching queue.

The queue is derived from reference/function_queue.json; mutable claims and
attempt history are tracked separately.  Every mutation holds a sidecar lock
and replaces state atomically, so two workers cannot claim one identity.
"""
from __future__ import annotations

import argparse, hashlib, json, os, re, sys
from contextlib import contextmanager
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
QUEUE = ROOT / "reference" / "function_queue.json"
STATE = ROOT / "config" / "function_queue_state.json"
LOG = ROOT / "config" / "function_queue_attempts.jsonl"
DOCS = ROOT / "docs"

def canonical(value: object) -> str:
    return json.dumps(value, sort_keys=True, separators=(",", ":"))


def digest(value: object) -> str:
    return hashlib.sha256(canonical(value).encode()).hexdigest()


def now() -> str:
    return datetime.now(timezone.utc).astimezone().isoformat(timespec="seconds")


def fid(item: dict) -> str:
    return f"{item['file']}:[{item['offset']},extent-pending)"


def integer(value: str) -> int:
    return int(value, 16)

@contextmanager
def locked():
    lock = STATE.with_suffix(STATE.suffix + ".lock")
    lock.parent.mkdir(parents=True, exist_ok=True)
    # Never use append mode here: Windows locking is byte-range based and
    # append mode can leave each writer positioned at a different byte.
    if not lock.exists() or lock.stat().st_size == 0:
        # Initialization precedes contention in normal CLI use.  Thereafter
        # every process locks the fixed first byte without reading it.
        lock.write_bytes(b"0")
    with lock.open("r+b") as stream:
        if os.name == "nt":
            import msvcrt
            stream.seek(0)
            # LK_LOCK can fail immediately when another process owns byte 0.
            # Retry the same byte, rather than silently taking another range.
            while True:
                try:
                    msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1)
                    break
                except PermissionError:
                    import time
                    time.sleep(0.01)
        else:
            import fcntl; fcntl.flock(stream.fileno(), fcntl.LOCK_EX)
        try: yield
        finally:
            if os.name == "nt": msvcrt.locking(stream.fileno(), msvcrt.LK_UNLCK, 1)
            else: fcntl.flock(stream.fileno(), fcntl.LOCK_UN)

def load_state(journal: list[dict] | None = None) -> dict:
    if not STATE.exists():
        data = {"schema_version": 1, "claims": {}, "closed": {}}
    else:
        data = json.loads(STATE.read_text(encoding="utf-8"))
        if data.get("schema_version") != 1 or not isinstance(data.get("claims"), dict) or not isinstance(data.get("closed"), dict):
            raise ValueError("invalid queue state")
    # JSONL is the durable operation journal.  A process can die after the
    # journal append and before replacing state; replay unfinished STARTs.
    for event in events() if journal is None else journal:
        key = event.get("function_id")
        if event.get("event") == "START" and key:
            # A new, distinct attempt supersedes the previous concluded state.
            # Replay must preserve that transition after a restart or release.
            data["closed"].pop(key, None)
            if key not in data["claims"]:
                fields = ("function_id", "owner", "attempt_id", "claimed_at", "parks", "ladder", "dedup_key", "hypothesis", "approach", "toolchain", "canonical_target_sha256", "evidence_digest", "receipt_sha256", "scheduled_ladder", "worker_authorization")
                data["claims"][key] = {k: event[k] for k in fields if k in event}
        elif event.get("event") in {"RELEASE", "CLOSE", "REOPEN"} and key:
            data["claims"].pop(key, None)
            if event.get("event") == "CLOSE" and event.get("result") in {"MATCH", "BLOCKED", "DEDUP_SKIPPED", "NO_MATCH", "PARTIAL"}:
                data["closed"][key] = event
            elif event.get("event") == "REOPEN":
                data["closed"].pop(key, None)
    return data
def save_state(state: dict) -> None:
    tmp = STATE.with_suffix(STATE.suffix + ".tmp")
    tmp.write_text(json.dumps(state, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    os.replace(tmp, STATE)
def append(event: dict) -> None:
    append_many([event])

def append_many(records: list[dict]) -> None:
    """Append validated journal rows in one write and one durable flush."""
    LOG.parent.mkdir(parents=True, exist_ok=True)
    with LOG.open("a", encoding="utf-8", newline="\n") as stream:
        stream.write("".join(canonical(event) + "\n" for event in records))
        stream.flush()
        os.fsync(stream.fileno())

def append_batch_atomic(records: list[dict]) -> None:
    """Publish a whole batch at once; replay repairs an interrupted state save."""
    LOG.parent.mkdir(parents=True, exist_ok=True)
    tmp = LOG.with_suffix(LOG.suffix + ".tmp")
    try:
        with tmp.open("wb") as stream:
            if LOG.exists():
                stream.write(LOG.read_bytes())
            stream.write("".join(canonical(event) + "\n" for event in records).encode("utf-8"))
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(tmp, LOG)
    finally:
        tmp.unlink(missing_ok=True)
def events() -> list[dict]:
    if not LOG.exists(): return []
    return [json.loads(line) for line in LOG.read_text(encoding="utf-8").splitlines() if line.strip()]

def accepted() -> set[tuple[str, int]]:
    raw = json.loads(QUEUE.read_text(encoding="utf-8")); result=set()
    for item in raw.get("accepted_coverage", []):
        if item.get("status", "").startswith("enrolled") or item.get("status", "").startswith("already_matched"):
            result.add((item["file"], integer(item["start"])))
    return result
def candidate_inventory() -> list[dict]:
    """Return eligible catalog entries without calculating their dynamic rank."""
    raw=json.loads(QUEUE.read_text(encoding="utf-8")); claimed=accepted(); output=[]
    for item in raw["queue"]:
        key=(item["file"],integer(item["offset"]))
        if key in claimed or item.get("ownership") == "unknown_shared_helper": continue
        if "track_d" in item and item["track_d"].get("eligibility") != "PROVENANCE_REVIEW_REQUIRED": continue
        if item["kind"] == "battle_resume":
            from . import track_f
            ranges = (track_f.SCENE_RANGES + track_f.STATE_RANGES +
                      track_f.RESUME_RANGES + track_f.ACTION_TAIL)
            if key[0] == track_f.COM and any(key[1] == start for start, _ in ranges):
                output.append(item)
            continue
        if item["kind"] not in {
            "direct_call_target", "indirect_table_target", "indexed_dispatch_target",
            "unclaimed_code_gap", "post_copy_entry", "entry_root", "ghidra_function", "track_c2_callback",
            "track_e_battle_vector", "track_f_handler", "scenario_one_actor",
        }: continue
        output.append(item)
    roots = [item for item in output if item["kind"] == "entry_root"]
    if not roots:
        return output
    # Skip a file-entry BRA only when it transfers to another known in-file entry.
    # Keep uncataloged targets in the queue for boundary review.
    from . import queue_priority
    import capstone
    corpus = queue_priority.load_corpus(ROOT)
    md = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    md.detail = True
    transfer_stubs = set()
    known_starts = set(claimed)
    known_starts.update((item["file"], integer(item["offset"])) for item in output)
    for item in roots:
        name = item["file"]
        if name not in corpus:
            continue
        offset = integer(item["offset"])
        insn = next(md.disasm(corpus[name][offset:offset + 6], offset, count=1), None)
        if insn is None or insn.mnemonic.lower().split(".", 1)[0] != "bra":
            continue
        target = queue_priority._branch_target(insn, capstone)
        if target is not None and target != offset and 0 <= target < len(corpus[name]) and (name, target) in known_starts:
            transfer_stubs.add((name, offset))
    return [item for item in output if (item["file"], integer(item["offset"])) not in transfer_stubs]

def candidates() -> list[dict]:
    """Return the queue ordered by verified byte/template uniqueness."""
    from .queue_priority import rank_candidates
    return rank_candidates(candidate_inventory(), ROOT)

def historical_parks(function_id: str, current_events=None, ledger_texts=None) -> int:
    current_events = events() if current_events is None else current_events
    # A corrected CLOSE can repeat the same result for one attempt. Count
    # attempt IDs, not journal rows, so boundary corrections never add parks.
    parked_attempts={e.get("attempt_id") for e in current_events if e.get("function_id")==function_id and e.get("result") in {"NO_MATCH","PARTIAL"} and e.get("attempt_id")}
    count=len(parked_attempts)
    logged_attempts={e.get("attempt_id") for e in current_events}
    file_name, start = function_id.split(":[", 1)[0], function_id.split("[", 1)[1].split(",", 1)[0].lower()
    if ledger_texts is None:
        ledger_texts = [path.read_text(encoding="utf-8") for path in DOCS.glob("pre-park-*.md")]
    for text in ledger_texts:
        # Markdown ranges resolve an end offset; match only this identity's
        # file/start, and do not mirror a JSONL attempt already counted.
        for line in text.splitlines():
            # Only count the structured outcome field; evidence prose may mention another attempt's failure.
            if not re.match(r"^\s*(?:-\s*)?\d{4}-\d{2}-\d{2}T.*?[\u00b7|]\s*(?:NO_MATCH|PARTIAL)\s*[\u00b7|]", line, re.I):
                continue
            if f"{file_name.lower()}:[{start}," not in line.lower():
                continue
            attempt=re.search(r"attempt_id `([^`]+)`", line)
            if not attempt or attempt.group(1) not in logged_attempts:
                count += 1
    return count
def ladder(parks: int) -> dict:
    """Return the user-approved model tier and per-attempt time cap."""
    if parks <= 2:
        return {"model": "GPT-6 Luna", "effort": "medium", "budget_minutes": 10}
    if parks <= 5:
        return {"model": "GPT-6 Luna", "effort": "max", "budget_minutes": 30}
    return {"model": "GPT-6.1 Terra", "effort": "max", "budget_minutes": 30}

def claim_key(function_id: str, hypothesis: str, evidence: str) -> str:
    return digest([function_id,hypothesis,"queue-claim",evidence])


def sha256_argument(value: str, name: str) -> str:
    if not re.fullmatch(r"[0-9a-f]{64}", value):
        raise ValueError(f"{name} must be a lowercase SHA-256")
    return value
def find(function_id: str) -> dict:
    return next((x for x in candidate_inventory() if fid(x)==function_id), None) or (_ for _ in ()).throw(ValueError("unknown or ineligible function_id"))

def function_identity(function_id: str) -> tuple[str, int] | None:
    match = re.match(r"^([^:]+):\[(0x[0-9a-f]+),", function_id, re.I)
    if not match:
        return None
    return match.group(1).casefold(), int(match.group(2), 16)

def function_span(function_id: str) -> tuple[str, int, int | None] | None:
    match = re.match(r"^([^:]+):\[(0x[0-9a-f]+),(0x[0-9a-f]+|extent-pending)", function_id, re.I)
    if not match:
        return None
    start = int(match.group(2), 16)
    end = int(match.group(3), 16) if match.group(3).lower().startswith("0x") else None
    if end is not None and end <= start:
        end = None
    return match.group(1).casefold(), start, end

def _event_time(value: str | None) -> datetime:
    if value:
        try:
            return datetime.fromisoformat(value.replace("Z", "+00:00")).astimezone(timezone.utc)
        except ValueError:
            pass
    return datetime.min.replace(tzinfo=timezone.utc)

def documented_outcomes() -> list[tuple[str, int, int | None, datetime, int, str]]:
    """Return latest structured outcomes with any decoded spans preserved.

    Older dated ledgers predate the JSONL queue journal. Their BLOCKED and
    DEDUP_SKIPPED outcomes must still suppress automatic selection. A later
    queue START or REOPEN records an explicit new-evidence retry and takes
    precedence; a later CLOSE records its result. Keeping logged end offsets
    lets a blocked body suppress overlapping queue entries whose catalog
    start differs from the older reviewed function start.
    """
    latest: dict[tuple[str, int, int | None], tuple[datetime, int, str]] = {}
    order = 0

    def record(function_id: str, result: str, at: str | None) -> None:
        nonlocal order
        span = function_span(function_id)
        if span is None:
            return
        order += 1
        value = (_event_time(at), order, result.upper())
        if span not in latest or value[:2] >= latest[span][:2]:
            latest[span] = value

    result_pattern = re.compile(r"[\u00b7|]\s*`?(MATCH|NO_MATCH|PARTIAL|BLOCKED|DEDUP_SKIPPED)`?\s*[\u00b7|]", re.I)
    function_pattern = re.compile(r"function_id\s+`?([^\s|`]+)", re.I)
    time_pattern = re.compile(r"^\s*(?:-\s*)?(\d{4}-\d{2}-\d{2}T\S+)")
    for path in sorted(DOCS.glob("pre-park-*.md")):
        for line in path.read_text(encoding="utf-8").splitlines():
            result = result_pattern.search(line)
            identity = function_pattern.search(line)
            timestamp = time_pattern.search(line)
            if result and identity and timestamp:
                record(identity.group(1), result.group(1), timestamp.group(1))

    for event in events():
        event_name = event.get("event")
        if event_name == "CLOSE" and event.get("result"):
            record(event.get("function_id", ""), event["result"], event.get("at"))
        elif event_name in {"START", "REOPEN"}:
            record(event.get("function_id", ""), "REOPEN", event.get("claimed_at") or event.get("at"))
    return [(*span, *value) for span, value in latest.items()]

def _candidate_outcome(item: dict, outcomes) -> str | None:
    name = item["file"].casefold()
    start = int(item["offset"], 16)
    length = item.get("candidate_length")
    end = start + int(length) if length is not None else None
    ranges = [(part["start"], part["end_exclusive"]) for part in (item.get("track_d") or item.get("track_c2") or {}).get("ranges", [])]
    matches = []
    for file_name, prior_start, prior_end, at, order, result in outcomes:
        if file_name != name:
            continue
        if prior_end is None:
            overlaps = prior_start == start
        elif ranges:
            overlaps = any(prior_start < high and low < prior_end for low, high in ranges)
        elif end is None:
            overlaps = prior_start <= start < prior_end
        else:
            overlaps = prior_start < end and start < prior_end
        if overlaps:
            matches.append((at, order, result))
    return max(matches)[2] if matches else None

def next_item(state: dict) -> dict:
    outcomes = documented_outcomes()
    for item in candidates():
        key=fid(item)
        if key in state["claims"] or key in state["closed"]:
            continue
        if _candidate_outcome(item, outcomes) in {"BLOCKED", "DEDUP_SKIPPED", "MATCH"}:
            continue
        return item
    raise ValueError("no eligible unclaimed function")

def command_next(args):
    state=load_state(); item=next_item(state); out={"function_id":fid(item),"candidate":item,"parks":historical_parks(fid(item)),"ladder":ladder(historical_parks(fid(item)))}; print(json.dumps(out,indent=2,sort_keys=True))

def validate_track_c2_claim(item, target_hash):
    """Revalidate map, image, exact ranges, and manifest before a claim."""
    from .build_function_queue import TrackC2Image, _check_code_map_bindings, sha
    map_path = ROOT / "reference/code_map.json"
    raw = map_path.read_bytes()
    metadata = dict(item.get("track_c2", {}))
    if metadata.pop("code_map_sha256", None) != sha(raw):
        raise ValueError("stale Track C2 code-map SHA-256")
    code_map = json.loads(raw)
    _check_code_map_bindings(ROOT, code_map)
    name = item["file"]
    image = next((row for row in code_map["images"] if row["file"] == name), None)
    catalog = json.loads((ROOT / "reference/ghidra_function_discovery.json").read_text(encoding="utf-8"))
    record = next((row for row in catalog["files"] if row["file"] == name), None)
    if image is None or record is None:
        raise ValueError("Track C2 image or catalog is missing")
    blob = (ROOT / "extracted/full/files" / name).read_bytes()
    manifest = json.loads((ROOT / "reference/manifest.json").read_text(encoding="utf-8"))
    actual = TrackC2Image(image, blob, record, manifest).body(integer(item["offset"]))
    if actual != metadata or target_hash != actual["sha256"]:
        raise ValueError("Track C2 claim does not bind the current callback body")


def validate_track_f_claim(item, target_hash):
    from . import track_f
    from .build_function_queue import _check_code_map_bindings
    start = integer(item['offset'])
    end = track_f.BODIES.get(start)
    if item['file'] != track_f.COM or end is None:
        raise ValueError('unproved Track F identity')
    code_map = json.loads((ROOT / 'reference/code_map.json').read_bytes())
    _check_code_map_bindings(ROOT, code_map)
    com, btl, _, _ = track_f.load_inputs(ROOT)
    evidence = json.loads((ROOT / track_f.EVIDENCE).read_bytes())
    edges = track_f.resolve(item['file'], com, btl, evidence)
    if (code_map.get('track_f', {}).get('edges') != edges or
            not any(edge['target'] == start for edge in edges) or
            track_f.digest(com[start:end]) != target_hash):
        raise ValueError('Track F claim does not bind an observed handler')


def validate_track_e_claim(item, target_hash):
    from .track_e import for_file
    track_e = for_file(item.get('file'))
    from .build_function_queue import _check_code_map_bindings, sha
    raw = (ROOT / 'reference/code_map.json').read_bytes()
    code_map = json.loads(raw)
    _check_code_map_bindings(ROOT, code_map)
    metadata = dict(item.get('track_e', {}))
    if metadata.pop('code_map_sha256', None) != sha(raw) or item.get('file') != track_e.BTL:
        raise ValueError('stale Track E claim')
    _, btl, _, _ = track_e.load_inputs(ROOT)
    catalog = json.loads((ROOT / 'reference/ghidra_function_discovery.json').read_text(encoding='utf-8'))
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    image = next(row for row in code_map['images'] if row['file'] == track_e.COM)
    record = next(row for row in catalog['files'] if row['file'] == track_e.COM)
    if code_map.get(track_e.MAP_KEY) != track_e.build_map(ROOT, image, record, manifest):
        raise ValueError('Track E vector map does not reproduce')
    body = next((row for row in code_map.get(track_e.MAP_KEY, {}).get('bodies', [])
                 if row['start'] == integer(item['offset'])), None)
    if (body is None or metadata != body or target_hash != body['sha256'] or
            sha(btl[body['start']:body['end_exclusive']]) != target_hash):
        raise ValueError('Track E claim does not bind a supported vector body')

def claim_transition(args, state, item, journal, ledger_texts=None):
    key=fid(item)
    if key in state["claims"]: raise ValueError(f"already claimed by {state['claims'][key]['owner']}")
    closed=state["closed"].get(key)
    if closed and closed.get("result") == "MATCH": raise ValueError("function is matched")
    if closed and closed.get("result") in {"BLOCKED", "DEDUP_SKIPPED"}:
        if args.evidence_digest == closed.get("evidence_digest"):
            if closed.get("result") == "DEDUP_SKIPPED":
                raise ValueError("dedup_skipped: supply a changed evidence digest before retrying")
            raise ValueError("blocked: supply a changed observable trigger digest")
        state["closed"].pop(key)
    elif closed and closed.get("result") in {"NO_MATCH", "PARTIAL"}:
        # Move on after a concluded attempt; a materially different retry
        # is allowed, while an identical dedup_key is rejected below.
        state["closed"].pop(key)
    parks=historical_parks(key, journal, ledger_texts)
    assignment=ladder(parks)
    override = getattr(args, "worker_model", None)
    authorization = getattr(args, "worker_authorization", None)
    if bool(override) != bool(authorization):
        raise ValueError("worker override requires both --worker-model and --worker-authorization")
    scheduled_assignment = dict(assignment)
    if override:
        assignment = {**assignment, "model": override,
                      "effort": getattr(args, "worker_effort", None) or "session-configured"}
    if not args.evidence_digest:
        raise ValueError("evidence digest is required for a claim")
    evidence=sha256_argument(args.evidence_digest, "evidence digest")
    receipt=sha256_argument(args.receipt_sha256, "receipt SHA-256")
    target=sha256_argument(args.target_sha256, "canonical target SHA-256")
    if item.get("kind") == "track_c2_callback":
        validate_track_c2_claim(item, target)
    if item.get('kind') == 'scenario_one_actor':
        from . import scenario_one
        from .build_function_queue import _check_code_map_bindings, sha
        mapped = json.loads((ROOT / 'reference/code_map.json').read_bytes())
        _check_code_map_bindings(ROOT, mapped)
        com, btl, _, proof = scenario_one.load_inputs(ROOT)
        start = integer(item['offset'])
        if (item['file'] != scenario_one.COM or start not in scenario_one.RANGES or
                mapped['scenario_one']['observed_edges'] != scenario_one.resolve(item['file'], com, btl, proof)
                or sha(com[start:scenario_one.RANGES[start]]) != target):
            raise ValueError('invalid COM_10 contextual claim')
    if item.get('kind') == 'track_f_handler':
        validate_track_f_claim(item, target)
    if item.get('kind') == 'track_e_battle_vector':
        validate_track_e_claim(item, target)
    ck=digest([key,target,args.hypothesis,args.approach,args.toolchain,evidence])
    if any(e.get("attempt_id") == args.attempt_id for e in journal):
        raise ValueError("duplicate attempt_id")
    prior=[e for e in journal if e.get("dedup_key")==ck and e.get("result") in {"NO_MATCH","PARTIAL","MATCH","DEDUP_SKIPPED"}]
    if prior: raise ValueError("dedup_skipped: identical completed attempt exists")
    record={"function_id":key,"owner":args.owner,"attempt_id":args.attempt_id,"claimed_at":now(),"parks":parks,"ladder":assignment,"dedup_key":ck,"hypothesis":args.hypothesis,"approach":args.approach,"toolchain":args.toolchain,"canonical_target_sha256":target,"evidence_digest":evidence,"receipt_sha256":receipt}
    if override:
        record.update(scheduled_ladder=scheduled_assignment, worker_authorization=authorization)
    state["claims"][key]=record
    return {"event":"START",**record}

def command_claim(args):
    with locked():
        journal=events(); state=load_state(journal)
        item=find(args.function_id) if args.function_id else next_item(state)
        event=claim_transition(args, state, item, journal)
        # Persist the journal first; load_state can replay it after a crash.
        append(event); save_state(state)
        print(json.dumps({k:v for k,v in event.items() if k != "event"},indent=2,sort_keys=True))
def command_release(args):
    with locked():
        state=load_state(); record=state["claims"].pop(args.function_id,None)
        if not record: raise ValueError("function is not claimed")
        if record["owner"] != args.owner or record["attempt_id"] != args.attempt_id: raise ValueError("claim owner/attempt mismatch")
        event={"event":"RELEASE","at":now(),**record,"reason":args.reason}
        append(event); save_state(state)
def close_transition(args, state, match_context=None):
    result=args.result.upper()
    if result not in {"MATCH","NO_MATCH","PARTIAL","BLOCKED","DEDUP_SKIPPED"}: raise ValueError("invalid result")
    record=state["claims"].pop(args.function_id,None)
    if not record: raise ValueError("function is not claimed")
    if record["owner"] != args.owner or record["attempt_id"] != args.attempt_id: raise ValueError("claim owner/attempt mismatch")
    event={"event":"CLOSE","result":result,"at":now(),**record,"evidence":args.evidence}
    if result == "MATCH":
        if match_context is None:
            match_context = match_evidence(args.receipt_path)
        enrolled, receipt_path, actual_receipt, receipt_data, manifest, units = match_context
        file_name, offset=args.function_id.split(":[",1)[0], integer(args.function_id.split("[",1)[1].split(",",1)[0])
        if (file_name,offset) not in enrolled: raise ValueError("MATCH requires enrolled canonical identity")
        unit=units.get((file_name, offset))
        if unit is None or unit.get("id") not in receipt_data.get("assembly_units", []):
            raise ValueError("MATCH gate receipt does not cover the enrolled function")
        reference_iso=next((item for item in manifest.get("files", [])
                            if item.get("role")=="track_1_data"),None)
        if not reference_iso or receipt_data.get("iso",{}).get("sha256")!=reference_iso.get("sha256"):
            raise ValueError("MATCH gate receipt does not reproduce the canonical ISO hash")
        event["baseline_receipt_sha256"]=record["receipt_sha256"]
        event["receipt_sha256"]=actual_receipt
        # Keep machine-specific workstation paths out of the tracked queue
        # journal while retaining the portable receipt name.
        event["receipt_path"]=receipt_path.name
    if result in {"MATCH","BLOCKED","DEDUP_SKIPPED","NO_MATCH","PARTIAL"}: state["closed"][args.function_id]=event
    return event

def match_evidence(receipt_value):
    if not receipt_value:
        raise ValueError("MATCH requires --receipt-path")
    receipt_path=Path(receipt_value)
    if not receipt_path.is_file():
        raise ValueError("MATCH requires an existing receipt path")
    raw=receipt_path.read_bytes()
    actual_receipt=hashlib.sha256(raw).hexdigest()
    try:
        receipt_data=json.loads(raw)
    except (ValueError, UnicodeError) as exc:
        raise ValueError("MATCH receipt SHA-256 evidence is not a valid integrated gate receipt") from exc
    if receipt_data.get("status") not in {"STATIC WHOLE-DISC GATE VERIFIED; runtime proof absent", "WHOLE-DISC GATE VERIFIED"}:
        raise ValueError("MATCH requires a verified integrated whole-disc gate receipt")
    manifest=json.loads((ROOT/"reference"/"manifest.json").read_text(encoding="utf-8"))
    units={(item.get("file"), int(item.get("primary_entry", item.get("start",-1)))):item
           for item in manifest.get("assembly_units", [])}
    # The manifest and gate receipt are current even before the derived queue
    # is rebuilt. Close verified claims against those authoritative inputs.
    enrolled=set(units)
    return enrolled, receipt_path, actual_receipt, receipt_data, manifest, units

def command_close(args):
    with locked():
        state=load_state(); event=close_transition(args, state)
        append(event); save_state(state); print(json.dumps(event,indent=2,sort_keys=True))

def read_batch(path, required, optional=()):
    """Read a JSON array of command argument objects from a path or stdin."""
    from types import SimpleNamespace
    try:
        data = json.loads(sys.stdin.read() if path == "-" else Path(path).read_text(encoding="utf-8"))
    except (OSError, UnicodeError, ValueError) as exc:
        raise ValueError(f"cannot read batch JSON: {exc}") from exc
    if not isinstance(data, list) or not data:
        raise ValueError("batch must be a nonempty JSON array")
    allowed = set(required) | set(optional)
    result = []
    for index, row in enumerate(data, 1):
        if not isinstance(row, dict) or set(row) - allowed or set(required) - set(row):
            raise ValueError(f"batch item {index}: missing or unknown fields")
        if any(not isinstance(value, str) for value in row.values()):
            raise ValueError(f"batch item {index}: fields must be strings")
        result.append(SimpleNamespace(**{**dict.fromkeys(optional), **row}))
    return result

def command_claim_batch(args):
    rows = read_batch(args.spec, ("function_id", "owner", "attempt_id", "hypothesis", "approach", "toolchain", "target_sha256", "evidence_digest", "receipt_sha256"),
                      ("worker_model", "worker_effort", "worker_authorization"))
    with locked():
        journal = events()
        state = load_state(journal)
        inventory = {fid(item): item for item in candidate_inventory()}
        # The dated ledgers can be large. Only structured failed attempts can
        # affect the park count; retain those lines once for the whole batch.
        outcome = re.compile(r"^\s*(?:-\s*)?\d{4}-\d{2}-\d{2}T.*?[\u00b7|]\s*(?:NO_MATCH|PARTIAL)\s*[\u00b7|]", re.I)
        ledgers = ["\n".join(line for path in DOCS.glob("pre-park-*.md")
                              for line in path.read_text(encoding="utf-8").splitlines()
                              if outcome.match(line))]
        pending = []
        for row in rows:
            item = inventory.get(row.function_id)
            if item is None:
                raise ValueError("unknown or ineligible function_id")
            event = claim_transition(row, state, item, journal, ledgers)
            pending.append(event)
            journal.append(event)
        append_batch_atomic(pending)
        save_state(state)
    print(json.dumps({"claimed": len(pending)}))

def command_close_batch(args):
    rows = read_batch(args.spec, ("function_id", "owner", "attempt_id", "result", "evidence"), ("receipt_path",))
    with locked():
        state = load_state()
        pending = []
        receipts = {}
        for row in rows:
            context = None
            if row.result.upper() == "MATCH":
                if row.receipt_path not in receipts:
                    receipts[row.receipt_path] = match_evidence(row.receipt_path)
                context = receipts[row.receipt_path]
            pending.append(close_transition(row, state, context))
        append_batch_atomic(pending)
        save_state(state)
    print(json.dumps({"closed": len(pending)}))

def command_dedupe(args):
    from datetime import date
    from .queue_dedupe import run
    run_date = date.fromisoformat(args.date) if args.date else None
    run(apply=args.apply, run_date=run_date, reconcile=args.reconcile)

def command_ghidra_import(args):
    """Import validated per-binary Ghidra reports and rebuild ranked candidates.

    The append-only queue journal and active claim state are not rewritten.
    """
    from .ghidra_discover import import_reports
    from .build_function_queue import build
    before_state = STATE.read_bytes() if STATE.exists() else None
    imported = import_reports(ROOT, args.report_dir)
    result = build()
    QUEUE.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    after_state = STATE.read_bytes() if STATE.exists() else None
    if before_state != after_state:
        raise RuntimeError("Ghidra import unexpectedly changed the closed/active queue journal")
    ghidra_candidates = sum(item.get("kind") == "ghidra_function" for item in result.get("queue", []))
    ranked = candidates()
    tier_counts = {str(tier): sum(item.get("priority_tier") == tier for item in ranked)
                   for tier in (1, 2, 3)}
    top_ghidra = [item for item in ranked if item.get("kind") == "ghidra_function"][:12]
    print(json.dumps({**imported,
                      "metadata_path": str(imported["metadata_path"]) if imported.get("metadata_path") else None,
                      "queue_entries": len(result.get("queue", [])),
                      "ghidra_function_candidates": ghidra_candidates,
                      "ranked_tier_counts": tier_counts,
                      "top_ghidra_candidates": top_ghidra,
                      "closed_or_active_journal_unchanged": True}, indent=2, sort_keys=True))

def main():
    parser=argparse.ArgumentParser(); sub=parser.add_subparsers(dest="cmd",required=True)
    sub.add_parser("next").set_defaults(func=command_next)
    c=sub.add_parser("claim")
    c.add_argument("function_id",nargs="?")
    c.add_argument("--owner",required=True)
    c.add_argument("--attempt-id",required=True)
    c.add_argument("--hypothesis",required=True)
    c.add_argument("--approach",required=True)
    c.add_argument("--toolchain",required=True)
    c.add_argument("--target-sha256",required=True)
    c.add_argument("--evidence-digest",required=True)
    c.add_argument("--receipt-sha256",required=True)
    c.add_argument("--worker-model", help="actual worker identity for an explicitly authorized override")
    c.add_argument("--worker-effort", help="actual effort for the authorized worker override")
    c.add_argument("--worker-authorization", help="dated user authorization; required with --worker-model")
    c.set_defaults(func=command_claim)
    cb=sub.add_parser("claim-batch", help="atomically claim a JSON array of candidate arguments")
    cb.add_argument("spec", help="JSON file path, or - for stdin")
    cb.set_defaults(func=command_claim_batch)
    r=sub.add_parser("release"); r.add_argument("function_id"); r.add_argument("--owner",required=True); r.add_argument("--attempt-id",required=True); r.add_argument("--reason",required=True); r.set_defaults(func=command_release)
    z=sub.add_parser("close"); z.add_argument("function_id"); z.add_argument("--owner",required=True); z.add_argument("--attempt-id",required=True); z.add_argument("--result",required=True); z.add_argument("--evidence",required=True); z.add_argument("--receipt-path"); z.set_defaults(func=command_close)
    zb=sub.add_parser("close-batch", help="atomically close a JSON array of claim arguments")
    zb.add_argument("spec", help="JSON file path, or - for stdin")
    zb.set_defaults(func=command_close_batch)
    d=sub.add_parser("dedupe", help="preview or batch-close exact screened byte aliases")
    d.add_argument("--apply", action="store_true", help="write one batch to the queue journal and dated ledger")
    d.add_argument("--reconcile", action="store_true", help="reopen previous batch skips without a direct PARTIAL/BLOCKED anchor")
    d.add_argument("--date", help="ledger date in YYYY-MM-DD form; defaults to local date")
    d.set_defaults(func=command_dedupe)
    g=sub.add_parser("ghidra-import", help="merge validated Ghidra per-binary function/XREF reports into the ranked candidate queue")
    g.add_argument("--report-dir", type=Path, required=True)
    g.set_defaults(func=command_ghidra_import)
    try:
        args=parser.parse_args()
        args.func(args)
    except ValueError as exc: print(f"queue: {exc}",file=sys.stderr); raise SystemExit(2)
if __name__=="__main__": main()
