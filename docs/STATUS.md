# Status

Use [definitions](definitions.md), [matching history](MATCHING.md) and [source index](../agent.md).

## VERIFIED

Authored matching count is **217 total**; total authored coverage is 19,480 bytes.

217 authored matches: one 734-byte pilot and 216 assembly units, totaling 19,480 bytes. Eleven current-session COM_68.P units add 1,352 bytes. Static gate preserves 190,409,704 non-target ISO bytes and verifies SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt `2766d3570e519bf10d041f085ac49387c0f4842108e361bdc3d4fc38d30149d7`. Ownership inferred; runtime unobserved; game-authored denominator unknown. Preserve suspected vendor and shared code.

See the dated ledger for per-unit evidence and the current queue for remaining candidates.

## Prior fifteen enrolled units

All fifteen rows are verified by the current gate receipt SHA-256 `2766d3570e519bf10d041f085ac49387c0f4842108e361bdc3d4fc38d30149d7`; per-attempt acceptance receipts in the dated sections of MATCHING.md remain historical evidence.

| File | Start | End exclusive | Bytes | Maintained source |
|---|---:|---:|---:|---|
| COM_68.P | 0x9E92 | 0x9ECA | 56 | [com_68_record_cell_selection_validate_9e92.asm](../src/units/com_68_record_cell_selection_validate_9e92.asm) |
| COM_68.P | 0x0B3E | 0x0B7A | 60 | [com_68_record_grid_border_run_0b3e.asm](../src/units/com_68_record_grid_border_run_0b3e.asm) |
| COM_68.P | 0x8346 | 0x8382 | 60 | [com_68_record_pool_category_cleanup_8346.asm](../src/units/com_68_record_pool_category_cleanup_8346.asm) |
| COM_68.P | 0x9210 | 0x9250 | 64 | [com_68_selected_record_cell_setup_9210.asm](../src/units/com_68_selected_record_cell_setup_9210.asm) |
| COM_68.P | 0x8A48 | 0x8A8C | 68 | [com_68_selected_record_empty_cell_setup_8a48.asm](../src/units/com_68_selected_record_empty_cell_setup_8a48.asm) |
| COM_68.P | 0xAC64 | 0xACB0 | 76 | [com_68_mode_four_record_value_ac64.asm](../src/units/com_68_mode_four_record_value_ac64.asm) |
| COM_68.P | 0x238E | 0x23DC | 78 | [com_68_record_snapshot_stream_resume_238e.asm](../src/units/com_68_record_snapshot_stream_resume_238e.asm) |
| COM_68.P | 0x8ED0 | 0x8F1E | 78 | [com_68_packed_record_list_dispatch_8ed0.asm](../src/units/com_68_packed_record_list_dispatch_8ed0.asm) |
| COM_68.P | 0x9434 | 0x9482 | 78 | [com_68_record_state_four_continuation_9434.asm](../src/units/com_68_record_state_four_continuation_9434.asm) |
| COM_68.P | 0x46B0 | 0x4702 | 82 | [com_68_record_snapshot_restore_46b0.asm](../src/units/com_68_record_snapshot_restore_46b0.asm) |
| COM_68.P | 0xA4D4 | 0xA52A | 86 | [com_68_saved_cell_record_setup_a4d4.asm](../src/units/com_68_saved_cell_record_setup_a4d4.asm) |
| COM_68.P | 0x7652 | 0x76AA | 88 | [com_68_selected_record_triplet_index_7652.asm](../src/units/com_68_selected_record_triplet_index_7652.asm) |
| COM_68.P | 0x8382 | 0x83DE | 92 | [com_68_packed_grid_state_load_8382.asm](../src/units/com_68_packed_grid_state_load_8382.asm) |
| COM_68.P | 0xA7FE | 0xA862 | 100 | [com_68_mode_pair_record_values_a7fe.asm](../src/units/com_68_mode_pair_record_values_a7fe.asm) |
| COM_68.P | 0xABFE | 0xAC64 | 102 | [com_68_mode_four_decoded_values_abfe.asm](../src/units/com_68_mode_four_decoded_values_abfe.asm) |

## OPEN

- COM_68.P +0x2D74 and +0x1B36 remain BLOCKED at zero parks for provenance: generic transfer/mailbox handshakes lack distinguishing resource-producer or supplier evidence. Preserve both routines and helpers. Exact extents, hashes and observable retry triggers are in STUCK.md and the dated ledger.

- COM_68.P +0x18F6 is BLOCKED at zero parks for provenance. Its rooted stream command registers an input-wait callback, but the reviewed handshake does not establish a distinguishing game-specific protocol or supplier boundary. Preserve it until the STUCK.md retry trigger changes.

- COM_66.P +0xA506 is BLOCKED at zero parks for provenance. Its 30-byte wrapper registers an RTS-only callback and invokes generic initialization helpers; the verified table entry does not establish a distinguishing game-specific protocol or supplier boundary. Preserve it and its helpers until the STUCK.md trigger changes.

- COM_51.P +0xA4F2 is BLOCKED at zero parks for provenance. Its 52-byte default record setup has a verified table entry, but uses common callback address +0x8AD2 and a payload prefix recurring across 32 files; no distinguishing game-specific producer or attributable source boundary was established. Preserve it until the STUCK.md trigger changes.

