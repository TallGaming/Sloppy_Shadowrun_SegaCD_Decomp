"""Evidence for the second Scenario 1 combat load only."""
import json

from . import track_d, track_e, track_f
from .track_e import BASE, digest
from .track_f import RAM, require, number
from .verify_boot_trace import COM10_HASH as COM_HASH, BTL10_HASH as BTL_HASH

COM = 'COM_10.P'
BTL = 'BTL_10.D'
MAP_KEY = 'scenario_one'
EVIDENCE = 'reference/scenario_one_evidence.json'
SCHEDULE = 'e781750783e88940fed722870fec168f78a864e246f0d2fbcd571c6ea7b1cee5'
EVIDENCE_HASH = '039f25f24b1350cc2caf293cb315c57bdcddf69e8a702ea80a74fa0a9742a4ed'
PROOF = 'eaf00e3d9abd1f47c93d2d3bf62fee20eda515e79267551079fbfbfd8b93013e'
BODIES = {0x8a8c: 0x8ace, 0x8ad2: 0x8b10, 0xb106: 0xb13e}
SCENE = ((0x83d6, 0x86d8), (0x87f6, 0x884e), (0x884e, 0x88cc), (0x8a1c, 0x8a4c))
STATE = ((0x9210, 0x93d8), (0xa45c, 0xa466))
RANGES = dict((*BODIES.items(), *SCENE, *STATE))


def resolve(name, com, btl, proof):
    boot = proof['boot']
    # The original Windows receipt uses CRLF. The portable proof uses LF.
    require(name == COM and digest(com) == boot['com_sha256'] == COM_HASH and
            digest(btl) == boot['btl_sha256'] == BTL_HASH and
            boot['status'] == 'UNIFIED_COM_10_BTL_10_BOOT_VERIFIED' and
            boot['dropped_events'] == 0 and boot['input_schedule_sha256'] == SCHEDULE and
            boot['ffcea2'] == 0x21074a and boot['ffc40c'] == BASE + 40 and
            boot['btl_word_writes'] == 21504 and
            digest(track_f.encode(boot).replace(b'\n', b'\r\n')) == EVIDENCE_HASH,
            'wrong second battle receipt')
    edges = set()
    for cursor, opcode, argument, target, count in proof['scripts']:
        require(count > 0 and track_f.script_target(com, btl, cursor, opcode, argument) == target,
                'invalid second battle command')
        edges.add((0x15d2, target - RAM, opcode))
    for a2, selector, table, target in proof['selectors']:
        require(track_f.selector_target(com, btl, a2, selector, table) == target, 'wrong setup')
        edges.add((0x8a78, target - RAM, selector))
    for record, target, count in proof['calls']:
        require(count > 0 and 0xffd000 <= record < 0xffe000 and record % 128 == 0 and
                RAM <= target < RAM + len(com) and target % 2 == 0, 'bad actor record')
        edges.add((0x3bb6, target - RAM, None))
    require(digest(track_f.encode(proof)) == PROOF, 'unrecognized second battle capture')
    return [dict(site=site, target=target, selector=selector) for site, target, selector in sorted(edges)]


def load_inputs(root):
    folder = root / 'extracted/full/files'
    com, btl, srun = ((folder / name).read_bytes() for name in (COM, BTL, 'SRUN_S.PRG'))
    proof = json.loads((root / EVIDENCE).read_bytes())
    resolve(COM, com, btl, proof)
    require(digest(srun) == track_e.SRUN_HASH and srun[0x24c8:0x24d0] == COM.encode()
            and srun[0x2398:0x23a0] == BTL.encode(), 'wrong filename records')
    return com, btl, srun, proof


def build_map(root, image, catalog, manifest):
    com, btl, srun, proof = load_inputs(root)
    edges = resolve(image['file'], com, btl, proof)
    starts = {pc - RAM for pc in image['instruction_starts']}
    require(all(e['target'] in starts and e['site'] in starts for e in edges), 'unmapped edge')
    table = number(btl, 0x20)
    require(table == proof['boot']['ffcea2'] and number(btl, 0) == BASE + 40, 'wrong header')
    slots = []
    for slot in range(0, 44, 4):
        target = number(btl, table - BASE + slot)
        require(target % 2 == 0 and 40 <= target - BASE < len(btl), 'invalid vector')
        slots.append(dict(slot=slot, target_pc=target, target_offset=target - BASE))
    binding = dict(com=COM, btl=BTL, com_sha256=COM_HASH, btl_sha256=BTL_HASH,
                   srun_sha256=digest(srun), receipt_sha256=EVIDENCE_HASH, input_schedule_sha256=SCHEDULE,
                   evidence_sha256=PROOF, table_pc=table, slots=slots, load_base=BASE,
                   script_pointer=BASE + 40, condition='BTL_10.D remains resident and unmodified')
    result = track_e.vector_map(com, btl, binding, image, catalog, manifest)
    result['observed_edges'] = edges
    observed = {e['target'] for e in edges if e['site'] == 0x3bb6}
    result['internal_resumes'] = [
        track_d.internal_resume(unit, com, pc, observed, starts)
        for unit in manifest['assembly_units'] if unit['file'] == COM and 'ranges' in unit
        for pc in sorted(observed - set(unit['entries']))
        if any(lo <= pc < hi for lo, hi in track_d.code_ranges(unit))]
    return result


def map_entries(root, blob, instructions, kinds, reasons, owners, add_entry, md):
    """Keep observed scheduler PCs contextual when already decoded."""
    from .code_map import strict_block

    _, btl, _, proof = load_inputs(root)
    edges = resolve(COM, blob, btl, proof)
    targets = {e['target'] for e in edges}
    require(targets.issuperset({*BODIES, 0x83d6, 0x9210, 0x927e, 0x9338}), 'missing actor roots')
    reason = 'COM_10 observed dispatch ' + EVIDENCE_HASH

    def merge(pc, insn, owner):
        if pc in instructions:
            require(bytes(instructions[pc].bytes) == bytes(insn.bytes), 'different COM_10 decode')
            return
        span = range(pc, pc + insn.size)
        require(all(kinds[n] == 'unknown' for n in span), 'COM_10 typed overlap')
        instructions[pc], owners[pc] = insn, owner
        for n in span:
            kinds[n], reasons[n] = 'code', 'COM_10 contextual decode ' + EVIDENCE_HASH

    for pc in sorted(targets):
        if pc in instructions and pc not in BODIES:
            continue
        if pc in BODIES:
            end = BODIES[pc]
            track_d.inspect_body(blob, [(pc, end)], [pc], RAM, set(instructions))
        else:
            first = next(md.disasm(blob[pc:pc + 22], RAM + pc, count=1), None)
            require(first and first.mnemonic != 'dc.w', 'invalid observed instruction')
            end = pc + first.size
        for insn in strict_block(blob, pc, end, RAM, md):
            merge(insn.address - RAM, insn, pc)
        add_entry(pc, 'indirect_target', reason)
    for ranges, roots in ((SCENE, (0x83d6,)), (STATE, (0x9210, 0x927e, 0x9338))):
        decoded, calls = track_f.static_successors(blob, ranges, roots, set(instructions), md)
        for pc, insn in decoded.items():
            merge(pc, insn, roots[0])
        for pc, target in calls.items():
            add_entry(target, 'function', f'COM_10 call at +0x{pc:X} from {EVIDENCE_HASH}')
    add_entry(0x884e, 'branch_target', 'COM_10 mode 2 branch at +0x840E')
