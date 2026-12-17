"""Observed COM_11 dispatches. No inference across overlays or unobserved slots."""
from __future__ import annotations

import json
from collections import Counter

from .track_e import BASE, COM, digest, load_inputs
from .verify_boot_trace import BTL_HASH, COM_HASH

EVIDENCE = 'reference/track_f_evidence.json'
EVIDENCE_HASH = 'c4441770d040e98fa78565bb01ff2188308bf372acc58c9e0031481c6cae98b9'
BOOT_HASH = '47cb6e565120880775b896935b7209c1798f5780c7680258d777ce9fd39fdedc'
SCHEDULE = '0586cfd658e69afe2cdecaa8b8ee1a4f87b7fedc9c4966484fe618b08d29c9d8'
RAM = 0xff0000
RECORD = 0xffd080


def require(test, reason):
    if not test:
        raise ValueError('Track F: ' + reason)


def number(blob, offset, size=4):
    require(0 <= offset <= len(blob) - size, 'address outside image')
    return int.from_bytes(blob[offset:offset + size], 'big')


def script_target(com, btl, cursor, opcode, argument):
    pos = cursor - BASE
    require(pos >= 40 and not pos % 2 and 0 <= opcode < 118 and
            number(btl, pos, 2) == opcode and number(btl, pos + 2, 2) == argument,
            'unverified script fetch')
    return number(com, 0x15de + 4 * opcode)


def selector_target(com, btl, a2, selector, table):
    require(table == 0xffa4b0 and 0 <= selector < 6 and
            number(btl, a2 + 1 - BASE, 1) == selector, 'unverified selector')
    return number(com, table - RAM + selector * 4)