- COM_50.P +0x3A7C, +0xA8BE and +0xA930 are BLOCKED at zero parks for provenance. Their unique bodies implement display-word transfer or indexed buffer expansion, with no reviewed game-specific producer or attributable supplier boundary. All three and their related helpers remain preserved; retry triggers are in STUCK.md and the dated ledger.

- COM_50.P +0xA7CE is BLOCKED at zero parks for provenance. Its unique 18-byte conditional rendering wrapper has seven static call references, but the reviewed render interface and buffers do not establish game-authored ownership or attributable supplier boundaries. Preserve it and both helpers until rooted producer/source evidence changes the trigger; see STUCK.md and the dated ledger.

- SRUN_X.P +0x03F6 is BLOCKED at zero parks for provenance. Its generic sixteen-word hardware-transfer interface and four-group buffer caller do not yet establish game-authored ownership. Preserve both until source-boundary or game-specific producer evidence changes the trigger; see STUCK.md and the dated ledger.

- SRUN_A.P +0x5966 is BLOCKED at zero parks pending disjoint-range source/manifest/reinsertion support that preserves two six-byte gaps. Its dispatch-table root is confirmed, strengthening the static entry evidence for matched +0x5B44; runtime and field meanings remain unknown. See STUCK.md and the dated ledger.

- SRUN_A.P +0x68DC is BLOCKED at zero parks: its only supported entry is an internal BEQ from +0x66EC, with no independent call/pointer identified. Preserve it until an independent entry or corrected enclosing CFG is established; see STUCK.md and the 2026-12-01 ledger.

- No trustworthy total-function denominator is known. The strict-validated Ghidra inventory is 21,479 function entries and 3,320 exact-body groups, but entry-root completeness, residual code/data classification, and game/vendor/shared ownership remain unresolved. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- SRUN_A.P +0x7DC2 is BLOCKED at park 0: its provisional envelope spans independently called +0x7DD4/+0x7DE2 entries and a reused decimal-formatting core. Retry after direct-call descendants of indirect roots are promoted into the entry map and the narrow wrapper receives separate boundary/ownership review. No source was authored.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Ghidra vendor comparison found 12 functions in `MSCDM.BIN`, 5 in `MSCDS.BIN`, 0 exact function-span matches and 32 complete instruction-signature matches (two repeated 14-byte MSCDM shapes across COM overlays). The analysis used neutral base 0 because runtime mapping is unresolved; both modules remain preserved and excluded from candidate generation.

Game-specific ownership remains inferred. Field/helper/supplier meanings and runtime execution of later units remain unknown; historical pilot traces do not bind this static receipt. Game-authored denominator UNKNOWN. Preserve MSCDM.BIN, MSCDS.BIN and multi-overlay shared/template routines. SRUN_A.P +0x6D76 retains unknown caller root and runtime.

## Queue and gates

1,685 closed / zero active; 19,927 open after filters: Tier 1 = 18, Tier 2 = 18, Tier 3 = 19,891. Next ready candidate is COM_68.P +0x94CE, 172 bytes [0x94CE,0x957A), SHA-256 `cf77322349048c26567d7d4a56f9212e0a9a63e0a5a4f9d636f1d011aa2eba6b`; verify history, CFG and ownership. B5EE was interrupted and closed BLOCKED at user request; reconsider on authorized resume.

Full doctor passed 150 tests; explicit static gate passed with canonical ISO SHA-256 and current receipt above. Runtime remains unobserved.

## Current session units

Each unit passed the static whole-disc gate; current receipt SHA-256 `2766d3570e519bf10d041f085ac49387c0f4842108e361bdc3d4fc38d30149d7`.

| File | Range (end exclusive) | Bytes | Source |
|---|---|---:|---|
| COM_68.P | 0x4256–0x42C2 | 108 | [com-68-stream-record-init-4256](../src/units/com_68_stream_record_init_4256.asm) |
| COM_68.P | 0x23DC–0x244E | 114 | [com-68-stream-transition-23dc](../src/units/com_68_stream_transition_23dc.asm) |
| COM_68.P | 0x2E14–0x2E86 | 114 | [com-68-grid-record-init-2e14](../src/units/com_68_grid_record_init_2e14.asm) |
| COM_68.P | 0x9FC6–0xA03A | 116 | [com-68-linked-record-init-9fc6](../src/units/com_68_linked_record_init_9fc6.asm) |
| COM_68.P | 0xA144–0xA1BA | 118 | [com-68-selected-linked-record-init-a144](../src/units/com_68_selected_linked_record_init_a144.asm) |
| COM_68.P | 0x8F1E–0x8F96 | 120 | [com-68-record-stream-select-8f1e](../src/units/com_68_record_stream_select_8f1e.asm) |
| COM_68.P | 0x83E2–0x845E | 124 | [com-68-grid-stream-init-83e2](../src/units/com_68_grid_stream_init_83e2.asm) |
| COM_68.P | 0x76FA–0x777C | 130 | [com-68-selected-list-input-76fa](../src/units/com_68_selected_list_input_76fa.asm) |
| COM_68.P | 0x77FC–0x787E | 130 | [com-68-counted-list-input-77fc](../src/units/com_68_counted_list_input_77fc.asm) |
| COM_68.P | 0x8D74–0x8DF6 | 130 | [com-68-grid-coordinate-run-8d74](../src/units/com_68_grid_coordinate_run_8d74.asm) |
| COM_68.P | 0x8958–0x89EC | 148 | [com-68-stream-record-state-8958](../src/units/com_68_stream_record_state_8958.asm) |
