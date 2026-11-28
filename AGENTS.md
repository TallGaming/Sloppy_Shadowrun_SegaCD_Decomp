# Shadowrun Sega CD matching project

## Start a session

Run commands from the tracked repository root (the directory containing this file and `reference/manifest.json`). The canonical workstation checkout is `D:\Shasowrun Sega CD Decomp\WORKFOLDERAND REPRO`. Shared helper checkout is `C:\Users\Yellow\Documents\Codex\ShadowrunAgentWorkspace`. Assign helpers the shared checkout path and require every agent coordinating queue claims to use that exact checkout. Review helper commits, then import them into the canonical checkout with a verified full-history bundle. Fresh clones use this same entry point. If neither checkout is mounted into your environment, request access to the shared helper checkout before proceeding. Run `python -m tools.doctor`, then read [the handoff](docs/HANDOFF.md), the tail of [progress](docs/PROGRESS.md), [status](docs/STATUS.md), [workflow section 0](docs/WORKFLOW.md), and [definitions](docs/definitions.md). The immutable reference and BIOS remain local-only inputs in the canonical checkout. The shared helper clone contains tracked source and documentation plus 46 hash-verified executable-bearing files under ignored `extracted/full/files/`. Treat those files as immutable canonical inputs and verify their hashes against `reference/inventory.json`. The full ISO, BIOS, and build outputs remain only in the canonical checkout, so run gates there. Create new verified bundles at the configured backup location and preserve existing bundles.

Use GPT-6 Luna medium for parks 0–2 (10 active minutes). At three NO_MATCH/PARTIAL parks, switch to GPT-6 Luna max for 30 minutes. After three additional failures at that tier, switch to GPT-6.1 Terra max for 30 minutes until match. Check cumulative parks and follow docs/definitions.md before dispatch.

## Goal

Reconstruct the supplied Japanese *Shadowrun* Sega CD program code with exact component and whole-ISO matching. The supplied four-file dump is the fixed canonical reference. Preserve its filesystem layout and all 450 trailing zero sectors. This is a byte-for-byte decompilation project.

## Hard rules

- Work natively on Windows. Use WSL only for Linux tools already required by the project. Keep the reference dump and user-supplied Japanese BIOS outside Git.
- Prefer readable, well-commented C where feasible later. Use documented assembly when exact bytes require it. Exactness wins over syntax preferences; explain awkward matching forms.
- Identify every Sega, Compile, and third-party vendor library, including embedded ranges. Mark and preserve vendor bytes; do not reconstruct them. Targeted disassembly and tracing may establish provenance, boundaries, and interfaces. Keep suspected provenance distinct from confirmed fact.
- Do not modify files in the reference directory. Derived files, extracts, builds, scratch data, dependencies, local paths, and BIOS files stay ignored.
- The accepted pilot is `SRUN_A.P [0x2A,0x308)`, a 734-byte code-plus-data unit. `MSCDS.BIN` is not a pilot and remains suspected vendor code pending evidence.
- User approval covers the accepted project workflow and in-scope queued implementation. The user has authorized continuous in-scope matching and checkpointing. Never infer a scope change from an unrelated approval.

## Communication

Be brief and technically exact. Report completed evidence or a concrete blocker, not routine narration. Every attempt still gets its dated log entry.

## Mandatory loop

1. Read `docs/HANDOFF.md`, `docs/PROGRESS.md`, `docs/STATUS.md`, then `docs/WORKFLOW.md` section 0.
2. Apply the current revision of docs/definitions.md and check every dated pre-park log before dispatch. Keep three actionable handoff priorities. Work continuously after matches and blockers. Do not pause for confirmation.
3. Run proportionate verification. Never label PLANNED work VERIFIED. On NO_MATCH or PARTIAL, increment the park count and use the model and budget prescribed by docs/definitions.md.
4. Update `docs/STATUS.md`, append a three-line entry to `docs/PROGRESS.md`, and update `docs/MATCHING.md` or `docs/STUCK.md` when applicable.
5. Commit only coherent, verified changes. After a valid commit, create and verify a bundle in `D:\Shasowrun Sega CD Decomp\_backups`. Do not use a `verified-N` label until the pilot match and runtime gates pass.