def check_record(events):
    """Require each yield and re-entry for the same slot, including restoration."""
    calls = [e for e in events if e['kind'] == 'scheduler' and e['record'] == RECORD
             and 129297 <= e['frame'] <= 130121]
    require(len(calls) == 2 * 825, 'incomplete scheduler history')
    for index, row in enumerate(calls):
        frame, returning = 129297 + index // 2, index % 2
        tick = frame + returning
        expected = (0xff927e if tick == 129297 or tick == 130122 else
                    0xff9338 if tick == 130121 else 0xff95c6)
        require(row['frame'] == frame and row['address'] == 0xff3bb6 + 2 * returning and
                row['main']['a'][0] == RECORD and row['continuation'] == expected and
                row['saved'] == (0 if tick == 129297 else 0xff9338) and
                row['state_7c'] == int(tick < 130122), 'record identity or continuation changed')
        if not returning:
            check_entry(events, row, row['main']['a'][1], expected)
    writes = [(e['main_exec_pc'], e['address'] - RECORD, e['width'], e['value'])
              for e in events[calls[0]['sequence']:calls[-2]['sequence']]
              if e['kind'] == 'record_write' and e['record'] == RECORD]
    require(writes == [(0xff95ba, 56, 4, 0xff9338), (0xff95be, 2, 4, 0xff95c6),
                       (0xff9806, 2, 4, 0xff9338)], 'unexpected record writes')
    return dict(record=RECORD, first=129297, restored=130120, resumed=130121,
                saved=0xff9338, waiting=0xff95c6, state=1, calls=len(calls) // 2)


def check_entry(events, row, target, expected):
    index = row['sequence'] + 1
    require(index < len(events) and events[index]['kind'] == 'handler_entry' and
            events[index]['address'] == target == expected, 'missing or incorrect handler')


def extract(root, run):
    """Reproduce the portable evidence from the pinned, local boot capture."""
    from .trace_subcpu_gx import verify_capture

    raw = (run / 'validated-boot-receipt.json').read_bytes()
    require(digest(raw) == BOOT_HASH, 'wrong boot receipt')
    receipt = json.loads(raw)
    verify_capture(run, receipt)
    events = json.loads((run / 'wordram-events.json').read_bytes())
    com, btl, _, _ = load_inputs(root)
    cursor, phase, scripts, selectors = None, 0, Counter(), []
    for index, row in enumerate(events):
        require(row['sequence'] == index, 'invalid sequence')
        kind, pc = row['kind'], row['address']
        if kind == 'cursor_write' and pc == 0xffc40c and row['frame'] >= 128594:
            require(row['width'] == 4 and row['cpu'] == 'main', 'partial cursor')
            if cursor is None:
                require(row['main_exec_pc'] == 0xff1592 and row['value'] == BASE + 40, 'bad seed')
            if phase:
                require(phase == 2 and row['main_exec_pc'] == 0xff15c6 and
                        row['value'] == cursor + 4, 'unexpected cursor store')
                phase = 3
            cursor = row['value']
        elif kind == 'script_pc':
            require(row['mode'] == '2M' and row['cursor'] == cursor and
                    pc == (0xff15bc, 0xff15c6, None, 0xff15cc, 0xff15d2)[phase],
                    'cursor or dispatch sequence mismatch')
            d0, d1 = (v & 65535 for v in row['main']['d'][:2])
            a0 = row['main']['a'][0]
            if phase == 1:
                fetch, opcode, arg = cursor, d1, d0
                target = script_target(com, btl, fetch, opcode, arg)
                require(a0 == fetch + 4, 'bad postincrement')
            if phase == 3:
                require((d1, d0, a0) == (opcode, arg, cursor), 'fetch changed')
            if phase == 4:
                require((d1, d0) == (opcode * 4, arg), 'bad index or argument')
                check_entry(events, row, a0, target)
                scripts[fetch, opcode, arg, target] += 1
            phase = (phase + 1) % 5
        elif kind == 'selector_call' and pc == 0xff8a78:
            a2, a3 = row['main']['a'][2:4]
            selector, table = row['selector'], row['table']
            require(row['mode'] == '2M' and row['main']['d'][1] & 65535 == selector * 4,
                    'wrong selector index')
            check_entry(events, row, a3, selector_target(com, btl, a2, selector, table))
            selectors.append([a2, selector, table, a3])
    require(phase == 0 and scripts and selectors, 'incomplete dispatch')
    # The first table handler registers +8AD2. Verify execution through
    # that same record, independently of the state-1 instance.
    callbacks = []
    for row in events:
        if (row['kind'] == 'scheduler' and row['address'] == 0xff3bb6 and
                row['continuation'] == 0xff8ad2):
            require(row['record'] == row['main']['a'][0] and row['record'] % 128 == 0,
                    'wrong callback slot')
            check_entry(events, row, row['main']['a'][1], 0xff8ad2)
            callbacks.append(row['record'])
    require(len(callbacks) == 1920, 'missing registered callbacks')
    return dict(boot=receipt, callback_slots=sorted(set(callbacks)), scripts=[[*key, count] for key, count in sorted(scripts.items())],
                selectors=selectors, scheduler=check_record(events))


def resolve(name, com, btl, evidence):
    receipt = evidence['boot']
    require(name == COM and digest(com) == receipt['com_sha256'] == COM_HASH and
            digest(btl) == receipt['btl_sha256'] == BTL_HASH and
            receipt['input_schedule_sha256'] == SCHEDULE and receipt['dropped_events'] == 0 and
            receipt['status'] == 'UNIFIED_COM_11_BTL_11_BOOT_VERIFIED', 'wrong boot context')
    edges = set()
    for cursor, opcode, argument, target, count in evidence['scripts']:
        require(count > 0 and script_target(com, btl, cursor, opcode, argument) == target,
                'wrong script target')
        edges.add((0x15d2, target - RAM, opcode))
    for a2, selector, table, target in evidence['selectors']:
        require(selector_target(com, btl, a2, selector, table) == target, 'wrong table target')
        edges.add((0x8a78, target - RAM, selector))
    require(evidence['scheduler'] == dict(record=RECORD, first=129297, restored=130120,
            resumed=130121, saved=0xff9338, waiting=0xff95c6, state=1, calls=825), 'bad yield')
    edges.update((0x3bb6, pc, 1) for pc in (0x927e, 0x95c6, 0x9338))
    require(number(com, 0x8a8e) == 0xff8ad2 and evidence['callback_slots'], 'bad registration')
    edges.add((0x3bb6, 0x8ad2, None))
    require(digest(encode(evidence)) == EVIDENCE_HASH, 'unrecognized capture')
    return [dict(site=site, target=target, selector=selector) for site, target, selector in sorted(edges)]


def encode(evidence):
    return (json.dumps(evidence, indent=2, sort_keys=True) + '\n').encode()


# These three observed setup functions return directly. The registered
# callback has a mapped tail exit. State dispatches only prove entry PCs.
BODIES = {0x8a8c: 0x8ace, 0xa4d2: 0xa502, 0xa5e8: 0xa608, 0x8ad2: 0x8b10}


def map_entries(root, blob, instructions, kinds, reasons, owners, add_entry, md):
    from .track_d import inspect_body
    from .code_map import strict_block

    evidence = json.loads((root / EVIDENCE).read_bytes())
    edges = resolve(COM, blob, load_inputs(root)[1], evidence)
    from . import combat_trace
    combat = combat_trace.resolve(COM, blob, load_inputs(root)[1],
                                  json.loads((root / combat_trace.PROOF).read_bytes()))
    from . import victory_trace
    victory = victory_trace.resolve(COM, blob, load_inputs(root)[1],
                                    json.loads((root / victory_trace.PROOF).read_bytes()))
    # The trace proves the two executed JMPs and their destination. Decode
    # only observed PCs. Do not extrapolate through the unobserved ranges.
    observed = {edge['target'] for edge in victory} | set(victory_trace.RETURNS)
    original = {edge['target'] for edge in edges}
    for target in sorted(original | observed | {edge['target'] for edge in combat}):
        # A scheduler resume inside existing code is a contextual edge.
        # It does not redefine the entries of a maintained disjoint unit.
        if target not in original and target in instructions:
            continue
        if target not in instructions or target in BODIES:
            first = next(md.disasm(blob[target:target + 22], RAM + target, count=1))
            end = BODIES.get(target, target + first.size)
            if target in BODIES:
                inspect_body(blob, [(target, end)], [target], RAM, set(instructions))
            for insn in strict_block(blob, target, end, RAM, md):
                pc = insn.address - RAM
                if pc in instructions:
                    require(bytes(instructions[pc].bytes) == bytes(insn.bytes), 'conflicting decode')
                    continue
                require(all(k == 'unknown' for k in kinds[pc:pc + insn.size]), 'typed overlap')
                instructions[pc] = insn
                owners[pc] = target
                for n in range(pc, pc + insn.size):
                    kinds[n], reasons[n] = 'code', 'COM_11 observed entry and strict decode'
        binding = BOOT_HASH if target in original else combat_trace.BOOT
        if target in victory_trace.RETURNS:
            continue
        if target in observed and target not in original:
            binding = victory_trace.BOOT
        add_entry(target, 'indirect_target', 'COM_11 contextual GX capture ' + binding)
    map_successors(blob, evidence, victory, instructions, kinds, reasons, owners, add_entry, md)


def build_map(root, image, catalog):
    com, btl, _, _ = load_inputs(root)
    evidence = json.loads((root / EVIDENCE).read_bytes())
    edges = resolve(image['file'], com, btl, evidence)
    starts = set(image['instruction_starts'])
    require(image['sha256'] == COM_HASH and catalog['input_sha256'] == COM_HASH and
            all(RAM + e['target'] in starts for e in edges), 'unmapped target')
    targets = sorted({e['target'] for e in edges})
    return dict(file=COM, receipt_sha256=BOOT_HASH, evidence_sha256=EVIDENCE_HASH,
                scope='Observed COM_11 boot only. Other invocations remain unresolved.',
                edges=edges, targets=targets,
                catalog_entry_bytes=sum(f['body_address_count'] for f in catalog['functions']
                                        if f['file_start'] in targets))


# File offsets in the hash-bound COM_11 image. These are static successors
# of contextual roots. A reachable branch does not imply observed execution.
SCENE_RANGES = ((0x83d6, 0x86d8), (0x87f6, 0x88cc), (0x8a1c, 0x8a4c))
STATE_RANGES = ((0x9214, 0x93d8), (0xa45c, 0xa466))
RESUME_RANGES = ((0xb620, 0xb68c),)
ACTION_TAIL = ((0x40e4, 0x411e),)


def contextual_roots(com, evidence, victory):
    """Use only after resolve() verifies both captures and their media."""
    require([0x210042, 0x38, 1, RAM + 0x1c06, 1] in evidence['scripts'],
            'missing scene command')
    # LSL.W #2,D0 followed by the indexed long load. D0 is replaced
    # only after the target has been latched in A2.
    require(com[0x1c06:0x1c22].hex() ==
            'e54843f900ffa46624710000207900ffc40c201823c800ffc40c4ed2'
            and number(com, 0xa466 + 4) == RAM + 0x8320
            and com[0x832a:0x8338].hex() == '217c00ff83d60002317cc0000000',
            'scene registration changed')
    observed = {(e['site'], e['target'], e['selector']) for e in victory}
    require({(0x417a, 0x40e4, 0), (0x3bb6, 0xb620, None),
             (0x3bb6, 0xb640, None)} <= observed, 'missing victory roots')
    require(evidence['scheduler']['saved'] == RAM + 0x9338 and
            com[0x3cfe:0x3d04].hex() == '215f00024e75', 'missing saved resume')
    return ((SCENE_RANGES, (0x83d6,)), (STATE_RANGES, (0x927e, 0x9338)),
            (RESUME_RANGES, (0xb620, 0xb640)), (ACTION_TAIL, (0x40e4,)))


def static_successors(com, ranges, roots, known, md):
    """Follow branches and possible resumes. Never infer an indirect exit."""
    from capstone.m68k import M68K_OP_BR_DISP
    from .track_d import _target

    pending = list(roots)
    decoded = {}
    remaining = {i for a, z in ranges for i in range(a, z)}
    calls = {}
    while pending:
        pc = pending.pop()
        if pc in decoded:
            continue
        require(pc in remaining and not pc % 2, 'unexpected control flow')
        insn = next(md.disasm(com[pc:pc + 22], RAM + pc, count=1), None)
        require(insn and insn.mnemonic != 'dc.w', 'bad battle instruction')
        end = pc + insn.size
        require(remaining.issuperset(range(pc, end)), 'overlapping battle decode')
        remaining.difference_update(range(pc, end))
        decoded[pc] = insn
        op = insn.mnemonic.split('.')[0]
        if op == 'rts':
            continue
        if op == 'jmp':
            # Preserve the dynamic exit as unresolved in the site inventory.
            require(pc == 0x93d6 and bytes(insn.bytes) == b'\x4e\xd2', 'unexpected jump')
            continue
        if op in ('bsr', 'jsr'):
            target = _target(insn, RAM)
            require(target in known, 'unmapped battle call')
            calls[pc] = target
        elif insn.operands and insn.operands[-1].type == M68K_OP_BR_DISP:
            target = _target(insn, RAM)
            if any(a <= target < z for a, z in ranges):
                pending.append(target)
            else:
                require(target in known, 'unmapped battle branch')
            if op == 'bra':
                continue
        pending.append(end)
    require(not remaining, 'unreachable battle bytes')
    return decoded, calls


def map_successors(com, evidence, victory, instructions, kinds, reasons, owners, add_entry, md):
    from . import victory_trace
    known = set(instructions)
    add_entry(0x8320, 'table_target', 'COM_11 command $38 argument 1 at $210042 ' + BOOT_HASH)
    for ranges, roots in contextual_roots(com, evidence, victory):
        decoded, calls = static_successors(com, ranges, roots, known, md)
        binding = victory_trace.BOOT if ranges in (RESUME_RANGES, ACTION_TAIL) else BOOT_HASH
        reason = f'COM_11 static successors of {roots[0]:#x} from {binding}'
        for pc, insn in decoded.items():
            if pc in instructions:
                require(bytes(instructions[pc].bytes) == bytes(insn.bytes), 'different mapped decode')
                continue
            span = range(pc, pc + insn.size)
            require(all(kinds[n] == 'unknown' for n in span), 'battle range conflict')
            instructions[pc], owners[pc] = insn, roots[0]
            for n in span:
                kinds[n], reasons[n] = 'code', reason
        for pc in roots:
            add_entry(pc, 'resume_point' if pc != 0x40e4 else 'indirect_target', reason)
        for pc, target in calls.items():
            add_entry(target, 'function', f'COM_11 decoded call at +0x{pc:X} from {binding}')
