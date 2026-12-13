"""Observed COM_11 scheduler transfers during the extended combat replay."""
import json

from .track_f import COM, COM_HASH, BTL_HASH, RAM, check_entry, digest, encode, require

PROOF = 'reference/combat_evidence.json'
PROOF_HASH = '8567f7f7189567feea1dccdbfdd17cbc7a247599e4c9f180249be9445ea3c398'
BOOT = '153f9066bb9b5173678363a0adbd20df2b57180a26a845e677a63ff7a9c6c36c'
SCHEDULE = 'fd99e4a4acf35009c97acbabf9e6e3b6277549645e48334cdfbd34c422c89dd6'
CHECKPOINT = 133680
LAST = 164599


def extract(run):
    """Keep the first witness for each new PC plus the original +401E call."""
    from .trace_subcpu_gx import verify_capture

    raw = (run / 'validated-boot-receipt.json').read_bytes()
    require(digest(raw) == BOOT, 'wrong combat capture')
    boot = json.loads(raw)
    verify_capture(run, boot)
    events = json.loads((run / 'wordram-events.json').read_bytes())
    seen, calls, visits = set(), {}, []
    for index, row in enumerate(events):
        require(row['sequence'] == index and row['frame'] <= LAST, 'combat event order')
        if row['address'] == RAM + 0x401e and row['kind'] in ('combat_pc', 'handler_entry'):
            visits.append(row['frame'])
        if row['kind'] != 'scheduler' or row['address'] != RAM + 0x3bb6:
            continue
        slot, target = row['main']['a'][:2]
        require(row['record'] == slot and slot % 128 == 0, 'scheduler slot')
        check_entry(events, row, target, row['continuation'])
        if target not in seen and (row['frame'] > CHECKPOINT or target == RAM + 0x401e):
            calls[target] = [index, row['frame'], slot, target]
        seen.add(target)
    return dict(boot=boot, calls=[calls[t] for t in sorted(calls)], visits_401e=visits)


def resolve(name, com, btl, proof):
    receipt = proof['boot']
    require(name == COM and digest(com) == receipt['com_sha256'] == COM_HASH
            and digest(btl) == receipt['btl_sha256'] == BTL_HASH
            and receipt['input_schedule_sha256'] == SCHEDULE and receipt['last_frame'] == LAST
            and receipt['dropped_events'] == 0
            and receipt['status'] == 'UNIFIED_COM_11_BTL_11_BOOT_VERIFIED'
            and digest(encode(proof)) == PROOF_HASH, 'wrong combat evidence')
    return [dict(site=0x3bb6, target=pc - RAM, sequence=index, frame=frame, record=slot)
            for index, frame, slot, pc in proof['calls']]
