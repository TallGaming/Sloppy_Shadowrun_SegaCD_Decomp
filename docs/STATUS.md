# Status

Use [definitions](definitions.md), [matching history](MATCHING.md) and [source index](../agent.md).

## VERIFIED

Authored matching count is **238 total**; total authored coverage is 24,244 bytes.

238 authored matches: one 734-byte pilot and 237 assembly units, totaling 24,244 bytes. This autonomous run adds 21 matches / 4,764 bytes. Static gate preserves 190,404,940 non-target ISO bytes and verifies SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; receipt `3116ee4131ebf7924ef8a7440ce62dfb52e67cf160fd3aa90a862049ad2689a7`. Ownership inferred; runtime unobserved; game-authored denominator unknown. Preserve suspected vendor and shared code.

## Latest fifteen enrolled units

| File | Start | End exclusive | Bytes | Maintained source |
|---|---:|---:|---:|---|
| COM_68.P | 0x7A6A | 0x7B74 | 266 | [com-68-selected-record-panel-draw-7a6a](../src/units/com_68_selected_record_panel_draw_7a6a.asm) |
| COM_68.P | 0x21F6 | 0x2322 | 300 | [com-68-grid-view-origin-init-21f6](../src/units/com_68_grid_view_origin_init_21f6.asm) |
| COM_68.P | 0xB9C2 | 0xBB66 | 420 | [com-68-record-axis-step-with-rollback-b9c2](../src/units/com_68_record_axis_step_with_rollback_b9c2.asm) |
| COM_68.P | 0x9C76 | 0x9E42 | 460 | [com-68-grid-cursor-input-9c76](../src/units/com_68_grid_cursor_input_9c76.asm) |
| COM_68.P | 0x9956 | 0x9B3C | 486 | [com-68-grid-cursor-live-or-stream-9956](../src/units/com_68_grid_cursor_live_or_stream_9956.asm) |
| COM_68.P | 0x2B80 | 0x2D6A | 490 | [com-68-grid-scene-stream-setup-2b80](../src/units/com_68_grid_scene_stream_setup_2b80.asm) |
| COM_68.P | 0x95E2 | 0x9864 | 642 | [com-68-record-directional-input-95e2](../src/units/com_68_record_directional_input_95e2.asm) |
| SRUN_A.P | 0xAE7A | 0xAE92 | 24 | [srun-a-selection-row-buffer-reset-ae7a](../src/units/srun_a_selection_row_buffer_reset_ae7a.asm) |
| SRUN_A.P | 0x7D64 | 0x7D7E | 26 | [srun-a-selection-marker-setup-7d64](../src/units/srun_a_selection_marker_setup_7d64.asm) |
| SRUN_A.P | 0x7D7E | 0x7D98 | 26 | [srun-a-compact-selection-marker-setup-7d7e](../src/units/srun_a_compact_selection_marker_setup_7d7e.asm) |
| SRUN_M.PRG | 0x4184 | 0x41D6 | 82 | [srun-m-mask-sequence-record-setup-4184](../src/units/srun_m_mask_sequence_record_setup_4184.asm) |
| SRUN_M.PRG | 0x4470 | 0x44C2 | 82 | [srun-m-resource-sequence-record-setup-4470](../src/units/srun_m_resource_sequence_record_setup_4470.asm) |
| COM_68.P | 0x467A | 0x46B0 | 54 | [com-68-record-descriptor-dispatch-467a](../src/units/com_68_record_descriptor_dispatch_467a.asm) |
| COM_68.P | 0x8A10 | 0x8A46 | 54 | [com-68-grid-record-descriptor-dispatch-8a10](../src/units/com_68_grid_record_descriptor_dispatch_8a10.asm) |
| COM_68.P | 0xB5EE | 0xB690 | 162 | [com-68-related-record-view-setup-b5ee](../src/units/com_68_related_record_view_setup_b5ee.asm) |

## OPEN

- COM_70.P +0xA582, COM_71.P +0xA50A, COM_72.P +0xA51E and COM_73.P +0xA51A remain BLOCKED at zero parks: reviewed generic callback/timer/animation interfaces lack distinguishing game-specific producer or attributable supplier boundaries. Preserve wrappers and helpers; retry triggers are in STUCK.md and the dated ledger.

- COM_68.P +0x2604 is BLOCKED at zero parks for suspected shared-template provenance; see STUCK.md and dated ledger for the comparison and observable retry trigger.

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

Authoritative queue: 1,721 closed identities (1,369 DEDUP_SKIPPED, 231 MATCH, 94 BLOCKED, 27 PARTIAL), 0 active claims. After filters 19,891 open: Tier 1 = 0, Tier 2 = 0, Tier 3 = 19,891. Generated inventory has 21,417 entries; historical closures are not a disjoint partition.

Tier 1/2 ready candidates exhausted. Tier 3 and prior provenance blockers remain preserved; no all-game completion claim.

Per-unit explicit static gates passed. Full doctor passed 150 tests and static gate; discovery and census checks passed (dated ledger). Runtime remains unobserved.

## Code mapping — 2026-12-02

Assembly matching and claims paused. Stage f generated and verified by full doctor/static ISO gate and code-map --check. {'branch_in': 1059, 'function': 21563, 'indirect_target': 0, 'interrupt': 0, 'overlay_entry': 0, 'resume_point': 236, 'table_target': 0} entries; {'RESOLVED': 0, 'UNRESOLVED': 1495} indirect sites. Full per-image unknown-byte counts and retry reasons: [code-map brief](CODE_MAP_BRIEF.md), [map](../reference/code_map.json), [ledger](code-map-2026-12-02.md). Recompiler recipe remains partial.

## Public assembly handoff — 2026-12-02

Publication preserves all 238 authored units / 24,244 bytes and the partial
mapping checkpoint. README now explains 3,320 exact-distinct bodies / 222 done /
3,098 left and the shared-engine scope limit. See [ASM_HANDOFF](ASM_HANDOFF.md)
and [publication audit](PUBLICATION.md). Full doctor (169 tests), explicit static
ISO gate, map/export checks, queue/census checks, and six historical receipts
passed. Census completeness and game-authored ownership remain unresolved.
No original media, BIOS, extracted modules, raw captures, or dependency binaries
are included. No new matching or runtime execution is claimed.
