# Status

Use [definitions](definitions.md), [matching history](MATCHING.md) and the [source/document index](../agent.md).

## VERIFIED

Authored matching count is **191 total**; total authored coverage is 16,960 bytes.

191 authored matches = one 734-byte historical pilot + 190 enrolled assembly_units (16,226 bytes), totaling 16,960 authored bytes. The fresh static gate verifies all 191 ranges and preserves 190,412,224 non-target ISO bytes; canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Current gate_receipt.json SHA-256 `f315ac8c31a4cba0bbe6d50e4b33dbd23d0fe4a5a8eafbfd547c0f5f78de4fc9`.

The authoritative shared queue and canonical effective state agree: 1,656 closed identities (1,369 DEDUP_SKIPPED, 184 MATCH, 76 BLOCKED, 27 PARTIAL), zero active claims. Open candidates after the exact queue-next filters: 19,956 total, comprising Tier 1 = 47, Tier 2 = 18, Tier 3 = 19,891. The 21,464-entry inventory yields 21,421 rankable candidates; 1,455 are excluded by current journal closures and 10 by dated-ledger BLOCKED dispositions. Historical closed identities are not a disjoint partition of the current inventory. Six earliest post-pilot units predate queue claims.

- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates, two suspected vendor modules).
- Post-pilot coverage: COM_22.P: 2 units / 200 bytes; COM_30.P: 1 units / 36 bytes; COM_31.P: 2 units / 112 bytes; COM_32.P: 2 units / 88 bytes; COM_33.P: 1 units / 48 bytes; COM_34.P: 2 units / 152 bytes; COM_41.P: 1 units / 72 bytes; COM_50.P: 1 units / 50 bytes; COM_51.P: 1 units / 48 bytes; COM_61.P: 2 units / 118 bytes; COM_65.P: 1 units / 82 bytes; COM_67.P: 1 units / 64 bytes; COM_68.P: 12 units / 892 bytes; SRUN_A.P: 90 units / 6,966 bytes; SRUN_M.PRG: 26 units / 3,104 bytes; SRUN_S.PRG: 22 units / 2,204 bytes; SRUN_X.P: 23 units / 1,990 bytes. The separate pilot contributes 734 bytes.
- Discovery v6 covers runtime pointer tables in all 44 game executables: 222 pointer tables, 6,048 validated pointer targets, 70 new table-target candidates and 9 code-gap candidates. The current queue has 21,464 entries. Each gap requires 3+ clean instructions ending in RTS/RTE/JMP, explicit incoming call/table-root evidence and no overlap with schema-2 Ghidra body ranges. See DISCOVERY.md.
- Function census: fresh Ghidra schema-2 exports cover all 44 game candidates and all 21,479 reported entries. Strict Capstone M68000 decoding accepted all 21,479 entries and complete bodies (338,277 instructions), with zero missing ranges or invalid bodies. Exact-byte grouping yields 3,320 unique body groups; 1,546 groups recur across instances. See [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md) and [function_census.json](../reference/function_census.json). These counts describe exported Ghidra bodies; they do not establish a total-function or game-authored denominator.
- Comparison-only Ghidra maps for `MSCDM.BIN` and `MSCDS.BIN` are recorded in `reference/ghidra_vendor_comparison.json`; raw reports/projects remain under ignored scratch and the modules remain out of candidate generation. At neutral file-relative base 0, Ghidra found 12 and 5 functions, respectively, and compared 21,479 game functions: 0 exact function-span matches and 32 instruction-signature matches. The repeated 14-byte COM forms rank Tier 3 (8 exact byte occurrences; signature in 11 corpus files); exact supplier attribution remains unproved.
- Pipeline tooling: allowlisted sync manages 218 files; queue journals/state and Git metadata stay outside that file sync. Ghidra enrollment checks use actual body blocks. Full inventory/discovery checks validate additive updates, and discovery totals come from their verified output.

## Latest ten enrolled units

All ten rows below are verified by the current receipt SHA-256 `f315ac8c31a4cba0bbe6d50e4b33dbd23d0fe4a5a8eafbfd547c0f5f78de4fc9`; earlier acceptance receipts remain historical evidence in MATCHING.md and immutable checkpoints.

| File | Start | End exclusive | Bytes | Maintained source |
|---|---:|---:|---:|---|
| COM_68.P | 0x21CA | 0x21F6 | 44 | [com_68_stream_state_setup_21ca.asm](../src/units/com_68_stream_state_setup_21ca.asm) |
| COM_68.P | 0x5166 | 0x517C | 22 | [com_68_record_cell_clear_5166.asm](../src/units/com_68_record_cell_clear_5166.asm) |
| COM_68.P | 0x517C | 0x5196 | 26 | [com_68_record_cell_assign_517c.asm](../src/units/com_68_record_cell_assign_517c.asm) |
| COM_68.P | 0x5196 | 0x51B4 | 30 | [com_68_record_cell_assign_if_empty_5196.asm](../src/units/com_68_record_cell_assign_if_empty_5196.asm) |
| COM_68.P | 0x5A8A | 0x5AA8 | 30 | [com_68_record_context_capture_5a8a.asm](../src/units/com_68_record_context_capture_5a8a.asm) |
| COM_68.P | 0xA03A | 0xA05C | 34 | [com_68_related_record_position_a03a.asm](../src/units/com_68_related_record_position_a03a.asm) |
| COM_68.P | 0x8EAC | 0x8ED0 | 36 | [com_68_record_cell_address_8eac.asm](../src/units/com_68_record_cell_address_8eac.asm) |
| COM_68.P | 0x711E | 0x7146 | 40 | [com_68_record_value_dispatch_711e.asm](../src/units/com_68_record_value_dispatch_711e.asm) |
| COM_68.P | 0xACCE | 0xACFA | 44 | [com_68_record_value_pair_sum_acce.asm](../src/units/com_68_record_value_pair_sum_acce.asm) |
| COM_68.P | 0xA6DA | 0xA710 | 54 | [com_68_first_category_value_a6da.asm](../src/units/com_68_first_category_value_a6da.asm) |

Ten Tier 1 units add 360 bytes. Every START/MATCH plus the additional BLOCKED attempt is present in the dated ledger; all 190 enrolled units are indexed in agent.md. Queue expansion is paused; no new attempt was opened during handoff.

## OPEN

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

## Next candidate â€” unclaimed

COM_68.P +0x9E92, Tier 1, 56-byte candidate [0x9E92,0x9ECA), SHA-256 5349b64402ad5aedcc466075bbf20d8af72f67542ad9a37422e8d2c876ed3f62; zero parks, unclaimed. Queue metadata reports one incoming XREF and unique exact bytes/complete signature. Entry/CFG and ownership still require review; ready for review does not authorize reconstruction.

## Latest canonical gates

- Final handoff validation passed: doctor --full (150 tests, 10 checks passed, one expected pre-commit working-tree warning, zero failures), explicit baseline gate --static, candidate-inventory check, discovery check and census check. ISO identity and the current receipt SHA-256 are unchanged. Both queue states have zero active claims; all eleven session attempts have exact journal-event parity. Final commits and new unique full-history bundles are sealed after these checks.
- Runtime qualification remains separate and unobserved for later matches. Historical evidence is retained in MATCHING.md and reference/static-checkpoints/.
