"""Build a Ghidra function map for suspected vendor modules, comparison only.

The modules stay outside the game-candidate queue. Their load address is not
established, so Ghidra imports them at a neutral file-relative base of zero;
reports are useful for relative control flow and span comparison, not runtime
address attribution.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import subprocess
import sys
import uuid
from datetime import datetime
from pathlib import Path

from . import ghidra_discover, queue_priority

ROOT = ghidra_discover.ROOT
VENDOR_FILES = {"MSCDM.BIN", "MSCDS.BIN"}


def load_vendor_inputs(root: Path = ROOT, input_root: Path | None = None,
                       only: set[str] | None = None) -> list[ghidra_discover.InputFile]:
    """Read and hash-check only the two preserved suspected-vendor modules."""
    inventory = json.loads((root / "reference" / "inventory.json").read_text(encoding="utf-8"))
    records = {
        item["filename"]: item for item in inventory["files"]
        if item.get("classification") == "suspected_vendor"
        and item.get("filename") in VENDOR_FILES
    }
    if set(records) != VENDOR_FILES:
        raise ValueError("inventory must retain both suspected-vendor modules for comparison")
    selected = set(only) if only is not None else VENDOR_FILES
    unknown = selected - VENDOR_FILES
    if unknown:
        raise ValueError("comparison-only mode accepts only MSCDM.BIN/MSCDS.BIN: "
                         + ", ".join(sorted(unknown)))
    source_dir = input_root or (root / "extracted" / "full" / "files")
    output = []
    for name in sorted(selected):
        record = records[name]
        path = source_dir / name
        if not path.is_file():
            raise FileNotFoundError(f"missing preserved vendor comparison input: {path}")
        data = path.read_bytes()
        digest = hashlib.sha256(data).hexdigest()
        if len(data) != record["length"] or digest != record["sha256"]:
            raise ValueError(f"vendor comparison input differs from verified inventory: {name}")
        # Base zero is an explicit neutral analysis mapping. The runtime load
        # address of these modules is unresolved and must not be inferred from it.
        output.append(ghidra_discover.InputFile(
            name, path.resolve(), digest, len(data), image_base=0, code_start=0,
        ))
    if not output:
        raise ValueError("no suspected-vendor comparison inputs selected")
    return output


def _compare_function_spans(root: Path, vendor_reports: list[Path]) -> dict:
    """Compare Ghidra function envelopes by exact bytes and full instruction signature."""
    catalog_path = root / "reference" / "ghidra_function_discovery.json"
    catalog_bytes = catalog_path.read_bytes()
    catalog = json.loads(catalog_bytes)
    corpus = queue_priority.load_corpus(root, expected_count=46)
    vendor_functions: dict[str, list[dict]] = {}
    vendor_hashes: dict[str, list[dict]] = {}
    vendor_signatures: dict[tuple, list[dict]] = {}
    vendor_maps = []
    for report_path in vendor_reports:
        report = json.loads(report_path.read_text(encoding="utf-8"))
        name = report["file"]
        data = corpus[name]
        functions = report.get("functions", [])
        vendor_functions[name] = functions
        vendor_maps.append({
            "file": name,
            "input_sha256": report["input_sha256"],
            "file_length": int(report["file_length"]),
            "processor": report["processor"],
            "image_base": "0x00000000",
            "code_start_file_offset": 0,
            "runtime_mapping": "unresolved; neutral file-relative base 0",
            "ghidra_version": report.get("ghidra_version", "unknown"),
            "source_report_sha256": hashlib.sha256(report_path.read_bytes()).hexdigest(),
            "function_count": len(functions),
            "functions": functions,
        })
        for function in functions:
            start, end = int(function["file_start"]), int(function["file_end"])
            if not (0 <= start < end <= len(data)):
                raise ValueError(f"invalid vendor function span {name}:[0x{start:X},0x{end:X})")
            digest = hashlib.sha256(data[start:end]).hexdigest()
            vendor_hashes.setdefault(digest, []).append({
                "file": name, "start": start, "end": end,
                "function_name": function.get("function_name", ""),
                "incoming_xref_count": int(function.get("incoming_xref_count", 0)),
                "sha256": digest,
            })
            signature = queue_priority.instruction_signature(data[start:end], start)
            if signature and end - start >= 8 and len(signature) >= 4:
                vendor_signatures.setdefault(signature, []).append({
                    "file": name, "start": start, "end": end,
                    "function_name": function.get("function_name", ""),
                    "incoming_xref_count": int(function.get("incoming_xref_count", 0)),
                    "signature_sha256": hashlib.sha256(
                        json.dumps(signature, separators=(",", ":")).encode("utf-8")
                    ).hexdigest(),
                })

    exact_matches = []
    signature_matches = []
    game_function_count = 0
    for file_record in catalog.get("files", []):
        name = file_record["file"]
        if name in VENDOR_FILES:
            raise ValueError("game Ghidra catalog unexpectedly contains a suspected-vendor module")
        data = corpus.get(name)
        if data is None or hashlib.sha256(data).hexdigest() != file_record.get("input_sha256"):
            raise ValueError(f"game Ghidra catalog input hash is stale for {name}")
        for function in file_record.get("functions", []):
            game_function_count += 1
            start, end = int(function["file_start"]), int(function["file_end"])
            if not (0 <= start < end <= len(data)):
                raise ValueError(f"invalid game function span {name}:[0x{start:X},0x{end:X})")
            digest = hashlib.sha256(data[start:end]).hexdigest()
            for vendor in vendor_hashes.get(digest, []):
                if end - start != vendor["end"] - vendor["start"]:
                    continue
                exact_matches.append({
                    "game_file": name,
                    "game_start": f"0x{start:X}",
                    "game_end": f"0x{end:X}",
                    "game_function_name": function.get("function_name", ""),
                    "game_incoming_xref_count": int(function.get("incoming_xref_count", 0)),
                    "vendor_file": vendor["file"],
                    "vendor_start": f"0x{vendor['start']:X}",
                    "vendor_end": f"0x{vendor['end']:X}",
                    "vendor_function_name": vendor["function_name"],
                    "vendor_incoming_xref_count": vendor["incoming_xref_count"],
                    "length": end - start,
                    "sha256": digest,
                })
            signature = queue_priority.instruction_signature(data[start:end], start)
            if signature and end - start >= 8 and len(signature) >= 4:
                signature_digest = hashlib.sha256(
                    json.dumps(signature, separators=(",", ":")).encode("utf-8")
                ).hexdigest()
                for vendor in vendor_signatures.get(signature, []):
                    signature_matches.append({
                        "game_file": name,
                        "game_start": f"0x{start:X}",
                        "game_end": f"0x{end:X}",
                        "game_function_name": function.get("function_name", ""),
                        "game_incoming_xref_count": int(function.get("incoming_xref_count", 0)),
                        "vendor_file": vendor["file"],
                        "vendor_start": f"0x{vendor['start']:X}",
                        "vendor_end": f"0x{vendor['end']:X}",
                        "vendor_function_name": vendor["function_name"],
                        "vendor_incoming_xref_count": vendor["incoming_xref_count"],
                        "length": end - start,
                        "signature_sha256": signature_digest,
                    })
    exact_matches.sort(key=lambda item: (
        item["game_file"], int(item["game_start"], 16), item["vendor_file"],
        int(item["vendor_start"], 16),
    ))
    signature_matches.sort(key=lambda item: (
        item["game_file"], int(item["game_start"], 16), item["vendor_file"],
        int(item["vendor_start"], 16),
    ))
    return {
        "schema_version": 1,
        "purpose": "comparison_only_vendor_function_spans",
        "candidate_generation": False,
        "runtime_mapping": "unresolved; vendor modules analyzed at neutral file-relative base 0",
        "processor": ghidra_discover.PROCESSOR,
        "game_catalog_sha256": hashlib.sha256(catalog_bytes).hexdigest(),
        "vendor_files": [
            {"file": name, "function_count": len(functions)}
            for name, functions in sorted(vendor_functions.items())
        ],
        "vendor_function_maps": sorted(vendor_maps, key=lambda item: item["file"]),
        "game_functions_compared": game_function_count,
        "exact_function_span_matches": len(exact_matches),
        "matches": exact_matches,
        "instruction_signature_matches_min_8_bytes_4_instructions": len(signature_matches),
        "signature_matches": signature_matches,
        "attribution_limit": "Exact bytes identify shared code; instruction signatures identify similar instruction shapes. Neither proves supplier or author.",
    }


def run_vendor_comparison(root: Path = ROOT, ghidra_install: str | None = None,
                          input_root: Path | None = None, only: set[str] | None = None,
                          timeout_per_file: int = 180, process_timeout: int = 1200,
                          distribution: str | None = None) -> dict:
    """Run read-only headless analysis and write reports only under ignored scratch."""
    local = ghidra_discover._read_local_paths(root)
    install_value = ghidra_install or local.get("ghidra_install")
    headless, mode = ghidra_discover._resolve_install(root, install_value)
    distro = distribution or local.get("ghidra_wsl_distribution")
    inputs = load_vendor_inputs(root, input_root, only)

    run_id = datetime.now().astimezone().strftime("%Y%m%d-%H%M%S") + "-" + uuid.uuid4().hex[:8]
    run_dir = root / "build" / "scratch" / "ghidra" / "vendor-comparison-only" / run_id
    project_dir = run_dir / "projects" / "vendor"
    report_dir = run_dir / "reports"
    log_dir = run_dir / "logs"
    project_dir.mkdir(parents=True, exist_ok=False)
    report_dir.mkdir(parents=True, exist_ok=False)
    log_dir.mkdir(parents=True, exist_ok=False)
    run_info = {
        "schema_version": 1,
        "purpose": "comparison_only_vendor_function_spans",
        "candidate_generation": False,
        "processor": ghidra_discover.PROCESSOR,
        "read_only": True,
        "runtime_mapping": "unresolved; neutral file-relative image base 0",
        "run_id": run_id,
        "inputs": [{"file": item.name, "sha256": item.sha256, "length": item.length,
                    "image_base": "0x00000000", "code_start_file_offset": "0x0"}
                   for item in inputs],
    }
    (run_dir / "run.json").write_text(json.dumps(run_info, indent=2) + "\n", encoding="utf-8")
    arguments = ghidra_discover._batch_arguments(
        inputs, project_dir, "shadowrun_vendor_comparison", report_dir,
        ghidra_discover.SCRIPT_ROOT, timeout_per_file,
    )
    command = ghidra_discover._run_command(
        headless, mode, arguments, distro, root, run_dir / "vendor-headless.cmd",
    )
    if mode == "wsl":
        command = ghidra_discover._convert_wsl_command(
            command, distro, arguments, root, inputs, report_dir, project_dir,
        )
    try:
        result = subprocess.run(command, cwd=str(root), capture_output=True, text=True,
                                timeout=process_timeout)
    except subprocess.TimeoutExpired as exc:
        (log_dir / "vendor.stdout.log").write_text(str(exc.stdout or ""), encoding="utf-8")
        (log_dir / "vendor.stderr.log").write_text(str(exc.stderr or ""), encoding="utf-8")
        raise RuntimeError(f"Ghidra vendor comparison timed out after {process_timeout}s") from exc
    (log_dir / "vendor.stdout.log").write_text(result.stdout, encoding="utf-8")
    (log_dir / "vendor.stderr.log").write_text(result.stderr, encoding="utf-8")
    if result.returncode:
        raise RuntimeError(f"Ghidra vendor comparison exited {result.returncode}; see {log_dir}")
    reports = ghidra_discover._check_reports(report_dir, inputs)
    for report_path in reports:
        report = json.loads(report_path.read_text(encoding="utf-8"))
        if (report.get("processor") != ghidra_discover.PROCESSOR
                or int(str(report.get("image_base")), 0) != 0
                or int(report.get("code_start_file_offset", -1)) != 0):
            raise ValueError(f"vendor Ghidra report has unexpected analysis mapping: {report_path.name}")
    comparison = _compare_function_spans(root, reports)
    comparison_path = run_dir / "comparison.json"
    scratch_comparison = dict(comparison)
    scratch_comparison["run_id"] = run_id
    scratch_comparison["report_files"] = [path.name for path in reports]
    comparison_path.write_text(json.dumps(scratch_comparison, indent=2, sort_keys=True) + "\n",
                               encoding="utf-8")
    tracked_path = root / "reference" / "ghidra_vendor_comparison.json"
    tracked_path.write_text(json.dumps(comparison, indent=2, sort_keys=True) + "\n",
                            encoding="utf-8", newline="\n")
    return {"run_id": run_id, "run_dir": run_dir, "report_dir": report_dir,
            "comparison_path": comparison_path, "report_count": len(reports),
            "tracked_path": tracked_path, "comparison": comparison, "headless_mode": mode}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ghidra-install", help="Ghidra root or analyzeHeadless path; defaults to ignored local.paths.json")
    parser.add_argument("--wsl-distribution", help="WSL distribution for a Linux Ghidra install")
    parser.add_argument("--input-root", type=Path, default=ghidra_discover.INPUT_ROOT)
    parser.add_argument("--files", nargs="+", choices=sorted(VENDOR_FILES), help="subset of the two comparison-only vendor modules")
    parser.add_argument("--analysis-timeout-per-file", type=int, default=180)
    parser.add_argument("--process-timeout", type=int, default=1200)
    parser.add_argument("--dry-run", action="store_true", help="print the read-only comparison plan without launching Ghidra")
    args = parser.parse_args()
    try:
        selected = set(args.files) if args.files else None
        inputs = load_vendor_inputs(ROOT, args.input_root, selected)
        if args.dry_run:
            print(json.dumps({
                "purpose": "comparison_only_vendor_function_spans",
                "candidate_generation": False,
                "processor": ghidra_discover.PROCESSOR,
                "analysis_image_base": "0x00000000",
                "runtime_mapping": "unresolved",
                "read_only": True,
                "inputs": [{"file": item.name, "sha256": item.sha256, "length": item.length}
                           for item in inputs],
            }, indent=2))
            return
        result = run_vendor_comparison(
            ROOT, args.ghidra_install, args.input_root, selected,
            args.analysis_timeout_per_file, args.process_timeout,
            args.wsl_distribution,
        )
        print(json.dumps({
            "run_id": result["run_id"],
            "purpose": "comparison_only_vendor_function_spans",
            "candidate_generation": False,
            "report_dir": str(result["report_dir"]),
            "comparison_path": str(result["comparison_path"]),
            "tracked_path": str(result["tracked_path"]),
            "report_count": result["report_count"],
            "vendor_function_counts": result["comparison"]["vendor_files"],
            "game_functions_compared": result["comparison"]["game_functions_compared"],
            "exact_function_span_matches": result["comparison"]["exact_function_span_matches"],
            "instruction_signature_matches": result["comparison"]["instruction_signature_matches_min_8_bytes_4_instructions"],
            "headless_mode": result["headless_mode"],
        }, indent=2))
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as exc:
        parser.exit(2, f"ghidra_vendor_compare: {exc}\n")


if __name__ == "__main__":
    main()
