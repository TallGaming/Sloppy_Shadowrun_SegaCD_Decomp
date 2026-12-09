"""Fail-closed record callback mapping on small, synthetic images."""
import copy
import json
from pathlib import Path
import unittest
from unittest import mock

from tools import build_function_queue, code_map as cm, function_census


class RecordCallbackTests(unittest.TestCase):
    def fixture(self, layout, *, name='SRUN_A.P', damage_secondary=False):
        base, pool_site = 0xff0000, 0x100
        blob = bytearray(0x500)
        primary = pool_site + layout['primary_offset']
        secondary = pool_site + layout['secondary_offset']
        blob[pool_site:pool_site + len(layout['scheduler'])] = layout['scheduler']
        blob[primary:primary + len(layout['primary'])] = layout['primary']
        blob[secondary:secondary + len(layout['secondary'])] = layout['secondary']
        if damage_secondary:
            blob[secondary + 3] ^= 1
        for source, target, helper in ((0x20, 0x400, primary), (0x30, 0x410, secondary)):
            call = source + 6
            blob[source:source + 6] = bytes.fromhex('43f9') + (base + target).to_bytes(4, 'big')
            blob[call:call + 4] = bytes.fromhex('6100') + (helper - call - 2).to_bytes(2, 'big', signed=True)
            blob[target:target + 4] = bytes.fromhex('70004e75')
        md = cm._strict_decoder()
        instructions, owners, kinds, reasons, entries = {}, {}, ['unknown'] * len(blob), ['open'] * len(blob), {}
        for start, end in ((0x20, 0x2a), (0x30, 0x3a),
                           (pool_site, pool_site + len(layout['scheduler'])),
                           (primary, primary + len(layout['primary'])),
                           (secondary, secondary + len(layout['secondary']))):
            for insn in cm.strict_block(bytes(blob), start, end, base, md):
                offset = insn.address - base
                instructions[offset] = insn
                owners[offset] = start
                for n in range(offset, offset + insn.size):
                    kinds[n], reasons[n] = 'code', 'fixture'
        site = {'file_offset': pool_site + layout['call_offset'], 'status': 'UNRESOLVED'}

        def add_entry(offset, kind, evidence):
            if offset not in instructions:
                return False
            entries.setdefault(offset, {'kinds': [], 'evidence': []})
            entries[offset]['kinds'].append(kind)
            entries[offset]['evidence'].append(evidence)
            return True

        return dict(name=name, blob=blob, base=base, instructions=instructions, owners=owners,
                    kinds=kinds, reasons=reasons, entries=entries, indirect=[site], md=md,
                    add_entry=add_entry)

    def resolve(self, fixture, expected_hash=None):
        f = fixture
        return cm.resolve_record_callbacks(f['name'], bytes(f['blob']), expected_hash or cm.sha(f['blob']),
            f['base'], f['instructions'], f['owners'], f['kinds'], f['reasons'], f['entries'],
            f['indirect'], f['md'], f['add_entry'])

    def test_both_pools_and_registration_paths_promote_proven_targets(self):
        for layout in cm.RECORD_CALLBACK_LAYOUTS:
            with self.subTest(pool=layout['pool']):
                f = self.fixture(layout)
                result = self.resolve(f)
                self.assertEqual(result['bindings'][0]['pool_address'], layout['pool'])
                self.assertEqual(result['bindings'][0]['status'], 'REGISTRATION_PATHS_VERIFIED')
                self.assertEqual({edge['target_file_offset'] for edge in result['possible_edges']}, {0x400, 0x410})
                self.assertEqual({edge['helper_file_offset'] for edge in result['possible_edges']},
                                 {0x100 + layout['primary_offset'], 0x100 + layout['secondary_offset']})
                self.assertEqual(set(f['entries']), {0x400, 0x410})
                self.assertEqual(f['indirect'][0]['status'], 'UNRESOLVED')
                self.assertEqual(len(f['indirect'][0]['possible_record_callback_edges']), 2)
                for entry in f['entries'].values():
                    self.assertTrue(entry['record_callback_edge_ids'])

    def test_incomplete_writer_paths_do_not_promote(self):
        f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0], damage_secondary=True)
        result = self.resolve(f)
        self.assertEqual(result['bindings'][0]['status'], 'INCOMPLETE_REGISTRATION_PATHS')
        self.assertEqual(result['possible_edges'][0]['status'], 'UNPROMOTED')
        self.assertEqual(f['entries'], {})
        self.assertEqual(f['kinds'][0x400], 'unknown')
        self.assertEqual(f['indirect'][0]['status'], 'UNRESOLVED')

    def test_image_hash_and_mapped_instruction_mismatch_fail_closed(self):
        f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0])
        with self.assertRaisesRegex(ValueError, 'image hash mismatch'):
            self.resolve(f, '0' * 64)
        self.assertEqual(f['entries'], {})
        # A mapped LEA with different instruction bytes cannot bind the producer.
        f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0])
        f['instructions'][0x20] = next(f['md'].disasm(bytes.fromhex('43f900ff0410'), f['base'] + 0x20))
        result = self.resolve(f)
        self.assertEqual({e['producer_file_offset'] for e in result['possible_edges']}, {0x30})
        self.assertNotIn(0x400, f['entries'])
        # An instruction mismatch in the scheduler invalidates the binding.
        f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0])
        f['instructions'][0x100] = next(f['md'].disasm(bytes.fromhex('4e71'), f['base'] + 0x100))
        result = self.resolve(f)
        self.assertFalse(result['bindings'])
        self.assertFalse(f['entries'])

    def test_producer_requires_adjacency_and_direct_call(self):
        f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0])
        # The first call is replaced by a NOP and an indirect JSR.
        f['blob'][0x26:0x2a] = bytes.fromhex('4e714e91')
        del f['instructions'][0x26]
        for insn in f['md'].disasm(bytes(f['blob'][0x26:0x2a]), f['base'] + 0x26):
            f['instructions'][insn.address - f['base']] = insn
        result = self.resolve(f)
        self.assertEqual({e['producer_file_offset'] for e in result['possible_edges']}, {0x30})
        self.assertNotIn(0x400, f['entries'])

    def test_protected_vendor_names_never_enter_cfg(self):
        for name in ('MSCDM.BIN', r'dir\mscds.bin'):
            with self.subTest(name=name):
                f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0], name=name)
                with mock.patch.object(cm, 'callback_cfg', side_effect=AssertionError('vendor CFG')):
                    result = self.resolve(f)
                self.assertFalse(result['possible_edges'])
                self.assertFalse(f['entries'])

    def test_downstream_provenance_lookup_rejects_inconsistent_links(self):
        f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0])
        resolution = self.resolve(f)
        image = {'file': f['name'], 'sha256': cm.sha(f['blob']),
                 'entries': [dict(entry, file_offset=offset) for offset, entry in f['entries'].items()],
                 'record_callback_resolution': resolution}
        report = {'images': [image]}
        rows = build_function_queue.callback_provenance(report, f['name'], 0x400)
        self.assertEqual(rows[0]['edge']['producer_file_offset'], 0x20)
        self.assertEqual(rows[0]['edge']['helper_file_offset'], 0x162)
        self.assertEqual(rows[0]['binding']['scheduler_call_file_offset'], 0x130)
        corrupt = copy.deepcopy(report)
        corrupt['images'][0]['record_callback_resolution']['bindings'][0]['image_sha256'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'inconsistent'):
            function_census.callback_provenance(corrupt, f['name'], 0x400)

    def test_data_invalid_and_incomplete_cfg_targets_are_rejected(self):
        for case in ('data', 'invalid', 'indirect', 'interior'):
            with self.subTest(case=case):
                f = self.fixture(cm.RECORD_CALLBACK_LAYOUTS[0])
                if case == 'data':
                    f['kinds'][0x400] = 'data'
                elif case == 'invalid':
                    f['blob'][0x400:0x402] = bytes.fromhex('ffff')
                elif case == 'indirect':
                    f['blob'][0x400:0x402] = bytes.fromhex('4ed0')
                else:
                    # A two-byte entry inside an already mapped long LEA.
                    f['blob'][0x20:0x26] = bytes.fromhex('43f900ff0022')
                    f['instructions'][0x20] = next(f['md'].disasm(bytes(f['blob'][0x20:0x26]), f['base'] + 0x20))
                result = self.resolve(f)
                self.assertEqual(len(result['rejected']), 1)
                self.assertNotIn(0x22 if case == 'interior' else 0x400, f['entries'])
                self.assertIn(0x410, f['entries'])


