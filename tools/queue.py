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

def load_state() -> dict:
    if not STATE.exists():
        data = {"schema_version": 1, "claims": {}, "closed": {}}
    else:
        data = json.loads(STATE.read_text(encoding="utf-8"))
        if data.get("schema_version") != 1 or not isinstance(data.get("claims"), dict) or not isinstance(data.get("closed"), dict):
            raise ValueError("invalid queue state")
    # JSONL is the durable operation journal.  A process can die after the
    # journal append and before replacing state; replay unfinished STARTs.
    for event in events():
        key = event.get("function_id")
        if event.get("event") == "START" and key:
            # A new, distinct attempt supersedes the previous concluded state.
            # Replay must preserve that transition after a restart or release.
            data["closed"].pop(key, None)
            if key not in data["claims"]:
                fields = ("function_id", "owner", "attempt_id", "claimed_at", "parks", "ladder", "dedup_key", "hypothesis", "approach", "toolchain", "canonical_target_sha256", "evidence_digest", "receipt_sha256")
                data["claims"][key] = {k: event[k] for k in fields}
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
    LOG.parent.mkdir(parents=True, exist_ok=True)
    with LOG.open("a", encoding="utf-8", newline="\n") as stream:
        stream.write(canonical(event) + "\n")
        stream.flush()
        os.fsync(stream.fileno())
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
        if item["kind"] not in {"direct_call_target", "post_copy_entry", "entry_root"}: continue
        output.append(item)
    return output

def candidates() -> list[dict]:
    """Return the queue ordered by verified byte/template uniqueness."""
    from .queue_priority import rank_candidates
    return rank_candidates(candidate_inventory(), ROOT)

def historical_parks(function_id: str) -> int:
    current_events = events()
    # A corrected CLOSE can repeat the same result for one attempt. Count
    # attempt IDs, not journal rows, so boundary corrections never add parks.
    parked_attempts={e.get("attempt_id") for e in current_events if e.get("function_id")==function_id and e.get("result") in {"NO_MATCH","PARTIAL"} and e.get("attempt_id")}
    count=len(parked_attempts)
    logged_attempts={e.get("attempt_id") for e in current_events}
    file_name, start = function_id.split(":[", 1)[0], function_id.split("[", 1)[1].split(",", 1)[0].lower()
    for path in DOCS.glob("pre-park-*.md"):
        text=path.read_text(encoding="utf-8")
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
def next_item(state: dict) -> dict:
    for item in candidates():
        key=fid(item)
        if key not in state["claims"] and key not in state["closed"]: return item
    raise ValueError("no eligible unclaimed function")

def command_next(args):
    state=load_state(); item=next_item(state); out={"function_id":fid(item),"candidate":item,"parks":historical_parks(fid(item)),"ladder":ladder(historical_parks(fid(item)))}; print(json.dumps(out,indent=2,sort_keys=True))
def command_claim(args):
    with locked():
        state=load_state(); item=find(args.function_id) if args.function_id else next_item(state); key=fid(item)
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
        parks=historical_parks(key)
        assignment=ladder(parks)
        if not args.evidence_digest:
            raise ValueError("evidence digest is required for a claim")
        evidence=sha256_argument(args.evidence_digest, "evidence digest")
        receipt=sha256_argument(args.receipt_sha256, "receipt SHA-256")
        target=sha256_argument(args.target_sha256, "canonical target SHA-256")
        ck=digest([key,target,args.hypothesis,args.approach,args.toolchain,evidence])
        if any(e.get("attempt_id") == args.attempt_id for e in events()):
            raise ValueError("duplicate attempt_id")
        prior=[e for e in events() if e.get("dedup_key")==ck and e.get("result") in {"NO_MATCH","PARTIAL","MATCH","DEDUP_SKIPPED"}]
        if prior: raise ValueError("dedup_skipped: identical completed attempt exists")
        record={"function_id":key,"owner":args.owner,"attempt_id":args.attempt_id,"claimed_at":now(),"parks":parks,"ladder":assignment,"dedup_key":ck,"hypothesis":args.hypothesis,"approach":args.approach,"toolchain":args.toolchain,"canonical_target_sha256":target,"evidence_digest":evidence,"receipt_sha256":receipt}
        # Persist the journal first; load_state can replay it after a crash.
        append({"event":"START",**record})
        state["claims"][key]=record
        save_state(state)
        print(json.dumps(record,indent=2,sort_keys=True))
