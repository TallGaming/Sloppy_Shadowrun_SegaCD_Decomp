import unittest
import tempfile
from pathlib import Path
from unittest import mock

from tools import queue_discovery


class AbsolutePointerTableTests(unittest.TestCase):
    def _table_fixture(self, file_name, base):
        data = bytearray(0x90)
        targets = (0x20, 0x26, 0x2C, 0x32)
        for slot, target in enumerate(targets):
            start = slot * 4
            data[start:start + 4] = (base + target).to_bytes(4, "big")
            data[target:target + 6] = bytes.fromhex("4e714e714e75")
        return bytes(data)

    def test_subcpu_pointer_table_uses_the_010000_load_base(self):
        data = self._table_fixture("SRUN_S.PRG", 0x010000)
        runs = queue_discovery.scan_absolute_pointer_tables("SRUN_S.PRG", data)
        self.assertEqual(1, len(runs))
        self.assertEqual((0, 16), (runs[0]["start"], runs[0]["end"]))
        self.assertEqual([0x20, 0x26, 0x2C, 0x32], runs[0]["targets"])

    def test_main_overlay_pointer_table_requires_the_copy_header(self):
        data = bytearray(0x100)
        data[4:14] = bytes.fromhex("41fafffa43f900ff0000")
        targets = (0x60, 0x66, 0x6C, 0x72)
        for slot, target in enumerate(targets):
            start = 0x20 + slot * 4
            data[start:start + 4] = (0xFF0000 + target).to_bytes(4, "big")
            data[target:target + 6] = bytes.fromhex("4e714e714e75")
        runs = queue_discovery.scan_absolute_pointer_tables("GAME.P", bytes(data))
        self.assertEqual(1, len(runs))
        self.assertEqual(list(targets), runs[0]["targets"])

    def test_main_overlay_without_relocation_evidence_is_not_scanned(self):
        data = self._table_fixture("GAME.P", 0xFF0000)
        self.assertEqual([], queue_discovery.scan_absolute_pointer_tables("GAME.P", data))

    def test_pointer_values_outside_the_loaded_image_are_rejected(self):
        data = bytearray(self._table_fixture("SRUN_S.PRG", 0x010000))
        data[0:4] = (0x014000).to_bytes(4, "big")
        runs = queue_discovery.scan_absolute_pointer_tables("SRUN_S.PRG", bytes(data))
        self.assertEqual([], runs)

    def test_augmentation_is_idempotent_for_an_already_enriched_queue(self):
        data = bytearray(64)
        data[4:14] = bytes.fromhex("41fafffa43f900ff0000")
        queue_data = {"accepted_coverage": [], "queue": []}
        corpus = {"SRUN_A.P": bytes(data)}
        with tempfile.TemporaryDirectory() as temporary_root:
            root = Path(temporary_root)
            with mock.patch.object(queue_discovery.queue_priority, "screened_spans", return_value=[]):
                first = queue_discovery.augment(root, queue_data, corpus)
                second = queue_discovery.augment(root, first, corpus)
        self.assertEqual(first, second)

    def test_data_targets_and_enrolled_interiors_are_not_promoted(self):
        data = bytearray(self._table_fixture("SRUN_S.PRG", 0x010000))
        # A run of plausible addresses pointing at undecodable words is data.
        for target in (0x20, 0x26, 0x2C, 0x32):
            data[target:target + 6] = bytes.fromhex("ffffffffffff")
        runs = queue_discovery.scan_absolute_pointer_tables("SRUN_S.PRG", bytes(data))
        self.assertEqual([], queue_discovery._validated_pointer_tables(
            "SRUN_S.PRG", bytes(data), runs, set()))
        data = self._table_fixture("SRUN_S.PRG", 0x010000)
        queue_data = {"queue": [], "accepted_coverage": [{
            "file": "SRUN_S.PRG", "start": "0x20", "end_exclusive": "0x2C",
            "status": "enrolled_exclude_from_assignment",
        }]}
        with tempfile.TemporaryDirectory() as temporary_root:
            with mock.patch.object(queue_discovery.queue_priority, "screened_spans", return_value=[]):
                result = queue_discovery.augment(Path(temporary_root), queue_data, {"SRUN_S.PRG": data})
        self.assertFalse(any(0x20 <= int(item['offset'], 16) < 0x2C for item in result['queue']))