class CanonicalCallbackEvidence(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.root = Path(__file__).resolve().parents[1]
        cls.report = json.loads((cls.root / 'reference/code_map.json').read_text(encoding='utf-8'))
        cls.blobs, _, _ = cm._canonical_game_bytes(cls.root)
        cls.md = cm._strict_decoder()

    def test_every_proven_edge_is_bound_to_mapped_canonical_instructions(self):
        bindings_seen = 0
        for image in self.report['images']:
            name = image['file']
            if name in cm.CALLBACK_VENDOR_FILES:
                self.assertNotIn('record_callback_resolution', image)
                continue
            evidence = image['record_callback_resolution']
            blob, base = self.blobs[name], image['load_base']
            self.assertEqual(cm.sha(blob), image['sha256'])
            starts = {pc - base for pc in image['instruction_starts']}
            entries = {entry['file_offset']: entry for entry in image['entries']}
            kinds = bytearray(len(blob))
            for region in image['regions']:
                if region['kind'] == 'code':
                    kinds[region['start']:region['end']] = b'\1' * (region['end'] - region['start'])
            binding_by_id = {binding['id']: binding for binding in evidence['bindings']}
            bindings_seen += len(binding_by_id)
            for binding in binding_by_id.values():
                self.assertEqual(binding['image_sha256'], image['sha256'])
                self.assertEqual(binding['status'], 'REGISTRATION_PATHS_VERIFIED')
                for prefix, offset in (('scheduler', binding['scheduler_pool_file_offset']),
                                       ('primary', binding['primary_helper_file_offset']),
                                       ('secondary', binding['secondary_helper_file_offset'])):
                    expected = bytes.fromhex(binding[prefix + '_instruction_bytes'])
                    self.assertEqual(blob[offset:offset + len(expected)], expected)
                site = next(site for site in image['indirect_sites']
                            if site['file_offset'] == binding['scheduler_call_file_offset'])
                self.assertEqual(site['status'], 'UNRESOLVED')
                self.assertEqual(blob[site['file_offset'] - 4:site['file_offset'] + 2],
                                 bytes.fromhex('226800024e91'))
            for edge in evidence['possible_edges']:
                binding = binding_by_id[edge['binding_id']]
                self.assertEqual(edge['image_sha256'], image['sha256'])
                producer, call, target = (edge['producer_file_offset'], edge['call_file_offset'],
                                          edge['target_file_offset'])
                self.assertIn(producer, starts)
                self.assertIn(call, starts)
                self.assertIn(target, starts)
                self.assertEqual(call, producer + 6)
                self.assertEqual(blob[producer:call].hex(), edge['producer_instruction_bytes'])
                call_bytes = bytes.fromhex(edge['call_instruction_bytes'])
                self.assertEqual(blob[call:call + len(call_bytes)], call_bytes)
                lea = next(self.md.disasm(blob[producer:call], base + producer))
                instruction = next(self.md.disasm(call_bytes, base + call))
                self.assertEqual(lea.mnemonic, 'lea.l')
                self.assertEqual(lea.op_str.split(',')[-1].strip(), 'a1')
                self.assertEqual(lea.operands[0].imm, base + target)
                self.assertEqual(cm.file_target(instruction, base), edge['helper_file_offset'])
                self.assertIn(edge['helper_file_offset'], (binding['primary_helper_file_offset'],
                                                          binding['secondary_helper_file_offset']))
                self.assertEqual(edge['scheduler_call_file_offset'], binding['scheduler_call_file_offset'])
                self.assertIn(edge['id'], entries[target]['record_callback_edge_ids'])
                self.assertTrue(edge['cfg_ranges'])
                for lo, hi in edge['cfg_ranges']:
                    self.assertTrue(all(kinds[lo:hi]))
            for target in {edge['target_file_offset'] for edge in evidence['possible_edges']}:
                rows = function_census.callback_provenance(self.report, name, target)
                self.assertTrue(rows)
                self.assertTrue(all(row['edge']['target_file_offset'] == target for row in rows))
        self.assertEqual(bindings_seen, 43)
        self.assertIs(build_function_queue.callback_provenance, function_census.callback_provenance)
        self.assertEqual(function_census.callback_provenance(self.report, 'MSCDM.BIN', 0), [])


if __name__ == '__main__':
    unittest.main()
