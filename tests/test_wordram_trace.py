import hashlib
import unittest

from tools.wordram_trace import UNKNOWN, decode_events, guest_main_ram, selected_file, selected_filename


def state(name='COM_10.P', mode=4):
    result = [0] * 45
    result[36] = mode
    result[37:39] = [mode & 1, (mode & 1) ^ 1] if mode & 4 else [UNKNOWN, UNKNOWN]
    result[39:43] = [UNKNOWN] * 4
    name = name.encode('ascii')
    result[43] = int.from_bytes(name[:4], 'big')
    result[44] = int.from_bytes(name[4:8], 'big')
    return result


def event(kind, sequence, snapshot, **changes):
    result = dict(kind=kind, sequence=sequence, frame=21, cpu=1, address=0x10158,
                  value=0, width=0, main_exec_pc=0xff1234, sub_exec_pc=0x10158,
                  state=snapshot)
    result.update(changes)
    return result


class WordRamTraceTests(unittest.TestCase):
    def setUp(self):
        self.guest = b'\x12\x34\x56\x78'
        self.raw = b'\x34\x12\x78\x56'
        self.inventory = [dict(filename='COM_10.P', length=4,
                               sha256=hashlib.sha256(self.guest).hexdigest())]

    def test_selected_request_and_event_time_header_are_hash_bound(self):
        rows = [event(1, 0, state()), event(5, 1, state(), cpu=0, address=0xff1592)]
        result = decode_events(rows, self.inventory, self.raw, 0)
        self.assertEqual(result['selected_file']['name'], 'COM_10.P')
        self.assertTrue(result['header']['selected_file_exact'])
        self.assertEqual(result['events'][0]['sub']['pc'], 0)
        self.assertTrue(result['complete_event_buffer'])

    def test_combat_pc_is_distinct_from_a_handler_entry(self):
        snapshot = state(mode=2)
        snapshot[2], snapshot[11] = 8, 0xffa010
        rows = [event(16, 0, snapshot, cpu=0, address=0xff9fc6),
                event(12, 1, snapshot, cpu=0, address=0xffa010)]
        jump, entry = decode_events(rows, [], b'', 0)['events']
        self.assertEqual((jump['kind'], jump['main']['d'][0]), ('combat_pc', 8))
        self.assertEqual(entry['kind'], 'handler_entry')
        self.assertEqual(entry['address'], jump['main']['a'][1])

    def test_dispatch_and_scheduler_snapshots(self):
        registers = state(mode=2)
        registers[10:14] = [0xffd080, 0, 0x210100, 0xffa500]
        registers[39:45] = [0x210028, 3, 0xff1234, 0xff5678, 0, 1]
        rows = [event(kind, i, registers, cpu=0, address=address, value=value, width=width)
                for i, (kind, address, value, width) in enumerate([
                    (10, 0xffc40c, 0x21002c, 4), (11, 0xff15cc, 0, 0),
                    (14, 0xff8a78, 0xffa4b0, 0), (12, 0xffa500, 0, 0),
                    (13, 0xff3bb8, 0xffd000, 0), (15, 0xffd07c, 1, 1)])]
        write, fetch, call, entry, resume, change = decode_events(rows, [], b'', 0)['events']
        self.assertEqual((write['mode'], write['width'], write['value']), ('2M', 4, 0x21002c))
        self.assertEqual(fetch['cursor'], 0x210028)
        self.assertEqual((call['selector'], call['table']), (3, 0xffa4b0))
        self.assertEqual(call['main']['a'][3], entry['address'])
        self.assertEqual(resume['record'], change['record'])
        self.assertEqual([resume[k] for k in ('continuation', 'saved', 'state_7a', 'state_7c')],
                         [0xff1234, 0xff5678, 0, 1])

    def test_capture_rejects_drops_and_changed_bindings(self):
        from tempfile import TemporaryDirectory
        from tools.trace_subcpu_gx import ROOT, digest, verify_capture
        from tools.verify_boot_trace import COM_HASH, BTL_HASH

        with TemporaryDirectory(dir=ROOT / 'build') as directory:
            run = ROOT / directory
            (run / 'source').mkdir()
            proof = dict(status='UNIFIED_COM_11_BTL_11_BOOT_VERIFIED', dropped_events=0,
                         com_sha256=COM_HASH, btl_sha256=BTL_HASH)
            for key, name in zip(('events', 'input_schedule', 'core', 'hook'),
                                 ('wordram-events.json', 'guided-inputs.json',
                                  'source/genesis_plus_gx_libretro.dll', 'hook.dll')):
                (run / name).write_bytes(name.encode())
                proof[key + '_sha256'] = digest(run / name)
            verify_capture(run, proof)
            for key in proof:
                with self.subTest(key=key), self.assertRaises(ValueError):
                    verify_capture(run, dict(proof, **{key: 1}))

    def test_header_hash_mismatch_is_not_an_identity(self):
        rows = [event(1, 0, state()), event(5, 1, state(), cpu=0, address=0xff1592)]
        result = decode_events(rows, self.inventory, b'\x00\x00\x00\x00', 0)
        self.assertFalse(result['header']['selected_file_exact'])
        self.assertTrue(result['header']['captured'])
        self.assertEqual(result['status'], 'COM_HEADER_IDENTITY_UNVERIFIED')

    def test_2m_long_write_can_span_both_physical_banks(self):
        snapshot = state(mode=0)
        snapshot[39:43] = [0, 6, 1, 6]
        row = event(4, 0, snapshot, cpu=0, address=0x20000c, width=4)
        result = decode_events([row], self.inventory, b'', 0)['events'][0]
        self.assertEqual(result['mode'], '2M')
        self.assertEqual(result['physical_words'], [{'bank': 0, 'offset': 6}, {'bank': 1, 'offset': 6}])
        self.assertEqual(result['observation'], 'cpu_write_before_memory_access')

    def test_callback_mapping_and_event_loss_remain_unresolved(self):
        row = event(4, 0, state(), address=0x80000, width=2)
        result = decode_events([row], self.inventory, b'', 7)
        self.assertFalse(result['complete_event_buffer'])
        self.assertEqual(result['events'][0]['mapping_status'], 'unresolved')
        self.assertEqual(result['events'][0]['physical_words'], [])

    def test_dma_records_completed_physical_write(self):
        snapshot = state(mode=5)
        snapshot[39:41] = [1, 0x234]
        row = event(4, 0, snapshot, cpu=3, address=0x234, width=2)
        item = decode_events([row], self.inventory, b'', 0)['events'][0]
        self.assertEqual(item['main_bank'], 1)
        self.assertEqual(item['sub_bank'], 0)
        self.assertEqual(item['physical_words'], [{'bank': 1, 'offset': 0x234}])
        self.assertEqual(item['observation'], 'completed_dma_write')

    def test_graphics_byte_and_linear_2m_offset(self):
        snapshot = state(mode=0)
        snapshot[39:41] = [0, 0x8000]
        row = event(4, 0, snapshot, cpu=5, address=0x10000, value=0x42, width=1)
        item = decode_events([row], self.inventory, b'', 0)['events'][0]
        self.assertEqual(item['physical_2m_offsets'], [0x10000])
        self.assertEqual(item['observation'], 'completed_graphics_write')
        row['width'] = 2
        with self.assertRaises(ValueError):
            decode_events([row], self.inventory, b'', 0)

    def test_bad_file_identity_and_duplicate_inventory_fail_closed(self):
        self.assertIsNone(selected_filename(state('NOTFILE!')))
        with self.assertRaises(ValueError):
            selected_file('COM_10.P', self.inventory * 2)
        with self.assertRaises(ValueError):
            selected_file('COM_11.P', self.inventory)

    def test_bad_event_order_and_physical_mapping_fail_closed(self):
        with self.assertRaises(ValueError):
            decode_events([event(2, 1, state())], self.inventory, b'', 0)
        snapshot = state()
        snapshot[39:41] = [3, 0]
        with self.assertRaises(ValueError):
            decode_events([event(4, 0, snapshot)], self.inventory, b'', 0)
        with self.assertRaises(ValueError):
            decode_events([event(5, 0, state())], self.inventory, self.raw, 0)
        with self.assertRaises(ValueError):
            decode_events([event(1, 0, state())], self.inventory, self.raw, 0)

    def test_ram_byte_order_and_odd_length(self):
        self.assertEqual(guest_main_ram(self.raw), self.guest)
        with self.assertRaises(ValueError):
            guest_main_ram(b'\x00')


if __name__ == '__main__':
    unittest.main()
