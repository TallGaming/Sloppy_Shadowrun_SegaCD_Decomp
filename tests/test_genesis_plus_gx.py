from __future__ import annotations

import json
from pathlib import Path
import tempfile
import unittest
from unittest import mock

from tools import baseline, bootstrap_genesis_plus_gx as bootstrap_gx, qualify_genesis_plus_gx as gx


class RuntimeCaptureTests(unittest.TestCase):
    def setUp(self):
        self.overlay = bytearray(48384)
        self.overlay[0x2a:0x2e] = b'\x42\x39\x61\x00'
        self.pilot = bytes(self.overlay[0x2a:0x308])
        self.raw = bytearray(65536)
        self.raw[:48384:2] = self.overlay[1::2]
        self.raw[1:48384:2] = self.overlay[::2]
        observed = [[f, b] for start, b in ((300, 3), (500, 8), (17700, 3), (18600, 1)) for f in range(start, start + 6)]
        self.trace = {'first_frame': 18797, 'last_frame': 18917, 'observed_inputs': observed,
                      'trace': [[0xff002a, 0x4239], [0xff002c, 0x6100]]}

    def check(self):
        gx.verify_capture(bytes(self.raw), self.trace, bytes(self.overlay), self.pilot)

    def test_valid_capture(self):
        self.check()

    def test_missing_or_truncated_ram_fails(self):
        self.raw = self.raw[:-1]
        with self.assertRaisesRegex(ValueError, 'truncated runtime RAM'):
            self.check()

    def test_altered_overlay_fails_even_outside_pilot(self):
        self.raw[0x400] ^= 1
        with self.assertRaisesRegex(ValueError, 'loaded overlay differs'):
            self.check()

    def test_tampered_opcode_fails(self):
        self.trace['trace'][1][1] ^= 1
        with self.assertRaisesRegex(ValueError, 'opcode mismatch'):
            self.check()

    def test_missing_input_fails(self):
        self.trace['observed_inputs'].pop()
        with self.assertRaisesRegex(ValueError, 'inputs were not delivered'):
            self.check()

    def test_stale_frame_window_fails(self):
        self.trace['last_frame'] += 1
        with self.assertRaisesRegex(ValueError, 'frame budget invalid'):
            self.check()

    def test_missing_entry_or_trace_fails(self):
        self.trace['trace'] = []
        with self.assertRaisesRegex(ValueError, 'entry execution missing'):
            self.check()

    def test_missing_or_changed_current_bios_fails_before_execution(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            lock = root / 'lock.json'
            manifest = root / 'manifest.json'
            local = root / 'local.json'
            bios = root / 'bios.bin'
            lock.write_text(json.dumps({'bios_sha256': '0' * 64}))
            manifest.write_text('{}')
            local.write_text(json.dumps({'japanese_bios': str(bios)}))
            with mock.patch.object(gx, 'LOCK', lock), mock.patch.object(gx, 'MANIFEST', manifest), mock.patch.object(gx, 'LOCAL', local):
                with self.assertRaises(FileNotFoundError):
                    gx.run_qualification()
                bios.write_bytes(bytes(131072))
                with self.assertRaisesRegex(ValueError, 'BIOS missing, altered'):
                    gx.run_qualification()

    def test_bootstrap_refuses_existing_wrong_checkout_without_fetch(self):
        with tempfile.TemporaryDirectory() as directory:
            existing = Path(directory) / 'source'
            existing.mkdir()
            with mock.patch.object(bootstrap_gx, 'verify_checkout', side_effect=ValueError('revision mismatch')) as verify, mock.patch.object(bootstrap_gx.subprocess, 'run') as run:
                with self.assertRaisesRegex(ValueError, 'revision mismatch'):
                    bootstrap_gx.bootstrap_source(existing, {})
                verify.assert_called_once()
                run.assert_not_called()
                self.assertTrue(existing.is_dir())

    def test_bootstrap_refuses_existing_changed_compiler_without_download(self):
        with tempfile.TemporaryDirectory() as directory:
            existing = Path(directory) / 'compiler'
            (existing / 'w64devkit').mkdir(parents=True)
            lock = {'tools': {'bin/gcc.exe': '0' * 64}}
            with mock.patch.object(bootstrap_gx, 'download') as download:
                with self.assertRaisesRegex(ValueError, 'toolchain missing or hash mismatch'):
                    bootstrap_gx.bootstrap_toolchain(existing, lock)
                download.assert_not_called()
                self.assertTrue(existing.is_dir())

    def test_full_gate_runs_fresh_qualification(self):
        with mock.patch.object(baseline, 'gate_static', return_value=0), mock.patch.object(gx, 'run_qualification', side_effect=ValueError('current BIOS missing')) as qualify:
            self.assertEqual(1, baseline.main(['gate']))
            qualify.assert_called_once_with()

    def test_static_gate_does_not_run_runtime(self):
        with mock.patch.object(baseline, 'gate_static', return_value=0), mock.patch.object(gx, 'run_qualification') as qualify:
            self.assertEqual(0, baseline.main(['gate', '--static']))
            qualify.assert_not_called()


if __name__ == '__main__':
    unittest.main()
