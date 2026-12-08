# Function census and authored denominator plan

**Status: ACTIVE — machine census implemented; authored denominator open.** The current report is a reproducible, strict-decoded inventory snapshot, not a completed authored-code denominator. The checkboxes below track implementation and reconciliation separately; do not mark the plan complete until the denominator exit criteria are met.

## What the denominator means

Keep three counts separate:

| Count | Definition | Use |
|---|---|---|
| Function instances | One validated entry per canonical executable file and file-relative entry offset. Identical code copied into two overlays counts twice. | Coverage of executable modules shipped by the game. |
| Unique bodies | Function instances with complete, strict-M68000-valid body ranges grouped only when the ordered range lengths and exact bytes match. | Coverage of distinct exact routines. Mnemonic/signature similarity alone never merges bodies. |
| Game-authored routines | Validated function identities classified as game-authored after known/suspected vendor and shared code are separated. Keep unknown ownership as a separate count. | The project’s authored-code coverage denominator. |

The 44 candidate executables form the primary census scope. `MSCDM.BIN` and `MSCDS.BIN` remain separate comparison-only files; do not silently include them in the authored denominator. If a report later measures all executable code shipped on the disc, label that as a separate 46-file scope.

## Current evidence

At the 2026-11-30 census checkpoint, the fresh Ghidra 12.2 schema-2 run reported 21,479 function records and 59,684 incoming XREFs across the 44 game-candidate files. Strict Capstone M68000 decoding accepted all 21,479 complete bodies (338,277 instructions) with no missing body ranges or decode/count disagreements. Exact-body grouping yields 3,320 byte-identical body groups; 1,546 groups recur, accounting for 18,159 function instances beyond the first in each group. Current operational state (2026-12-01): authoritative shared and canonical queue state agree at 1,721 closed identities (1,369 DEDUP_SKIPPED, 231 MATCH, 94 BLOCKED, 27 PARTIAL), zero active claims. Open after queue-next filters: 19,891 candidates, all Tier 3; Tier 1 = 0 and Tier 2 = 0. The generated inventory has 21,417 entries; historical closed identities are not a disjoint partition of that inventory. Six earliest post-pilot units predate queue claims. Current authored numerator: 244 matched spans / 24,620 bytes, using 241 source files. The authorized continuous Tier-1/Tier-2 run exhausted ready candidates after 21 matches and 16 BLOCKED reviews, including resumed B5EE. Exact authored denominator remains UNKNOWN.

