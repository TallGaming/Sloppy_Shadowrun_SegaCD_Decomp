"""Read-only denominator audit; run on this snapshot's input revision.

--summary computes without writing; --check compares to the immutable audit.
No ownership class or new function is inferred automatically.
"""
from pathlib import Path
from collections import Counter, defaultdict
import argparse
import hashlib
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
from tools.function_census import _canonical_game_bytes, _read_ranges, _strict_decoder
from tools.build_function_queue import direct_target


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def coverage(blob, bodies):
    delta = [0] * (len(blob) + 1)
    mask = bytearray(len(blob))
    intervals = []
    for ranges in bodies.values():
        for start, end in ranges:
            delta[start] += 1
            delta[end] -= 1
            mask[start:end] = b'\1' * (end - start)
            intervals.append((start, end))
    levels, overlap_prefix, active = [], [0], 0
    for index in range(len(blob)):
        active += delta[index]
        levels.append(active)
        overlap_prefix.append(overlap_prefix[-1] + int(active > 1))
    merged = []
    for start, end in sorted(intervals):
        if not merged or start > merged[-1][1]:
            merged.append([start, end])
        else:
            merged[-1][1] = max(end, merged[-1][1])
    union_bytes = sum(end - start for start, end in merged)
    assert union_bytes == sum(mask) == sum(level > 0 for level in levels)
    assert sum(levels) == sum(end - start for ranges in bodies.values() for start, end in ranges)
    stats = dict(file_bytes=len(blob), exported_body_union_bytes=union_bytes,
        bytes_outside_exported_bodies=len(blob) - union_bytes,
        shared_body_union_bytes=overlap_prefix[-1],
        body_instances_intersecting_another=sum(
            any(overlap_prefix[end] > overlap_prefix[start] for start, end in ranges)
            for ranges in bodies.values()),
        entries_inside_another_body=sum(levels[entry] > 1 for entry in bodies))
    return merged, stats