def command_release(args):
    with locked():
        state=load_state(); record=state["claims"].pop(args.function_id,None)
        if not record: raise ValueError("function is not claimed")
        if record["owner"] != args.owner or record["attempt_id"] != args.attempt_id: raise ValueError("claim owner/attempt mismatch")
        event={"event":"RELEASE","at":now(),**record,"reason":args.reason}
        append(event); save_state(state)
def command_close(args):
    result=args.result.upper()
    if result not in {"MATCH","NO_MATCH","PARTIAL","BLOCKED","DEDUP_SKIPPED"}: raise ValueError("invalid result")
    with locked():
        state=load_state(); record=state["claims"].pop(args.function_id,None)
        if not record: raise ValueError("function is not claimed")
        if record["owner"] != args.owner or record["attempt_id"] != args.attempt_id: raise ValueError("claim owner/attempt mismatch")
        event={"event":"CLOSE","result":result,"at":now(),**record,"evidence":args.evidence}
        if result == "MATCH":
            enrolled=accepted()
            file_name, offset=args.function_id.split(":[",1)[0], integer(args.function_id.split("[",1)[1].split(",",1)[0])
            if (file_name,offset) not in enrolled: raise ValueError("MATCH requires enrolled canonical identity")
            if not args.receipt_path:
                raise ValueError("MATCH requires --receipt-path")
            receipt_path=Path(args.receipt_path)
            if not receipt_path.is_file():
                raise ValueError("MATCH requires an existing receipt path")
            actual_receipt=hashlib.sha256(receipt_path.read_bytes()).hexdigest()
            if actual_receipt != record["receipt_sha256"]:
                raise ValueError("MATCH receipt SHA-256 does not match the claimed evidence")
        if result in {"MATCH","BLOCKED","DEDUP_SKIPPED","NO_MATCH","PARTIAL"}: state["closed"][args.function_id]=event
        append(event); save_state(state); print(json.dumps(event,indent=2,sort_keys=True))
def command_dedupe(args):
    from datetime import date
    from .queue_dedupe import run
    run_date = date.fromisoformat(args.date) if args.date else None
    run(apply=args.apply, run_date=run_date, reconcile=args.reconcile)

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
    c.set_defaults(func=command_claim)
    r=sub.add_parser("release"); r.add_argument("function_id"); r.add_argument("--owner",required=True); r.add_argument("--attempt-id",required=True); r.add_argument("--reason",required=True); r.set_defaults(func=command_release)
    z=sub.add_parser("close"); z.add_argument("function_id"); z.add_argument("--owner",required=True); z.add_argument("--attempt-id",required=True); z.add_argument("--result",required=True); z.add_argument("--evidence",required=True); z.add_argument("--receipt-path"); z.set_defaults(func=command_close)
    d=sub.add_parser("dedupe", help="preview or batch-close exact screened byte aliases")
    d.add_argument("--apply", action="store_true", help="write one batch to the queue journal and dated ledger")
    d.add_argument("--reconcile", action="store_true", help="reopen previous batch skips without a direct PARTIAL/BLOCKED anchor")
    d.add_argument("--date", help="ledger date in YYYY-MM-DD form; defaults to local date")
    d.set_defaults(func=command_dedupe)
    try:
        args=parser.parse_args()
        args.func(args)
    except ValueError as exc: print(f"queue: {exc}",file=sys.stderr); raise SystemExit(2)
if __name__=="__main__": main()
