"""Check that the unified receipt rejects missing or conflicting evidence."""
import copy
import hashlib
import unittest

from tools.verify_boot_trace import verify_boot
from tools.wordram_trace import guest_main_ram


def ram(guest):
    return guest_main_ram(bytes(guest))


class UnifiedBootTraceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.com = bytes(range(256)) * 189
        cls.btl = bytearray(0x800)
        cls.btl[:40] = bytes.fromhex('002100280021156800213c120021518000214ad60021534000215026000000000021079a002101b2')
        cls.btl = bytes(cls.btl)
        cls.com_hash = hashlib.sha256(cls.com).hexdigest()
        cls.btl_hash = hashlib.sha256(cls.btl).hexdigest()
        req = bytearray(65536)
        req[:len(cls.com)] = cls.com
        cls.request_ram = ram(req)
        cls.header_ram = ram(cls.com)
        after = bytearray(65536)
        after[0xce82:0xceaa] = cls.btl[:40]
        after[0xc40c:0xc410] = bytes.fromhex('00210028')
        cls.after_ram = ram(after)
        common = dict(mode='2M', memory_mode_register=2, pending_dmna=1, frame=1)
        sub = lambda a1: {'a': [0, a1] + [0] * 6}
        rows = [dict(common, kind='com_request', address=0x6072, sub=sub(0x84400),
                     selected_file={'name': 'COM_11.P', 'length': len(cls.com), 'sha256': cls.com_hash}),
                dict(common, kind='watched_pc', address=0x102a8),
                dict(common, kind='btl_request', address=0x1030a, sub=sub(0x90000),
                     selected_file={'name': 'BTL_11.D', 'length': len(cls.btl), 'sha256': cls.btl_hash})]
        for offset in range(0, len(cls.btl), 2):
            rows.append(dict(common, kind='word_ram_write', cpu='sub', address=0x90000 + offset,
                             width=2, value=int.from_bytes(cls.btl[offset:offset+2], 'big'),
                             mapping_status='direct', physical_2m_offsets=[0x10000 + offset]))
        main_loop = {'a': [0, 0x210000, 0xffce82], 'd': [9]}
        main_end = {'a': [0, 0x210028, 0xffceaa], 'd': [0xffff]}
        main_mode = dict(mode='2M', memory_mode_register=1, pending_dmna=0, frame=2)
        rows.extend([dict(main_mode, kind='watched_pc', address=0xff158c, main=main_loop),
                     dict(main_mode, kind='header_copy', address=0xff1592, main=main_end),
                     dict(main_mode, kind='header_store_complete', address=0xff159c, main=main_end)])
        cls.rows = rows

    def setUp(self):
        self.events = copy.deepcopy(self.rows)

    def verify(self, dropped=0, **changes):
        for i, row in enumerate(self.events):
            row['sequence'] = i
        args = dict(com=self.com, btl=self.btl, request_ram=self.request_ram,
                    header_ram=self.header_ram, after_ram=self.after_ram,
                    com_hash=self.com_hash, btl_hash=self.btl_hash, btl_length=len(self.btl))
        args.update(changes)
        return verify_boot(self.events, dropped, **args)

    def test_complete_receipt(self):
        result = self.verify()
        self.assertEqual(result['btl_word_writes'], len(self.btl) // 2)
        self.assertEqual(result['wordram_2m_offset'], 0x10000)
        self.assertEqual(sum(result['intervening_region_writes'].values()), 0)

    def test_event_loss_and_missing_com_interval_fail(self):
        with self.assertRaises(ValueError):
            self.verify(dropped=1)
        self.events.pop(1)
        with self.assertRaises(ValueError):
            self.verify()

    def test_graphics_cdc_and_z80_overlap_fail(self):
        for cpu in ('cd_graphics', 'cdc_2m', 'z80'):
            with self.subTest(cpu=cpu):
                conflict = dict(self.events[3], cpu=cpu, width=1 if cpu != 'cdc_2m' else 2)
                self.events.insert(-3, conflict)
                with self.assertRaises(ValueError):
                    self.verify()
                self.events.pop(-4)

    def test_wrong_bank_mode_and_mapping_fail(self):
        self.events[3]['physical_2m_offsets'] = [0x10002]
        with self.assertRaises(ValueError):
            self.verify()
        self.events[3]['physical_2m_offsets'] = [0x10000]
        self.events[3]['mode'] = '1M'
        with self.assertRaises(ValueError):
            self.verify()
        self.events[3]['mapping_status'] = 'unresolved'
        with self.assertRaises(ValueError):
            self.verify()

    def test_bad_hash_or_header_fails(self):
        with self.assertRaises(ValueError):
            self.verify(com_hash='0' * 64)
        with self.assertRaises(ValueError):
            self.verify(after_ram=bytes(65536))


if __name__ == '__main__':
    unittest.main()