def build():
    data, inventory, manifest = _canonical_game_bytes(ROOT)
    catalog_path = ROOT / 'reference/ghidra_function_discovery.json'
    catalog = json.loads(catalog_path.read_text(encoding='utf-8'))
    census = json.loads((ROOT / 'reference/function_census.json').read_text(encoding='utf-8'))
    assert census['inputs']['ghidra_catalog_sha256'] == sha(catalog_path)
    assert census['inputs']['manifest_sha256'] == sha(ROOT / 'reference/manifest.json')
    assert census['inputs']['inventory_sha256'] == sha(ROOT / 'reference/inventory.json')
    engine, groups, totals, roots = _strict_decoder(), defaultdict(list), Counter(), Counter()
    source_alignments, missing_call_roots, per_file = [], [], []
    for record in sorted(catalog['files'], key=lambda row: row['file']):
        name, functions = record['file'], record['functions']
        blob = data[name]
        assert record['input_sha256'] == hashlib.sha256(blob).hexdigest()
        base = 0x10000 if name == 'SRUN_S.PRG' else 0xff0000
        bodies = {f['file_start']: _read_ranges(f, name, f['file_start'], len(blob)) for f in functions}
        assert all(bodies.values())
        for entry, ranges in bodies.items():
            groups[tuple(blob[start:end] for start, end in ranges)].append((name, entry))
        merged, stats = coverage(blob, bodies)
        totals.update(stats)
        totals['catalog_entries'] += len(functions)
        totals['disjoint_body_instances'] += sum(len(ranges) > 1 for ranges in bodies.values())
        calls, computed_calls, computed_jumps, outside_calls = defaultdict(set), set(), set(), set()
        for start, end in merged:
            cursor = start
            while cursor < end:
                insn = next(engine.disasm(blob[cursor:end], cursor, count=1), None)
                assert insn and insn.address == cursor and cursor + insn.size <= end
                assert insn.mnemonic.lower() != 'dc.w'
                mnemonic = insn.mnemonic.lower().split('.')[0]
                if mnemonic in ('bsr', 'jsr'):
                    target = direct_target(insn, base)
                    if target is None:
                        computed_calls.add(cursor)
                    elif 0 <= target < len(blob) and target % 2 == 0:
                        calls[target].add(cursor)
                    else:
                        outside_calls.add(cursor)
                elif mnemonic == 'jmp' and direct_target(insn, base) is None:
                    computed_jumps.add(cursor)
                cursor += insn.size
        pointer_roots = set()
        for function in functions:
            entry = function['file_start']
            for evidence in function.get('switch_or_jump_table_evidence', []):
                if evidence.startswith('pointer_table_file_offset='):
                    offset = int(evidence.split('=', 1)[1], 0)
                    if (0 <= offset <= len(blob) - 4 and offset % 2 == 0
                            and int.from_bytes(blob[offset:offset + 4], 'big') == base + entry):
                        pointer_roots.add(entry)
        file_roots = Counter()
        for entry in bodies:
            call, pointer = entry in calls, entry in pointer_roots
            file_roots['both_call_and_literal_pointer' if call and pointer else
                       'decoded_call_only' if call else 'literal_pointer_only' if pointer else
                       'neither_decoded_call_nor_literal_pointer'] += 1
        roots.update(file_roots)
        for target in sorted(calls.keys() - bodies.keys()):
            enclosing = [u['id'] for u in manifest['assembly_units']
                         if u['file'] == name and u['start'] <= target < u['end_exclusive']]
            missing_call_roots.append(dict(file=name, offset=f'0x{target:X}',
                call_sites=[f'0x{site:X}' for site in sorted(calls[target])],
                maintained_units_containing_target=enclosing))
        for unit in manifest['assembly_units']:
            if unit['file'] != name:
                continue
            ranges = bodies.get(unit['start'])
            status = ('no_catalog_entry' if ranges is None else 'exact_catalog_body' if
                      ranges == [(unit['start'], unit['end_exclusive'])] else 'catalog_body_differs')
            source_alignments.append(dict(unit=unit['id'], file=name, start=f"0x{unit['start']:X}",
                status=status, catalog_body_ranges=[list(span) for span in ranges] if ranges else None))
        totals['computed_call_sites'] += len(computed_calls)
        totals['computed_jump_sites'] += len(computed_jumps)
        totals['outside_or_odd_direct_call_sites'] += len(outside_calls)
        per_file.append(dict(file=name, catalog_entries=len(functions), root_evidence=dict(file_roots),
            missing_direct_call_targets=len(calls.keys() - bodies.keys()), **stats))
    group_stats = dict(exact_body_groups=len(groups),
        single_instance_groups=sum(len(items) == 1 for items in groups.values()),
        recurrent_groups=sum(len(items) > 1 for items in groups.values()),
        cross_file_groups=sum(len({name for name, _ in items}) > 1 for items in groups.values()),
        repeated_within_one_file_groups=sum(len(items) > 1 and len({name for name, _ in items}) == 1
                                            for items in groups.values()))
    assert len(groups) == census['counts']['exact_unique_body_groups']
    assert group_stats['recurrent_groups'] == census['counts']['duplicate_exact_body_groups']
    assert totals['catalog_entries'] == census['counts']['ghidra_function_entries']
    assert sum(roots.values()) == totals['catalog_entries']
    return dict(schema_version=1, denominator_status='OPEN', exact_game_authored_function_total=None,
        inputs={p: sha(ROOT / p) for p in ('reference/manifest.json', 'reference/inventory.json',
            'reference/ghidra_function_discovery.json', 'reference/function_census.json',
            'tools/function_census.py', 'tools/build_function_queue.py',
            Path(__file__).relative_to(ROOT).as_posix())},
        counts=dict(totals), body_group_counts=group_stats, root_evidence=dict(roots),
        source_accounting=dict(post_pilot_units=len(manifest['assembly_units']),
            historical_pilot_counted_as_one_separate_unit=True,
            accepted_authored_units_including_pilot=len(manifest['assembly_units']) + int(bool(manifest.get('pilot'))),
            catalog_plus_maintained_entry_identities=totals['catalog_entries'] + sum(
                row['status'] == 'no_catalog_entry' for row in source_alignments),
            post_pilot_alignment_counts=dict(Counter(row['status'] for row in source_alignments))),
        missing_direct_call_targets=missing_call_roots,
        source_units_with_catalog_difference=[row for row in source_alignments
                                              if row['status'] != 'exact_catalog_body'],
        per_file=per_file,
        limits=['44 game-candidate files; two suspected vendor modules excluded and preserved',
            'decoded bodies and calls are static evidence, not runtime reachability or ownership proof',
            'literal pointer values do not establish a valid dispatch consumer by themselves',
            'neither-evidence entries may have unmodeled callers; no absence is inferred',
            'missing direct-call targets are review candidates, not automatically additional functions',
            'body sharing/repetition does not establish supplier or authorship',
            'outside-body bytes include data and unresolved regions, not just undiscovered code',
            'maintained units and Ghidra body definitions differ; the historical pilot is one legacy unit',
            'catalog/group counts are not established game-function upper bounds or an exact game-only denominator'])


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--summary', action='store_true')
    args = parser.parse_args()
    report = build()
    destination = Path(__file__).with_name('audit.json')
    if args.check:
        assert json.loads(destination.read_text(encoding='utf-8')) == report
    elif not args.summary:
        assert not destination.exists(), 'never overwrite an immutable audit'
        destination.write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    print(json.dumps({key: report[key] for key in ('counts', 'body_group_counts', 'root_evidence',
        'source_accounting')}, indent=2))
    print('MISSING DIRECT CALL TARGETS', len(report['missing_direct_call_targets']))