## Continuous operation

- Use the model and effort assigned by the park-count ladder in docs/definitions.md. Read all dated ledgers before dispatch.
- Log every attempt in the dated pre-park log before dispatching the next. Never repeat a logged attempt without new evidence and a recorded reason.
- Parks 0–2 use GPT-6 Luna medium for 10 minutes; parks 3–5 use GPT-6 Luna max for 30 minutes; park 6 onward uses GPT-6.1 Terra max for 30 minutes until MATCH.
- On MATCH: enroll the unit, update the index/status/progress and ledger, remove active working notes, then continue to the next eligible function.
- On BLOCKED: log the category and retry trigger, continue with another eligible function, and retry when the trigger changes.
- Stop only when every eligible function is matched or a hard external blocker prevents all remaining work.

## Documentation and scratch

The central index, definitions, and dated pre-park logs are approved. Other new root or `docs/` Markdown/text files require explicit approval. The fixed set is the files already present. Put temporary work under ignored `build/scratch/`; promote reusable scripts into `tools/`.

### Documentation index

[agent.md](agent.md) is the central document index. It lists the purpose and update triggers for the fixed project documents, the matching specification and each dated attempt log. Update it on every match and when a log or procedure is added.

## Implemented commands

From the repository, or from any directory with the repository on `PYTHONPATH`:

```powershell
python -m pip install -r requirements.txt
python -m tools.doctor
python -m tools.baseline verify
python -m tools.baseline status
python -m tools.baseline inventory
python -m tools.baseline extract
python -m tools.baseline build-pilot
python -m tools.baseline reintegrate
python -m tools.baseline gate --static
python -m tools.bootstrap_tools
python -m tools.qualify_tools
python -m tools.run_blastem
python -m tools.runtime_probe
python -m tools.build_headless_blastem
python -m tools.qualify_headless_blastem
python -m tools.prove_pilot_runtime
python -m tools.diagnose_cd_handshake
python -m tools.compare_sub_observer
python -m tools.qualify_genesis_plus_gx
python -m tools.bootstrap_genesis_plus_gx
python -m tools.compare_vendor_bios
python -m tools.compare_afterburner_table
python -m tools.compare_robo_aleste --track <user-owned-raw-track-1>
python -m tools.compare_shining_force_cd --track <user-owned-raw-track-1>
python -m tools.compare_final_fight_cd --track <user-owned-raw-track-1>
python -m tools.compare_afterburner3 --track <user-owned-raw-track-1>
python -m tools.map_shared_sound_interface --track <user-owned-raw-track-1>
python -m unittest discover -s tests -q
```

The test suite uses the standard library `unittest` runner; `pytest` is not required. Run it with the repository on `PYTHONPATH` or from the repository root before committing. The tool bootstrap is pinned and project-local. `build-pilot` assembles the maintained source and separately compares it with the canonical ISO slice. `reintegrate` creates the ignored rebuilt disc set, and `gate --static` verifies every static byte/layout property. `tools.run_blastem` targets only the rebuilt CUE; `tools.runtime_probe` captures read-only initial CPU state through the pinned localhost GDB stub. `tools.build_headless_blastem` verifies the separately identified true-headless tool; `tools.qualify_headless_blastem` produces hash-bound raw ConPTY control evidence. `tools.prove_pilot_runtime` performs fixed-budget continuous natural boot/input and overlay identification without emulated-state injection. `tools.compare_sub_observer` records the reset-time main-MMIO timing artifact; its perturbed progress is diagnostic only. A full `gate` fresh-builds pinned Genesis Plus GX, executes the natural input schedule, and validates current overlay and instruction evidence after the static gates; it fails if any required input or runtime proof fails. `tools.trace_subcpu_gx` separately builds an instrumented pinned GX core for the bounded Sub-CPU trace, verifies the exact `SRUN_S.PRG` image at `$010000`, and reports whether the `$0113A6` cold path was reached; it does not inject guest state.
