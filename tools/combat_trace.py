"""Observed COM_11 scheduler transfers during the extended combat replay."""
import json

from .track_f import COM, COM_HASH, BTL_HASH, RAM, check_entry, digest, encode, require

PROOF = 'reference/combat_evidence.json'
PROOF_HASH = '8936e897b88523fcf1a0ae2f4b671aeea4dc24098c98184e691754eeae1987d4'
BOOT = '67afa351792e6b9737a8040f56f53c8ce37247b4c6b99edbd833dd7146c1f21b'
SCHEDULE = 'd0de875eca7c2bd949e8a1645ea3a833e23d764dc949336770507d173bd46583'
CHECKPOINT = 133680
LAST = 143320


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
