# Shadowrun Sega CD matching project

## Goal

Reconstruct the supplied Japanese *Shadowrun* Sega CD program code with exact component and whole-ISO matching. The supplied four-file dump is the fixed canonical reference. Preserve its filesystem layout and all 450 trailing zero sectors.

## Hard rules

- Work natively on Windows. Keep the reference dump and user-supplied Japanese BIOS outside Git.
- Prefer readable, well-commented C where feasible later. Use documented assembly when exact bytes require it. Exactness wins over syntax preferences; explain awkward matching forms.
- Identify every Sega, Compile, and third-party vendor library, including embedded ranges. Mark and preserve vendor bytes; do not reconstruct them. Targeted disassembly and tracing may establish provenance, boundaries, and interfaces. Keep suspected provenance distinct from confirmed fact.
- Do not modify files in the reference directory. Derived files, extracts, builds, scratch data, dependencies, local paths, and BIOS files stay ignored.
- The accepted pilot is `SRUN_A.P [0x2A,0x308)`, a 734-byte code-plus-data unit. `MSCDS.BIN` is not a pilot and remains suspected vendor code pending evidence.
- Each implementation step uses exactly one `gpt-5.6-sol` worker and one coordinator review. Do not create additional workers. Stop at the assigned checkpoint for review.
- User approval covers the accepted project workflow and in-scope queued implementation. Never interpret an arbitrary `ok` as unlimited approval or a scope change.

## Communication

Be brief and technically exact. Report completed evidence or a concrete blocker, not routine narration.

## Mandatory loop

1. Read `docs/HANDOFF.md`, `docs/PROGRESS.md`, `docs/STATUS.md`, then `docs/WORKFLOW.md` section 0.
2. Perform only the first queued task. Keep exactly three next tasks in `docs/HANDOFF.md`.
3. Run the proportionate verification gates. Never label PLANNED work VERIFIED.
4. Update `docs/STATUS.md`, append a three-line entry to `docs/PROGRESS.md`, and update `docs/MATCHING.md` or `docs/STUCK.md` when applicable.
5. Commit only coherent, verified changes. After a valid commit, create and verify a bundle in `D:\Shasowrun Sega CD Decomp\_backups`. Do not use a `verified-N` label until the pilot match and runtime gates pass.

## Documentation and scratch

Do not add root or `docs/` Markdown/text files without explicit approval. The fixed set is the files already present. Put temporary work under ignored `build/scratch/`; promote reusable scripts into `tools/`.

### Documentation index

Every file directly under `docs/` is listed exactly once here. Update the relevant existing file instead of creating ad-hoc documentation.

| File | Purpose | What to update / trigger |
|---|---|---|
| [`FLAG_EVIDENCE.md`](docs/FLAG_EVIDENCE.md) | Byte evidence for assembler/compiler flags and encoding choices. | Add bounded experiments, selected flags, emitted-byte effects, and rejected alternatives whenever build flags change. |
| [`HANDOFF.md`](docs/HANDOFF.md) | Current checkpoint, exact three-task queue, fixed paths, and active constraints. | Update at every reviewed checkpoint, queue transition, path change, or blocker/constraint change. |
| [`LAYOUT.md`](docs/LAYOUT.md) | Disc/filesystem geometry and bounded component/runtime layout. | Update when offsets, extents, span maps, padding, load addresses, or component boundaries are established or corrected. |
| [`LINKER.md`](docs/LINKER.md) | Link/reinsertion layout decisions and preservation requirements. | Record any linker selection, link layout, relocation behavior, or reinsertion constraint/evidence. |
| [`MATCHING.md`](docs/MATCHING.md) | Exact-match order, comparison rules, and current component/static-gate evidence. | Update when a component, reinsertion, whole-image, or diagnostic comparison is added or its result changes. |
| [`PERMUTER.md`](docs/PERMUTER.md) | Permuter policy and configuration status. | Update only when a compiler/permuter becomes justified; record pins, search scope, reproducibility, and verified result. |
| [`PLAN.md`](docs/PLAN.md) | Milestone scope, accepted decisions, and staged acceptance gates. | Update when scope/decisions change or a gate becomes VERIFIED; never mark runtime/static work interchangeably. |
| [`PRAGMAS.md`](docs/PRAGMAS.md) | Compiler pragma and exceptional assembly/encoding rationale. | Add exact ranges, necessity, readable alternatives, and byte verification whenever an exception is introduced. |
| [`PROGRESS.md`](docs/PROGRESS.md) | Chronological three-line checkpoint entries. | Append one State/Evidence/Next entry at each completed step or correction checkpoint. |
| [`REFERENCE.md`](docs/REFERENCE.md) | Canonical dump/BIOS fingerprints and authoritative address terminology. | Update when a reference input is supplied/validated/corrected or a primary source changes interpretation. |
| [`STATUS.md`](docs/STATUS.md) | Current VERIFIED versus PLANNED facts and vendor-boundary status. | Update after every material verification, failure, runtime/static result, or provenance classification change. |
| [`STUCK.md`](docs/STUCK.md) | Unresolved questions, required evidence, and safest next action. | Add/change/remove rows when an issue appears, its evidence threshold changes, or it is resolved. |
| [`TOOLCHAIN.md`](docs/TOOLCHAIN.md) | Pinned native tools, hashes, licenses, invocations, and runtime setup. | Update when any tool/package/config/version/hash/license or qualified invocation changes. |
| [`WORKFLOW.md`](docs/WORKFLOW.md) | End-to-end source, build, reinsertion, backup, and runtime proof process. | Update when an implemented workflow stage or acceptance procedure changes; preserve the separation of byte and runtime proof. |

## Implemented commands

From the repository, or from any directory with the repository on `PYTHONPATH`:

```powershell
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
```

The tool bootstrap is pinned and project-local. `build-pilot` assembles the maintained source and separately compares it with the canonical ISO slice. `reintegrate` creates the ignored rebuilt disc set, and `gate --static` verifies every static byte/layout property. `tools.run_blastem` targets only the rebuilt CUE; `tools.runtime_probe` captures read-only initial CPU state through the pinned localhost GDB stub. `tools.build_headless_blastem` verifies the separately identified true-headless tool; `tools.qualify_headless_blastem` produces hash-bound raw ConPTY control evidence. `tools.prove_pilot_runtime` performs fixed-budget continuous natural boot/input and overlay identification without emulated-state injection. `tools.compare_sub_observer` records the reset-time main-MMIO timing artifact; its perturbed progress is diagnostic only. A full `gate` fresh-builds pinned Genesis Plus GX, executes the natural input schedule, and validates current overlay and instruction evidence after the static gates; it fails if any required input or runtime proof fails.
