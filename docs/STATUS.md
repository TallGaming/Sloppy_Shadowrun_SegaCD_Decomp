# Status

Use [definitions](definitions.md), [matching history](MATCHING.md) and [source index](../agent.md).

## VERIFIED

Authored matching count is **206 total**; total authored coverage is 18,128 bytes.

206 authored matches = one 734-byte historical pilot + 205 enrolled assembly_units (17,394 bytes), totaling 18,128 authored bytes. The fresh static gate verifies all 206 ranges and preserves 190,411,056 non-target ISO bytes; canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Current gate_receipt.json SHA-256 `951863b3846d4062e09a5a4dbff1294170c97b4e856768f27fee47a1ce4041ae`.

The authoritative shared queue and canonical effective state agree: 1,673 closed identities (1,369 DEDUP_SKIPPED, 199 MATCH, 78 BLOCKED, 27 PARTIAL), zero active claims. Open candidates after queue-next filters: 19,939 total, Tier 1 = 30, Tier 2 = 18, Tier 3 = 19,891. Candidate inventory has 21,449 entries; historical closed identities do not form a disjoint partition of it. Six earliest assembly units predate queue claims.

Post-pilot coverage: COM_22.P: 2 units / 200 bytes; COM_30.P: 1 units / 36 bytes; COM_31.P: 2 units / 112 bytes; COM_32.P: 2 units / 88 bytes; COM_33.P: 1 units / 48 bytes; COM_34.P: 2 units / 152 bytes; COM_41.P: 1 units / 72 bytes; COM_50.P: 1 units / 50 bytes; COM_51.P: 1 units / 48 bytes; COM_61.P: 2 units / 118 bytes; COM_65.P: 1 units / 82 bytes; COM_67.P: 1 units / 64 bytes; COM_68.P: 27 units / 2,060 bytes; SRUN_A.P: 90 units / 6,966 bytes; SRUN_M.PRG: 26 units / 3,104 bytes; SRUN_S.PRG: 22 units / 2,204 bytes; SRUN_X.P: 23 units / 1,990 bytes. The separate pilot contributes 734 bytes.

Current 15-match task: 15 new verified matches / 1168 bytes from baseline 191; 2 additional BLOCKED closures at zero parks. Requested target 206 is complete.

## Current task enrolled units

| File | Start | End exclusive | Bytes | Maintained source |
|---|---:|---:|---:|---|
| COM_68.P | 0x9E92 | 0x9ECA | 56 | [com_68_record_cell_selection_validate_9e92.asm](../src/units/com_68_record_cell_selection_validate_9e92.asm) |
| COM_68.P | 0xB3E | 0xB7A | 60 | [com_68_record_grid_border_run_0b3e.asm](../src/units/com_68_record_grid_border_run_0b3e.asm) |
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

- COM_68.P:[0x2D74,extent-pending) remains BLOCKED: PROVENANCE / COM_68.P complete Tier 1 body [0x2D74,0x2DB0), 60 bytes, SHA-256 b58b621b0bc64cbf914f68065764d76d728706c98298c5bec4225bde72fbb609. Eleven strict instructions; back-edge polls A1200F bit zero, terminal RTS at 2DAE. Three decoded calls 2B9A/2BAA/2BBA in table-rooted 2B80 (pointer 17CE) pass words FFC00A/C/E and fixed destinations A0000/9B000/B0000. Candidate publishes D0 and A1 through FFC354/358, sets FFC352 bit zero and FFC422, then invokes preserved helpers 0236/31D0/00EA. This generic transfer/mailbox handshake lacks a reviewed distinguishing resource producer or attributable supplier boundary. Preserve candidate and helpers; no source authored or manifest enrollment; zero parks. Retry trigger: PROVENANCE / game-specific mailbox/resource producer or supplier attribution / independent protocol/source evidence distinguishes authorship / recheck FFC00A/C/E producers and FFC352..35B consumer only after changed evidence.
- COM_68.P:[0x1B36,extent-pending) remains BLOCKED: PROVENANCE / COM_68.P complete Tier 1 body [0x1B36,0x1B88), 82 bytes, SHA-256 f849a406637cd156d5a2bc70afccf542549b4c1de6dc7954c210060337d97c08. Fourteen strict instructions, A1200F polling back-edge, terminal RTS 1B86. Canonical command pointer at 1782 roots it in 161E..17EE dispatcher table. Candidate clears input FFC414, publishes D0.w at FFC354, clears FFC356, sets FFC358 to fixed destination 90000, sets FFC352 bit zero and FFC422, calls preserved 0236/31D0/00EA/15BC and sets FFC415 to FF. Related 2D74 is separately blocked; bodies differ, so this is a substantive provenance review rather than exact dedup. Command-table root and unique bytes do not distinguish this generic hardware/mailbox transfer handshake from supplier support. No game-specific source resource/producer or attributable supplier boundary established. Preserve all bytes, no source authored/enrollment, zero parks. Retry trigger: PROVENANCE / distinguishing resource/mailbox producer or attributable source boundary / independent game-specific protocol or supplier evidence / recheck FFC354..35B and 90000 consumer after changed evidence.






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

Game-specific ownership remains inferred. Field/helper/supplier meanings and runtime execution of later units remain unknown; historical pilot traces do not bind this current receipt. The game-authored denominator remains UNKNOWN. Preserve MSCDM.BIN, MSCDS.BIN and Tier 3 shared/templates. SRUN_A.P +0x6D76 specifically retains unknown caller root, field/helper/resource meanings and runtime.


## Next candidate — unclaimed

COM_68.P +0x4256, Tier 1, 108 bytes, SHA-256 af9cc6fe008f5316ec064065b26e1ecbdc727ea26820285a74b39f5f10ebdf68; unclaimed. Entry/CFG and ownership require review before source reconstruction.

## Latest canonical gates

Batch validation passed: doctor --full (150 tests, zero failures; expected pre-commit working-tree warning), explicit per-unit static gates, candidate-inventory check, discovery check and census check. Runtime remains unobserved.

Game-specific ownership remains inferred. Field/helper/supplier meanings and runtime execution of later units remain unknown; historical pilot traces do not bind the current receipt. Game-authored denominator UNKNOWN. Preserve MSCDM.BIN, MSCDS.BIN and multi-overlay shared/template routines.