The existing reports use processor ID `68000:BE:32:default`. Ghidra 12.2 maps that language ID to `68040.sla` and describes it as 68040. The project’s Capstone 5.0.7 decoder uses strict M68000 mode. The fresh census accepted all 21,479 entry instructions and every exported body in strict M68000 mode. Keep Ghidra’s broader analysis as discovery evidence; strict M68000 body decoding validates spans but does not prove root completeness or ownership. References: [Ghidra 12.2 processor definition](https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Processors/68000/data/languages/68000.ldefs), [Ghidra FunctionManager API](https://ghidra.re/ghidra_docs/api/ghidra/program/model/listing/FunctionManager.html), [Ghidra AddressSet API](https://ghidra.re/ghidra_docs/api/ghidra/program/model/address/AddressSet.html), and [Capstone 5.0.7 mode definitions](https://github.com/capstone-engine/capstone/blob/5.0.7/bindings/python/capstone/__init__.py).

The original Ghidra export stored the function entry and highest body address as a single envelope. It omitted disjoint body ranges. The schema-2 exporter now writes exact body ranges, body-byte count, and Ghidra instruction count. A fresh 44-file headless run completed as `20261130-110315-7cc3f6d2`; per-file raw reports are retained in ignored scratch, while the hash-bound normalized catalog is committed.

The 2026-12-01 caller-coverage audit found two real BSRs at SRUN_S.PRG +0x07F2/+0x0802 to +0x08A6 despite its zero exported Ghidra incoming-XREF count. Both are in the maintained +0x07CA source unit, itself called by maintained +0x0618. Check source/manifest coverage alongside Ghidra ranges before classifying an entry as unrooted; this evidence reinforces the open root-reconciliation status and does not change the exported-entry count.

### 2026-12-01 denominator reconciliation snapshot

The [read-only audit](../reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.json) binds the canonical inventory, Ghidra catalog, census, source manifest and analysis recipe by SHA-256. It does not infer ownership or promote new function entries. Its [recipe](../reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.py) independently reproduces all 3,320 exact-body groups and checks byte coverage using both interval union and a byte mask.

| Audit fact | Verified count | Limitation |
|---|---:|---|
| Exact body groups occurring once | 1,774 | A unique body can still be generic support code. |
| Body groups recurring across files | 1,543 | Reuse does not establish supplier or authorship. |
| Body groups repeating within one file only | 3 | Entry identities remain separate. |
| Ghidra entries with a decoded incoming BSR/JSR in exported bodies | 10,057 | Static calls do not establish runtime reachability or ownership. |
| Entries with a verified literal runtime pointer | 7,462 | The pointer's consumer still needs review; 262 entries also have decoded calls. |
| Entries with neither of those forms of evidence | 4,222 | Unmodeled callers, branches or computed entry paths may exist. |
| Disjoint Ghidra bodies | 687 | Their enclosing address spans must not substitute for exact body ranges. |
| Union of exported body bytes | 1,355,508 | The catalog's actual body ranges do not overlap each other. This does not prove their function assignments. |
| Bytes outside exported bodies | 741,388 | These include data and unresolved regions, not just undiscovered code. |

The 44 candidate files total 2,096,896 bytes. Decoding their exported bodies found 473 computed call sites and 1,020 computed JMP sites. All in-file, aligned direct-call targets in those exported bodies are already cataloged; this does not account for calls outside the exported bodies.

At source checkpoint `cc3b09d`, the 175 post-pilot source units align with Ghidra as follows: 144 have identical complete body ranges, eight have different body definitions, and 23 have no catalog entry at their maintained start. The historical pilot remains one separately counted legacy source unit, giving 176 authored matches. The audit records the 31 differing/missing source entries for review. These differences do not invalidate the accepted byte matches; they show why the source-unit numerator and Ghidra body model need reconciliation before a coverage ratio is valid.

The union of catalog and post-pilot maintained entry identities is 21,502 at this snapshot. It is a provisional entry inventory, not a game-function total or an established upper bound. Remaining work is to reconcile those source/model differences, review unsupported/computed entry paths, classify residual bytes, and assign game/shared/vendor/unknown ownership with evidence. The exact game-authored denominator remains **UNKNOWN**.

Reproduce on the audit checkpoint's input revision:

```powershell
python reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.py --check
```

The artifact is immutable. A changed manifest or catalog requires a new dated audit rather than replacing this snapshot.

## Steps and completion record

1. [x] **Scope and counting rules — COMPLETE.** Use the three definitions above; preserve per-overlay identities and separate vendor/shared/unknown ownership.
2. [x] **Exact Ghidra body export — COMPLETE.** `tools/ghidra/ExportFunctionMetadata.java` emits schema-2 disjoint body ranges. `tools.ghidra_discover` validates and imports those ranges while continuing to accept older schema-1 reports. The hash-bound 2026-11-30 run contains one report for each of the 44 candidate files.
3. [x] **Reproducible census report — COMPLETE.** `python -m tools.function_census` reads canonical ISO extents, checks inventory hashes, validates function entries and exact body ranges, groups complete exact bodies, and writes `reference/function_census.json`. `--check` rebuilds and compares the report. The report remains explicitly provisional about ownership and denominator closure.
4. [x] **Strict M68000 full-body validation — COMPLETE FOR EXPORTED BODIES.** The fresh reports contain 21,479 complete bodies; Capstone M68000 decoding accepted all bodies and 338,277 instructions, with zero missing ranges, invalid bodies, or instruction-count disagreements. This validates the exported spans, not the completeness of Ghidra's roots or its function model. Do not repair a Ghidra boundary automatically from a future decoder disagreement.
5. [ ] **Entry-root and residual-code reconciliation — PARTIAL.**
   - [x] Discovery is implemented and `python -m tools.queue_discovery --check` passes: direct calls, 222 pointer tables, 6,019 validated table targets, and 9 Discovery v6 code-gap candidates are represented. New gaps require three valid linear instructions ending in RTS/RTE/JMP, explicit incoming call/table-root evidence, and no overlap with any schema-2 Ghidra body range.
   - [ ] Review computed dispatches, roots and each gap candidate; classify remaining executable bytes as function body, data, or unresolved; supplement static roots with emulator-observed PCs. Runtime traces count as positive reachability evidence only. Do not infer absence from an unobserved PC.
6. [ ] **Overlay identity, exact deduplication, and ownership — PARTIAL.** Per-file instances and exact body groups are now reported; signature-only matches remain separate. Remaining work: classify each identity as game-authored, confirmed/suspected vendor or shared, or unknown. Preserve suspected vendor modules and shared templates.
7. [ ] **Publish the denominator — NOT COMPLETE.** Publish the validated instance count, exact unique-body count, confirmed game-authored count, and unresolved ownership/code counts. The authored coverage ratio is valid only when its numerator and denominator use the same identity rule. If any executable code or ownership remains unresolved, publish a bounded count and keep the exact denominator open.

### Denominator exit criteria

The plan can be marked complete only when the report ties every included identity to (1) an independently supported entry, (2) a reviewed exact body boundary, (3) code/data classification, and (4) an ownership class. Publish both the 44-file game-module scope and any broader 46-file comparison scope separately. Until then, **21,479 is the current Ghidra function-record count, not the total number of game functions**; `GAME_AUTHORED_DENOMINATOR=UNKNOWN` is the correct status.

## Census evidence and commands

- Current machine inventory: [Ghidra function discovery](../reference/ghidra_function_discovery.json), schema 2.
- Current generated census: [function census report](../reference/function_census.json), status `RECONCILIATION_REQUIRED` and authored denominator `OPEN`.
- Candidate roots and limitations: [DISCOVERY.md](DISCOVERY.md).
- Run `python -m tools.function_census` to regenerate the report; run `python -m tools.function_census --check` to verify it against the current canonical ISO, inventory, manifest, and Ghidra catalog.
- Run `python -m tools.ghidra_discover` and import that run’s reports before expecting exact body ranges. Ghidra scratch projects and raw reports stay under ignored `build/scratch/ghidra/`.

The final denominator is not “every instruction Ghidra can decode.” A counted function needs an independently supported entry, a reviewed boundary/body, strict M68000-valid instructions, and an ownership classification if it enters the authored denominator.
