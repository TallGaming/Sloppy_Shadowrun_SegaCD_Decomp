"""Positive COM_11 edges before the observed return to SRUN_A."""
import json
from collections import Counter

from .track_f import COM, COM_HASH, BTL_HASH, RAM, digest, encode, number, require, script_target

PROOF = 'reference/victory_evidence.json'
BOOT = '664ba839051c1074de5b526ba5a902f8b4f073e43fe9b9e63a39a1bbc389e275'
SCHEDULE = '12ab295f4ff3de2ba47fce04da479bcda4859bebced8ff1f8b5d8cd6600306c9'
PROOF_HASH = '2315ae50d54c88db286bf169b3ec1f9f2a52d4ca0d3d60a46ad27607dc05ee74'
RESUMES = (0xb2a8, 0xb3ea, 0xb41a, 0xb42e, 0xb432, 0xb49a)
RETURNS = (0xb43e, 0xb4a6)


def extract(run):
    """Recheck the bound capture and retain only concrete transfer witnesses."""
    from .trace_subcpu_gx import verify_capture

    raw = (run / 'validated-boot-receipt.json').read_bytes()
    require(digest(raw) == BOOT, 'wrong victory receipt')
    boot = json.loads(raw)
    verify_capture(run, boot)
    trace = json.loads((run / 'trace.json').read_bytes())
    video = trace['video_samples']
    require(digest(json.dumps(video, sort_keys=True).encode()) == boot['video_samples_sha256'],
            'video index mismatch')
    for name, sample in video.items():
        require(digest((run / name).read_bytes()) == sample['sha256'], 'wrong video frame')
    events = json.loads((run / 'wordram-events.json').read_bytes())
    require(len(events) == boot['event_count'], 'wrong event count')
    return collect(boot, events)


def collect(boot, events):
    counts, first, resumes = Counter(), {}, Counter()
    writes = []
    selector = None
    for i, row in enumerate(events):
        require(row['sequence'] == i, 'wrong event sequence')
        if not 128594 <= row['frame'] <= 159000:
            continue
        pc = row['address'] - RAM
        if row['kind'] == 'record_write' and 135504 <= row['frame'] <= 135679:
            if pc < 0xd2bc and pc + row['width'] > 0xd2b8:
                require(pc == 0xd2b8 and row['width'] == 4 and row['value'] == RAM + 0xa502
                        and row['cpu'] == 'main', 'saved return overwritten')
                writes.append([i, row['frame'], row['main_exec_pc'] - RAM])
        if row['kind'] == 'script_pc' and pc == 0x15d2:
            index = row['main']['d'][1] & 65535
            if index in (4 * 0x3b, 4 * 0xe, 4 * 0x27):
                target = row['main']['a'][0]
                require(row['mode'] == '2M' and events[i + 1]['kind'] == 'handler_entry'
                        and events[i + 1]['address'] == target, 'bad script transfer')
                key = pc, target - RAM, index // 4
                counts[key] += 1
                first.setdefault(key, [i, row['frame'], row['cursor'] - 4, row['main']['d'][0] & 65535])
        if row['kind'] == 'scheduler' and pc == 0x3bb6:
            target = row['main']['a'][1] - RAM
            if target in (0xb620, 0xb640):
                require(row['record'] == row['main']['a'][0] and row['record'] % 128 == 0
                        and row['continuation'] == RAM + target and events[i + 1]['kind'] == 'handler_entry'
                        and events[i + 1]['address'] == RAM + target, 'bad victory resume')
                key = pc, target, None
                counts[key] += 1
                first.setdefault(key, [i, row['frame']])
            if target in RESUMES and 135506 <= row['frame'] <= 135679:
                require(writes and row['record'] == row['main']['a'][0] == 0xffd280
                        and row['saved'] == RAM + 0xa502 and row['continuation'] == RAM + target
                        and events[i + 1]['kind'] == 'handler_entry'
                        and events[i + 1]['address'] == RAM + target, 'bad movement resume')
                resumes[target] += 1
        if row['kind'] != 'combat_pc':
            continue
        if pc == 0x4174:
            selector = row['main']['d'][0] & 65535
        if pc not in (*RETURNS, 0x417a, 0x42ec, 0x9fc6):
            continue
        target = row['main']['a'][2]
        require(events[i + 1]['kind'] == 'handler_entry' and
                events[i + 1]['address'] == target, 'missing combat destination')
        slot = None
        if pc == 0x417a:
            slot = selector
            require(slot is not None and slot < 8 and
                    row['main']['d'][0] & 65535 == slot * 4, 'bad action selector')
            selector = None
        if pc in RETURNS:
            require(row['saved'] == target == RAM + 0xa502 and
                    row['record'] == row['main']['a'][0] == 0xffd280, 'wrong return')
        key = pc, target - RAM, slot
        counts[key] += 1
        first.setdefault(key, [i, row['frame']])
    require(set(resumes) == set(RESUMES) and [w[2] for w in writes] == [0xb234, 0xb484],
            'missing movement history')
    return dict(boot=boot, writes=writes, resumes=sorted(map(list, resumes.items())),
                edges=[[*k, *first[k], n] for k, n in sorted(counts.items())])


def resolve(name, com, btl, proof):
    boot = proof['boot']
    require(name == COM and digest(com) == boot['com_sha256'] == COM_HASH and
            digest(btl) == boot['btl_sha256'] == BTL_HASH and boot['dropped_events'] == 0 and
            boot['input_schedule_sha256'] == SCHEDULE and boot['last_frame'] == 171200 and
            boot['status'] == 'UNIFIED_COM_11_BTL_11_BOOT_VERIFIED' and
            digest(encode(proof)) == PROOF_HASH, 'wrong victory evidence')
    result = []
    for pc, target, slot, sequence, frame, *operands, count in proof['edges']:
        if pc == 0x417a:
            require(0 <= slot < 8 and number(com, 0x417c + 4 * slot) == RAM + target,
                    'wrong action pointer')
        if pc == 0x15d2:
            cursor, argument = operands
            require(script_target(com, btl, cursor, slot, argument) ==
                    number(com, 0x15de + 4 * slot) == RAM + target, 'wrong victory opcode')
        elif pc != 0x3bb6:
            require(number(com, pc, 2) == 0x4ed2, 'expected JMP (A2)')
        result.append(dict(site=pc, target=target, selector=slot, sequence=sequence,
                           frame=frame, count=count))
    return result