class IndexedDispatchTests(unittest.TestCase):
    def fixture(self, opcode="4efb", masked=True):
        data = bytearray(b'\xff' * 96)
        data[:10] = bytes.fromhex(("02400003" if masked else "4e714e71") + "e548" + opcode + "0002")
        for slot, target in zip(range(10, 26, 4), (40, 46, 52, 58)):
            data[slot:slot + 4] = bytes.fromhex("6000") + (target - slot - 2).to_bytes(2, 'big', signed=True)
            data[target:target + 6] = bytes.fromhex("4e714e714e75")
        return bytes(data)

    def sites(self, data, roots=(0,)):
        return queue_discovery._indexed_dispatch_sites(
            {"SRUN_S.PRG": data}, {"queue": [
                {"file": "SRUN_S.PRG", "offset": hex(root)} for root in roots]})

    def test_masked_scaled_pc_indexed_jmp_recovers_branch_slot_targets(self):
        site, = self.sites(self.fixture())
        self.assertEqual("resolved_bounded_instruction_slots", site['status'])
        self.assertEqual(["0x28", "0x2E", "0x34", "0x3A"], site['targets'])
        with tempfile.TemporaryDirectory() as temporary_root:
            with mock.patch.object(queue_discovery.queue_priority, "screened_spans", return_value=[]):
                result = queue_discovery.augment(Path(temporary_root), {"queue": [], "accepted_coverage": []},
                                                 {"SRUN_S.PRG": self.fixture()})
        indexed = {int(item['offset'], 16) for item in result['queue']
                   if item['kind'] == 'indexed_dispatch_target'}
        self.assertEqual({40, 46, 52, 58}, indexed)

    def test_indexed_jsr_is_also_resolved(self):
        site, = self.sites(self.fixture("4ebb"))
        self.assertEqual("resolved_bounded_instruction_slots", site['status'])

    def test_missing_bound_or_interior_entry_leaves_targets_unresolved(self):
        for data, roots in ((self.fixture(masked=False), (0,)), (self.fixture(), (0, 6))):
            site, = self.sites(data, roots)
            self.assertEqual("unresolved_index_or_bound", site['status'])
            self.assertNotIn('targets', site)

    def test_invalid_branch_slot_leaves_targets_unresolved(self):
        data = bytearray(self.fixture())
        data[14:18] = bytes.fromhex('4e714e71')
        site, = self.sites(bytes(data))
        self.assertEqual("unresolved_index_or_bound", site['status'])


class CodeGapTests(unittest.TestCase):
    def test_gap_scan_respects_known_coverage_and_pointer_table_data(self):
        body = bytes.fromhex('41f9000101002039000101044a80670652804e714e714e75')
        data = b'\xff' * 16 + body + b'\xff' * 16
        gaps = queue_discovery._uncovered_intervals(len(data), [(0, 16), (16 + len(body), len(data))])
        found, _ = queue_discovery._gap_candidates(
            'SRUN_S.PRG', data, gaps, set(), [], supported_entries={16})
        self.assertEqual([(16, 16 + len(body))], [(item['start'], item['end']) for item in found])
        excluded, _ = queue_discovery._gap_candidates(
            'SRUN_S.PRG', data, gaps, set(), [(16, 16 + len(body))], supported_entries={16})
        self.assertEqual([], excluded)

    def test_gap_scan_ignores_internal_blocks_in_ghidra_function(self):
        body = bytes.fromhex('41f9000101002039000101044a80670652804e714e714e75')
        data = b'\xff' * 16 + body + b'\xff' * 16
        gaps = [(16, 16 + len(body))]
        internal, _ = queue_discovery._gap_candidates(
            'SRUN_S.PRG', data, gaps, set(), [], [(0, 16 + len(body))])
        self.assertEqual([], internal)

        body_start, _ = queue_discovery._gap_candidates(
            'SRUN_S.PRG', data, gaps, set(), [], [(16, 16 + len(body))], supported_entries={16})
        self.assertEqual([], body_start)

        explicit_entry, _ = queue_discovery._gap_candidates(
            'SRUN_S.PRG', data, gaps, {16}, [], [(16, 16 + len(body))], supported_entries={16})
        self.assertEqual([], explicit_entry)

        non_overlapping, _ = queue_discovery._gap_candidates(
            'SRUN_S.PRG', data, gaps, {16}, [], [(0, 16)], supported_entries={16})
        self.assertEqual([(16, 16 + len(body))],
                         [(item['start'], item['end']) for item in non_overlapping])

    def test_gap_scan_requires_explicit_incoming_xref_or_table_root(self):
        body = bytes.fromhex('41f9000101002039000101044a80670652804e714e714e75')
        data = b'\xff' * 16 + body + b'\xff' * 16
        gaps = [(16, 16 + len(body))]
        unrooted, _ = queue_discovery._gap_candidates('SRUN_S.PRG', data, gaps, set(), [])
        self.assertEqual([], unrooted)

    def test_linear_gap_terminal_requires_three_instructions_and_exit(self):
        self.assertEqual(3, queue_discovery._linear_terminal_instruction_count(
            bytes.fromhex('4e714e714e75'), 0, 6))
        self.assertEqual(3, queue_discovery._linear_terminal_instruction_count(
            bytes.fromhex('4e714e714ef900010000'), 0, 10))
        self.assertIsNone(queue_discovery._linear_terminal_instruction_count(
            bytes.fromhex('4e714e75'), 0, 4))
        self.assertIsNone(queue_discovery._linear_terminal_instruction_count(
            bytes.fromhex('4e714e714e71'), 0, 6))


if __name__ == "__main__":
    unittest.main()
