from __future__ import annotations

import contextlib
import hashlib
import io
import json
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from tools import doctor


def write_json(path: Path, data: dict) -> None:
    path.write_text(json.dumps(data), encoding="utf-8")


class DoctorFailureTests(unittest.TestCase):
    def context(self, config: dict | None = None) -> doctor.Context:
        return doctor.Context(doctor.Report(), config)

    def run_check(self, check, ctx: doctor.Context) -> str:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            check(ctx)
        return output.getvalue()

    def assert_failed(self, ctx: doctor.Context, output: str, fragment: str) -> None:
        self.assertGreaterEqual(ctx.report.failed, 1)
        self.assertIn(fragment, output)

    def test_missing_local_paths_is_failure(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            missing = Path(directory) / "local.paths.json"
            with mock.patch.object(doctor, "LOCAL_PATHS", missing):
                ctx = self.context()
                output = self.run_check(doctor.check_local_paths, ctx)
        self.assert_failed(ctx, output, "local.paths.json is missing")
        self.assertIsNone(ctx.config)

    def test_bios_length_and_hash_fail(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            lock = root / "gx.json"
            write_json(lock, {"bios_sha256": "0" * 64})
            bios = root / "bios.bin"
            for payload, fragment in ((b"short", "length"), (bytes(doctor.BIOS_LENGTH), "SHA-256")):
                bios.write_bytes(payload)
                with mock.patch.object(doctor, "GX_LOCK", lock):
                    ctx = self.context({"japanese_bios": str(bios)})
                    output = self.run_check(doctor.check_bios, ctx)
                self.assert_failed(ctx, output, fragment)

    def test_unpinned_requirement_fails(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            requirements = Path(directory) / "requirements.txt"
            requirements.write_text("capstone>=5.0\n", encoding="utf-8")
            with mock.patch.object(doctor, "REQUIREMENTS", requirements):
                ctx = self.context()
                output = self.run_check(doctor.check_requirements, ctx)
        self.assert_failed(ctx, output, "unpinned requirement")

    def test_missing_package_fails(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            requirements = Path(directory) / "requirements.txt"
            requirements.write_text("definitely-not-installed==1.0\n", encoding="utf-8")
            with mock.patch.object(doctor, "REQUIREMENTS", requirements):
                ctx = self.context()
                output = self.run_check(doctor.check_requirements, ctx)
        self.assert_failed(ctx, output, "is not installed")

    def test_wrong_package_version_fails(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            requirements = Path(directory) / "requirements.txt"
            requirements.write_text("capstone==0.0.0\n", encoding="utf-8")
            with mock.patch.object(doctor, "REQUIREMENTS", requirements):
                ctx = self.context()
                output = self.run_check(doctor.check_requirements, ctx)
        self.assert_failed(ctx, output, "requirements.txt pins 0.0.0")

    def test_empty_requirements_fails(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            requirements = Path(directory) / "requirements.txt"
            requirements.write_text("# no pins\n", encoding="utf-8")
            with mock.patch.object(doctor, "REQUIREMENTS", requirements):
                ctx = self.context()
                output = self.run_check(doctor.check_requirements, ctx)
        self.assert_failed(ctx, output, "declares no pinned packages")

    def tool_lock(self, root: Path) -> tuple[Path, list[Path]]:
        names = ["vasm.exe", "blastem.exe", "sdl2.dll", "default.cfg", "scddisassemble", "perl.exe"]
        paths = []
        for name in names:
            path = root / name
            path.write_bytes(name.encode("ascii"))
            paths.append(path)
        vasm, blastem, sdl, default, scdtools, perl = paths
        lock = {
            "vasm": {
                "executable_path": str(vasm),
                "executable_sha256": hashlib.sha256(vasm.read_bytes()).hexdigest(),
            },
            "blastem": {
                "executable_path": str(blastem),
                "executable_sha256": hashlib.sha256(blastem.read_bytes()).hexdigest(),
                "sdl_path": str(sdl),
                "sdl_sha256": hashlib.sha256(sdl.read_bytes()).hexdigest(),
                "default_config_path": str(default),
                "default_config_sha256": hashlib.sha256(default.read_bytes()).hexdigest(),
            },
            "scdtools": {
                "disassembler_path": str(scdtools),
                "disassembler_sha256": hashlib.sha256(scdtools.read_bytes()).hexdigest(),
            },
            "perl": {
                "path": str(perl),
                "sha256": hashlib.sha256(perl.read_bytes()).hexdigest(),
            },
        }
        lock_path = root / "tools.lock.json"
        write_json(lock_path, lock)
        return lock_path, paths

    def test_missing_pinned_tool_fails(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            lock_path, paths = self.tool_lock(Path(directory))
            paths[0].unlink()
            with mock.patch.object(doctor, "TOOLS_LOCK", lock_path):
                ctx = self.context()
                output = self.run_check(doctor.check_pinned_tools, ctx)
        self.assert_failed(ctx, output, "missing pinned tools: vasm")

    def test_pinned_tool_hash_mismatch_fails(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            lock_path, _ = self.tool_lock(Path(directory))
            lock = json.loads(lock_path.read_text(encoding="utf-8"))
            lock["vasm"]["executable_sha256"] = "0" * 64
            write_json(lock_path, lock)
            with mock.patch.object(doctor, "TOOLS_LOCK", lock_path):
                ctx = self.context()
                output = self.run_check(doctor.check_pinned_tools, ctx)
        self.assert_failed(ctx, output, "pinned tool hash mismatch: vasm")

    def test_reference_error_fails(self) -> None:
        ctx = self.context({"reference_root": "unused"})
        with mock.patch("tools.baseline.verify", side_effect=ValueError("forced reference failure")):
            output = self.run_check(doctor.check_reference, ctx)
        self.assert_failed(ctx, output, "forced reference failure")

    def test_test_failure_fails(self) -> None:
        completed = subprocess.CompletedProcess([], 1, "", "boom\n")
        ctx = self.context()
        with mock.patch.object(doctor, "run_python_module", return_value=completed):
            output = self.run_check(doctor.check_tests, ctx)
        self.assert_failed(ctx, output, "unit tests failed")

    def test_static_gate_failure_fails(self) -> None:
        completed = subprocess.CompletedProcess([], 1, "", "gate boom\n")
        ctx = self.context()
        with mock.patch.object(doctor, "run_python_module", return_value=completed):
            output = self.run_check(doctor.check_static_gate, ctx)
        self.assert_failed(ctx, output, "static gate failed")

    def test_bundle_without_head_warns(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "old.bundle").write_bytes(b"")

            def fake_git(*args: str, check: bool = True) -> subprocess.CompletedProcess[str]:
                if args == ("rev-parse", "HEAD"):
                    return subprocess.CompletedProcess(args, 0, "aaaa\n", "")
                return subprocess.CompletedProcess(args, 0, "bbbb refs/heads/master\n", "")

            ctx = self.context({"backup_root": str(root)})
            with mock.patch.object(doctor, "git", side_effect=fake_git):
                output = self.run_check(doctor.check_bundle, ctx)
        self.assertEqual(1, ctx.report.warned)
        self.assertEqual(0, ctx.report.failed)
        self.assertIn("none of 1 bundle(s) contains HEAD", output)

    def test_git_root_mismatch_fails(self) -> None:
        elsewhere = str(doctor.REPO_ROOT.parent / "elsewhere")

        def fake_git(*args: str, check: bool = True) -> subprocess.CompletedProcess[str]:
            return subprocess.CompletedProcess(args, 0, elsewhere + "\n", "")

        ctx = self.context()
        with mock.patch.object(doctor, "git", side_effect=fake_git):
            output = self.run_check(doctor.check_git, ctx)
        self.assert_failed(ctx, output, "Git root is")


class DoctorSummaryTests(unittest.TestCase):
    def run_main(
        self,
        checks: list,
        full: bool = False,
        full_checks: list | None = None,
    ) -> tuple[int, str]:
        output = io.StringIO()
        with (
            mock.patch.object(doctor, "CHECKS", tuple(checks)),
            mock.patch.object(doctor, "FULL_CHECKS", tuple(full_checks or ())),
            contextlib.redirect_stdout(output),
        ):
            code = doctor.main(["--full"] if full else [])
        return code, output.getvalue()

    def test_silent_check_cannot_report_ready(self) -> None:
        def silent(ctx: doctor.Context) -> None:
            pass

        code, output = self.run_main([silent])
        self.assertEqual(1, code)
        self.assertIn("produced no result", output)
        self.assertIn("NOT READY", output)

    def test_raising_check_cannot_report_ready(self) -> None:
        def broken(ctx: doctor.Context) -> None:
            raise RuntimeError("boom")

        code, output = self.run_main([broken])
        self.assertEqual(1, code)
        self.assertIn("boom", output)
        self.assertIn("NOT READY", output)

    def test_failing_check_cannot_report_ready(self) -> None:
        def failing(ctx: doctor.Context) -> None:
            ctx.report.fail("nope")

        code, output = self.run_main([failing])
        self.assertEqual(1, code)
        self.assertIn("NOT READY", output)

    def test_passing_check_reports_ready(self) -> None:
        def ok(ctx: doctor.Context) -> None:
            ctx.report.pass_("fine")

        code, output = self.run_main([ok])
        self.assertEqual(0, code)
        self.assertIn("RESULT: READY", output)

    def test_full_check_failure_cannot_report_ready(self) -> None:
        def ok(ctx: doctor.Context) -> None:
            ctx.report.pass_("fine")

        def broken(ctx: doctor.Context) -> None:
            raise RuntimeError("full boom")

        code, output = self.run_main([ok], full=True, full_checks=[broken])
        self.assertEqual(1, code)
        self.assertIn("full boom", output)
        self.assertIn("NOT READY", output)


if __name__ == "__main__":
    unittest.main()
