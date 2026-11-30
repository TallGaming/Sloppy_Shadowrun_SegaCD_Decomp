"""Run bounded, read-only Ghidra headless discovery on verified game overlays.

Per-binary JSON reports and temporary Ghidra projects live under ignored
``build/scratch/ghidra/``.  The imported input files are hash-checked against
``reference/inventory.json`` before Ghidra is started.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import uuid
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parents[1]
INVENTORY = ROOT / "reference" / "inventory.json"
LOCAL_PATHS = ROOT / "config" / "local.paths.json"
INPUT_ROOT = ROOT / "extracted" / "full" / "files"
GHIDRA_ROOT = ROOT / "build" / "scratch" / "ghidra"
GHIDRA_METADATA = ROOT / "reference" / "ghidra_function_discovery.json"
SCRIPT_ROOT = ROOT / "tools" / "ghidra"
POST_SCRIPT = "ExportFunctionMetadata.java"
PROCESSOR = "68000:BE:32:default"
MAIN_BASE = 0x00FF0000
SUB_BASE = 0x00010000
MAIN_SKIP = 0x2A
MAIN_FILES = {"SRUN_A.P", "SRUN_M.PRG", "SRUN_X.P"}
COPY_HEADER_SIGNATURE = bytes.fromhex("41fafffa43f900ff0000")


@dataclass(frozen=True)
class InputFile:
    name: str
    path: Path
    sha256: str
    length: int
    image_base: int
    code_start: int


def _sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _inventory_candidates(root: Path) -> list[dict]:
    inventory = json.loads((root / "reference" / "inventory.json").read_text(encoding="utf-8"))
    files = [item for item in inventory["files"]
             if item["filename"] in MAIN_FILES
             or item["filename"] == "SRUN_S.PRG"
             or item["filename"].startswith("COM_")]
    files.sort(key=lambda item: item["filename"])
    if len(files) != 44:
        raise ValueError(f"expected 44 game executable candidates, found {len(files)}")
    if any(item["filename"] in {"MSCDM.BIN", "MSCDS.BIN"} for item in files):
        raise ValueError("suspected vendor modules must not enter Ghidra candidate discovery")
    return files


def load_inputs(root: Path = ROOT, input_root: Path | None = None,
                only: set[str] | None = None) -> list[InputFile]:
    source_dir = input_root or (root / "extracted" / "full" / "files")
    output: list[InputFile] = []
    for record in _inventory_candidates(root):
        name = record["filename"]
        if only is not None and name not in only:
            continue
        path = source_dir / name
        if not path.is_file():
            raise FileNotFoundError(f"missing extracted executable candidate: {path}")
        data = path.read_bytes()
        if len(data) != record["length"] or _sha256(data) != record["sha256"]:
            raise ValueError(f"extracted input differs from verified inventory: {name}")
        if name == "SRUN_S.PRG":
            image_base, code_start = SUB_BASE, 0
        else:
            if len(data) < MAIN_SKIP or data[4:14] != COPY_HEADER_SIGNATURE:
                raise ValueError(f"main overlay lacks the reviewed 42-byte copy header: {name}")
            image_base, code_start = MAIN_BASE, MAIN_SKIP
        output.append(InputFile(name, path.resolve(), record["sha256"], len(data),
                                image_base, code_start))
    if only is not None:
        names = {item.name for item in output}
        unknown = only - names
        if unknown:
            raise ValueError("not an eligible game executable: " + ", ".join(sorted(unknown)))
    output.sort(key=lambda item: item.name)
    return output


def _read_local_paths(root: Path) -> dict:
    path = root / "config" / "local.paths.json"
    if not path.exists():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


def _offset(value: object, field: str) -> int:
    if isinstance(value, int):
        return value
    if isinstance(value, str):
        try:
            return int(value, 16) if value.lower().startswith("0x") else int(value)
        except ValueError as exc:
            raise ValueError(f"invalid {field} in Ghidra report: {value!r}") from exc
    raise ValueError(f"invalid {field} in Ghidra report: {value!r}")


def import_reports(root: Path = ROOT, report_dir: Path | None = None,
                   metadata_path: Path | None = None) -> dict:
    """Validate scratch reports and merge them into a portable tracked catalog."""
    report_root = report_dir or (root / "build" / "scratch" / "ghidra" / "latest" / "reports")
    destination = metadata_path or (root / "reference" / "ghidra_function_discovery.json")
    inventory = {item["filename"]: item for item in _inventory_candidates(root)}
    reports: dict[str, dict] = {}
    for report_path in sorted(report_root.glob("*.json")):
        raw = json.loads(report_path.read_text(encoding="utf-8"))
        report_schema = int(raw.get("schema_version", 1))
        if report_schema not in {1, 2}:
            raise ValueError(f"unsupported Ghidra report schema {report_schema} in {report_path}")
        name = raw.get("file")
        if name not in inventory:
            raise ValueError(f"Ghidra report is not for an eligible game executable: {name!r}")
        record = inventory[name]
        if name in reports:
            raise ValueError(f"multiple Ghidra reports found for {name}; use one run's reports directory")
        if raw.get("processor") != PROCESSOR:
            raise ValueError(f"Ghidra report has the wrong processor for {name}")
        if raw.get("input_sha256") != record["sha256"] or int(raw.get("file_length", -1)) != record["length"]:
            raise ValueError(f"Ghidra report is not bound to the verified inventory bytes for {name}")
        expected_base = SUB_BASE if name == "SRUN_S.PRG" else MAIN_BASE
        expected_skip = 0 if name == "SRUN_S.PRG" else MAIN_SKIP
        if _offset(raw.get("image_base"), "image_base") != expected_base:
            raise ValueError(f"Ghidra report has the wrong load base for {name}")
        if _offset(raw.get("code_start_file_offset"), "code_start_file_offset") != expected_skip:
            raise ValueError(f"Ghidra report has the wrong code start for {name}")

        functions = []
        seen_entries: set[int] = set()
        for function in raw.get("functions", []):
            start = _offset(function.get("file_start"), "file_start")
            end = _offset(function.get("file_end"), "file_end")
            entry = _offset(function.get("entry_file_offset", start), "entry_file_offset")
            if start != entry or start < expected_skip or start & 1 or not start < end <= record["length"]:
                raise ValueError(f"invalid Ghidra function span {name}:[0x{start:X},0x{end:X})")
            if start in seen_entries:
                raise ValueError(f"duplicate Ghidra function entry {name}+0x{start:X}")
            seen_entries.add(start)
            xref_count = int(function.get("incoming_xref_count", -1))
            callers = function.get("callers", [])
            if xref_count < 0 or not isinstance(callers, list):
                raise ValueError(f"invalid XREF metadata for {name}+0x{start:X}")
            body_ranges = None
            body_address_count = None
            body_instruction_count = None
            if report_schema >= 2:
                raw_ranges = function.get("body_ranges")
                if not isinstance(raw_ranges, list) or not raw_ranges:
                    raise ValueError(f"missing exact body ranges for {name}+0x{start:X}")
                body_ranges = []
                prior_end = -1
                entry_in_body = False
                for raw_range in raw_ranges:
                    if not isinstance(raw_range, dict):
                        raise ValueError(f"invalid body range for {name}+0x{start:X}")
                    range_start = _offset(raw_range.get("file_start"), "body range start")
                    range_end = _offset(raw_range.get("file_end"), "body range end")
                    if (range_start < expected_skip or range_start & 1 or
                            range_end & 1 or range_start < prior_end or
                            range_start >= range_end or range_end > record["length"]):
                        raise ValueError(
                            f"invalid exact body range {name}:[0x{range_start:X},0x{range_end:X})"
                        )
                    if range_start <= start < range_end:
                        entry_in_body = True
                    body_ranges.append({"file_start": range_start, "file_end": range_end})
                    prior_end = range_end
                if not entry_in_body:
                    raise ValueError(f"function entry is outside its body ranges: {name}+0x{start:X}")
                body_address_count = int(function.get("body_address_count", -1))
                body_instruction_count = int(function.get("body_instruction_count", -1))
                if body_address_count != sum(item["file_end"] - item["file_start"] for item in body_ranges):
                    raise ValueError(f"body address count disagrees with ranges for {name}+0x{start:X}")
                if body_instruction_count < 0:
                    raise ValueError(f"invalid body instruction count for {name}+0x{start:X}")
            functions.append({
                "file_start": start,
                "file_end": end,
                "body_ranges": body_ranges,
                "body_address_count": body_address_count,
                "body_instruction_count": body_instruction_count,
                "entry_address": str(function.get("entry_address", "")),
                "function_name": str(function.get("function_name", "")),
                "is_thunk": bool(function.get("is_thunk", False)),
                "incoming_xref_count": xref_count,
                "reached_via_switch_or_jump_table": bool(function.get("reached_via_switch_or_jump_table", False)),
                "switch_or_jump_table_evidence": sorted(str(value) for value in function.get("switch_or_jump_table_evidence", [])),
                "callers": callers,
            })
        functions.sort(key=lambda item: item["file_start"])
        reports[name] = {
            "file": name,
            "source_report_schema_version": report_schema,
            "input_sha256": record["sha256"],
            "file_length": record["length"],
            "processor": PROCESSOR,
            "image_base": f"0x{expected_base:08X}",
            "code_start_file_offset": expected_skip,
            "ghidra_version": str(raw.get("ghidra_version", "unknown")),
            "source_report_sha256": _sha256(report_path.read_bytes()),
            "function_count": len(functions),
            "functions": functions,
        }
    if not reports:
        raise FileNotFoundError(f"no per-binary Ghidra reports found in {report_root}")

    previous = {item["file"]: item for item in json.loads(destination.read_text(encoding="utf-8")).get("files", [])} if destination.exists() else {}
    previous.update(reports)
    result = {
        "schema_version": 2,
        "processor": PROCESSOR,
        "source": "Ghidra analyzeHeadless reports; raw executable hashes verified against reference/inventory.json; exact body ranges require source report schema 2",
        "files": [previous[name] for name in sorted(previous)],
    }
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8", newline="\n")
    return {"metadata_path": destination, "imported_files": len(reports),
            "imported_functions": sum(item["function_count"] for item in reports.values()),
            "catalog_files": len(previous),
            "catalog_functions": sum(item["function_count"] for item in previous.values())}


def _resolve_install(root: Path, configured: str | None) -> tuple[str, str | None]:
    if not configured:
        raise FileNotFoundError(
            "Ghidra install path is unset. Set `ghidra_install` in ignored "
            "config/local.paths.json or pass --ghidra-install."
        )
    raw = str(configured).strip()
    if raw.startswith("/"):
        linux_path = PurePosixPath(raw)
        if linux_path.name == "analyzeHeadless":
            return raw, "wsl"
        return str(linux_path / "support" / "analyzeHeadless"), "wsl"
    local = Path(raw)
    if local.is_file():
        return str(local.resolve()), "native"
    if local.is_dir():
        for name in ("support/analyzeHeadless.bat", "support/analyzeHeadless"):
            candidate = local / Path(name)
            if candidate.is_file():
                return str(candidate.resolve()), "native"
    raise FileNotFoundError(f"Ghidra path does not contain analyzeHeadless: {configured}")


def _wsl_path(path: Path, distribution: str) -> str:
    result = subprocess.run(
        ["wsl.exe", "-d", distribution, "--", "wslpath", "-a", str(path.resolve())],
        check=True, capture_output=True, text=True, timeout=30,
    )
    return result.stdout.strip()


def _run_command(headless: str, mode: str, args: list[str], distribution: str | None,
                 root: Path, launcher_path: Path) -> list[str]:
    if mode == "wsl":
        if not distribution:
            raise ValueError("a WSL Ghidra path requires ghidra_wsl_distribution in local.paths.json")
        probe = subprocess.run(["wsl.exe", "-d", distribution, "--", "test", "-x", headless],
                               capture_output=True, timeout=30)
        if probe.returncode:
            raise FileNotFoundError(f"WSL Ghidra executable is not present or not executable: {headless}")
        return ["wsl.exe", "-d", distribution, "--", headless, *args]
    if os.name == "nt" and headless.lower().endswith(".bat"):
        command_line = subprocess.list2cmdline([headless, *args])
        launcher_path.write_text("@echo off\r\ncall " + command_line + "\r\nexit /b %ERRORLEVEL%\r\n",
                                 encoding="utf-8", newline="")
        return ["cmd.exe", "/d", "/c", str(launcher_path)]
    return [headless, *args]


def _batch_arguments(batch: list[InputFile], project_dir: Path, project_name: str,
                     report_dir: Path, script_root: Path, timeout_per_file: int) -> list[str]:
    first = batch[0]
    input_paths = [str(item.path) for item in batch]
    return [
        str(project_dir), project_name,
        "-import", *input_paths,
        "-processor", PROCESSOR,
        "-loader", "BinaryLoader",
        "-loader-baseAddr", f"0x{first.image_base:08X}",
        "-scriptPath", str(script_root),
        "-postScript", POST_SCRIPT, str(report_dir),
        f"0x{first.image_base:X}", f"0x{first.code_start:X}",
        "-analysisTimeoutPerFile", str(timeout_per_file),
        "-readOnly",
    ]


def _check_reports(report_dir: Path, batch: list[InputFile]) -> list[Path]:
    found = []
    for item in batch:
        report = report_dir / (re.sub(r"[^A-Za-z0-9_.-]", "_", item.name) + ".json")
        if not report.is_file():
            raise RuntimeError(f"Ghidra did not emit a per-binary report for {item.name}")
        data = json.loads(report.read_text(encoding="utf-8"))
        if data.get("file") != item.name or data.get("input_sha256") != item.sha256:
            raise RuntimeError(f"Ghidra report identity/hash mismatch for {item.name}")
        if int(data.get("file_length", -1)) != item.length:
            raise RuntimeError(f"Ghidra report has wrong file length for {item.name}")
        found.append(report)
    return found


def run_discovery(root: Path = ROOT, ghidra_install: str | None = None,
                  input_root: Path | None = None, only: set[str] | None = None,
                  timeout_per_file: int = 180, process_timeout: int = 3600,
                  distribution: str | None = None) -> dict:
    local = _read_local_paths(root)
    install_value = ghidra_install or local.get("ghidra_install")
    headless, mode = _resolve_install(root, install_value)
    distro = distribution or local.get("ghidra_wsl_distribution")
    inputs = load_inputs(root, input_root, only)
    if not inputs:
        raise ValueError("no eligible executable inputs selected")

    run_id = datetime.now().astimezone().strftime("%Y%m%d-%H%M%S") + "-" + uuid.uuid4().hex[:8]
    run_dir = root / "build" / "scratch" / "ghidra" / run_id
    projects = run_dir / "projects"
    reports = run_dir / "reports"
    logs = run_dir / "logs"
    projects.mkdir(parents=True, exist_ok=False)
    reports.mkdir(parents=True, exist_ok=False)
    logs.mkdir(parents=True, exist_ok=False)
    groups = {
        "main": [item for item in inputs if item.image_base == MAIN_BASE],
        "sub": [item for item in inputs if item.image_base == SUB_BASE],
    }
    report_paths: list[Path] = []
    run_info = {
        "schema_version": 1,
        "processor": PROCESSOR,
        "read_only": True,
        "run_id": run_id,
        "inputs": [{"file": item.name, "sha256": item.sha256, "length": item.length,
                    "image_base": f"0x{item.image_base:08X}",
                    "code_start_file_offset": f"0x{item.code_start:X}"} for item in inputs],
    }
    (run_dir / "run.json").write_text(json.dumps(run_info, indent=2) + "\n", encoding="utf-8")
    for group_name, batch in groups.items():
        if not batch:
            continue
        base = batch[0].image_base
        batch_project_dir = projects / group_name
        batch_project_dir.mkdir(parents=True, exist_ok=False)
        command_args = _batch_arguments(batch, batch_project_dir, "shadowrun_" + group_name,
                                        reports, SCRIPT_ROOT, timeout_per_file)
        launcher = run_dir / (group_name + "-headless.cmd")
        command = _run_command(headless, mode, command_args, distro, root, launcher)
        if mode == "wsl":
            # The input and report paths were converted in the command helper;
            # Java source and project paths use their WSL equivalents too.
            command = _convert_wsl_command(command, distro, command_args, root, batch,
                                           reports, batch_project_dir)
        try:
            result = subprocess.run(command, cwd=str(root), capture_output=True, text=True,
                                    timeout=process_timeout)
        except subprocess.TimeoutExpired as exc:
            stdout = exc.stdout or ""
            stderr = exc.stderr or ""
            (logs / (group_name + ".stdout.log")).write_text(str(stdout), encoding="utf-8")
            (logs / (group_name + ".stderr.log")).write_text(str(stderr), encoding="utf-8")
            raise RuntimeError(f"Ghidra {group_name} batch timed out after {process_timeout}s") from exc
        (logs / (group_name + ".stdout.log")).write_text(result.stdout, encoding="utf-8")
        (logs / (group_name + ".stderr.log")).write_text(result.stderr, encoding="utf-8")
        if result.returncode:
            raise RuntimeError(f"Ghidra {group_name} batch exited {result.returncode}; see {logs}")
        report_paths.extend(_check_reports(reports, batch))
    return {"run_id": run_id, "run_dir": run_dir, "report_dir": reports,
            "report_count": len(report_paths), "input_count": len(inputs),
            "headless": headless, "mode": mode}


def _convert_wsl_command(command: list[str], distribution: str | None,
                         arguments: list[str], root: Path, batch: list[InputFile],
                         report_dir: Path, project_dir: Path) -> list[str]:
    if not distribution:
        raise ValueError("missing WSL distribution for path conversion")
    converted = list(command)
    # WSL executable/script-path paths are configured as Linux paths and are
    # not part of `arguments`; convert only host filesystem paths explicitly.
    converted_inputs = [_wsl_path(item.path, distribution) for item in batch]
    converted_project = _wsl_path(project_dir, distribution)
    converted_report = _wsl_path(report_dir, distribution)
    converted_script = _wsl_path(SCRIPT_ROOT, distribution)
    converted_args = []
    index = 0
    while index < len(arguments):
        value = arguments[index]
        if value == str(project_dir):
            converted_args.append(converted_project)
        elif value == "-import":
            converted_args.append(value)
            converted_args.extend(converted_inputs)
            index += len(batch)
        elif value == str(SCRIPT_ROOT):
            converted_args.append(converted_script)
        elif value == str(report_dir):
            converted_args.append(converted_report)
        else:
            converted_args.append(value)
        index += 1
    return ["wsl.exe", "-d", distribution, "--", command[4], *converted_args]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ghidra-install", help="Ghidra root or analyzeHeadless path; defaults to ignored local.paths.json")
    parser.add_argument("--wsl-distribution", help="WSL distribution for a Linux Ghidra install")
    parser.add_argument("--input-root", type=Path, default=INPUT_ROOT)
    parser.add_argument("--files", nargs="+", help="optional subset of eligible filenames; default is all 44")
    parser.add_argument("--analysis-timeout-per-file", type=int, default=180)
    parser.add_argument("--process-timeout", type=int, default=3600)
    parser.add_argument("--dry-run", action="store_true", help="print the 68000/base/entry plan without launching Ghidra")
    args = parser.parse_args()
    try:
        selected = set(args.files) if args.files else None
        inputs = load_inputs(ROOT, args.input_root, selected)
        if args.dry_run:
            groups = {"main": [x for x in inputs if x.image_base == MAIN_BASE],
                      "sub": [x for x in inputs if x.image_base == SUB_BASE]}
            report = [{"group": name, "files": [x.name for x in values],
                       "processor": PROCESSOR,
                       "image_base": f"0x{values[0].image_base:08X}" if values else None,
                       "code_start_file_offset": f"0x{values[0].code_start:X}" if values else None,
                       "runtime_entry": f"0x{values[0].image_base + values[0].code_start:08X}" if values else None}
                      for name, values in groups.items()]
            print(json.dumps({"candidate_count": len(inputs), "excluded": ["MSCDM.BIN", "MSCDS.BIN"],
                              "batches": report, "read_only": True}, indent=2))
            return
        result = run_discovery(ROOT, args.ghidra_install, args.input_root, selected,
                               args.analysis_timeout_per_file, args.process_timeout,
                               args.wsl_distribution)
        print(json.dumps({"run_id": result["run_id"], "report_dir": str(result["report_dir"]),
                          "input_count": result["input_count"], "report_count": result["report_count"],
                          "headless_mode": result["mode"]}, indent=2))
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as exc:
        parser.exit(2, f"ghidra_discover: {exc}\n")


if __name__ == "__main__":
    main()
