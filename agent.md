# Shadowrun documentation index

Start with [the authoritative matching procedure](docs/definitions.md), check the dated attempt logs, and then select an eligible function from the handoff. The lead reviews each result and dispatches the next action.

## Current matching checkpoint

The 734-byte SRUN_A.P pilot passed the full gate in commit 551ddd6. It predates function-by-function logging. Historical vendor comparisons remain preservation evidence. Newly verified matches are listed here by function ID and dated log entry. Fourteen post-pilot functions are enrolled; the latest is SRUN_S.PRG +0x13A6 (74 bytes).

## Verified functions since the pilot

| CPU | File and entry | Bytes | Maintained source |
|---|---|---:|---|
| main 68000 | SRUN_A.P +0x032C | 30 | [srun_a_interrupt_guard_032c](src/units/srun_a_interrupt_guard_032c.asm) |
| main 68000 | SRUN_A.P +0x0420 | 158 | [srun_a_init_0420](src/units/srun_a_init_0420.asm) |
| main 68000 | SRUN_A.P +0x04BE | 70 | [srun_a_config_04be](src/units/srun_a_config_04be.asm) |
| main 68000 | SRUN_A.P +0x034A | 198 | [srun_a_scene_initializer_034a](src/units/srun_a_scene_initializer_034a.asm) |
| main 68000 | SRUN_A.P +0x18C4 | 76 | [srun_a_script_operand_18c4](src/units/srun_a_script_operand_18c4.asm) |
| main 68000 | SRUN_M.PRG +0x0310 | 56 | [srun_m_ram_clear_0310](src/units/srun_m_ram_clear_0310.asm) |
| main 68000 | SRUN_M.PRG +0x0436 | 34 | [srun_m_startup_counters_0436](src/units/srun_m_startup_counters_0436.asm) |
| main 68000 | SRUN_M.PRG +0x0220 | 184 | [srun_m_startup_init_0220](src/units/srun_m_startup_init_0220.asm) |
| main 68000 | SRUN_M.PRG +0x0458 | 154 | [srun_m_startup_fields_0458](src/units/srun_m_startup_fields_0458.asm) |
| sub 68000 | SRUN_S.PRG +0x0216 | 34 | [srun_s_vector_install_0216](src/units/srun_s_vector_install_0216.asm) |
| sub 68000 | SRUN_S.PRG +0x0166 | 38 | [srun_s_sr_init_0166](src/units/srun_s_sr_init_0166.asm) |
| sub 68000 | SRUN_S.PRG +0x0314 | 114 | [srun_s_table_init_0314](src/units/srun_s_table_init_0314.asm) |
| sub 68000 | SRUN_S.PRG +0x12D2 | 212 | [srun_s_record_expand_12d2](src/units/srun_s_record_expand_12d2.asm) |
| sub 68000 | SRUN_S.PRG +0x13A6 | 74 | [srun_s_tile_expand_13a6](src/units/srun_s_tile_expand_13a6.asm) |

`SRUN_S.PRG` is the Sub-CPU 68000 program at Program-RAM base `$000000` (headerless PRG): it accesses Sub-CPU gate-array registers `$FF8000-$FF81FF` and Program-RAM routines `$5F10/$5F22/$5F3A`, and has no main-CPU relocation header. The other enrolled modules are main 68000 at `$00FF0000`; they access `$A1200E` and carry the copy header. Runtime execution of SRUN_S remains unobserved.

The [2026-11-27 ledger](docs/pre-park-2026-11-27.md) records the attempts and gate. The [function inventory](reference/function_queue.json) lists additional discovered entries; ownership and coverage are reviewed separately.

## Project documents

| File | Purpose | Update when |
|---|---|---|
| [AGENTS.md](AGENTS.md) | Agent entry point, hard rules and command list. | Project-wide instructions or public commands change. |
| [README.md](README.md) | Human entry point and quickstart. | Setup or normal entry points change. |
| [definitions.md](docs/definitions.md) | Authoritative definitions, budgets, model ladder, audit schema and decision history. | User direction, approved revisions or recorded assumptions change. |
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

## Dated attempt logs

- [pre-park-2026-11-26.md](docs/pre-park-2026-11-26.md) — decisions, escalations, attempts, match evidence and retry conditions for 2026-11-26. Add a link on first use of each date. Append a match checkpoint above on every MATCH.

- [pre-park-2026-11-27.md](docs/pre-park-2026-11-27.md) — resumed attempts, outcomes and retry conditions.

## Shared matching records

| Record | What it establishes | When to update |
|---|---|---|
| [Historical receipts](reference/receipts/) | Revision-bound component comparisons and natural pilot trace. | After an enrolled source checkpoint passes the full gate, follow [WORKFLOW.md](docs/WORKFLOW.md) to publish a new set. Preserve previous sets. |
| [Candidate inventory](reference/function_queue.json) | Reproducible direct-control-flow candidates. | Regenerate when the inventory inputs change. Indirect entries require independent evidence. |
| [Queue journal](config/function_queue_attempts.jsonl) and [claim state](config/function_queue_state.json) | Attempt ownership and outcomes in this shared checkout. | Use the queue commands for transitions. Add the interpretation and next hypothesis to the dated ledger. |
