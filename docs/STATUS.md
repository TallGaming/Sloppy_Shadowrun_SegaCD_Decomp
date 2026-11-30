# Status

Use [definitions](definitions.md) and [agent.md](../agent.md) for the procedure and dated audit trail.

## VERIFIED

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. The supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates, two suspected vendor modules).
- Authored matching count is **138 total**: one historical pilot plus 137 post-pilot assembly units; total authored coverage is 13,504 bytes.
- Post-pilot coverage: COM_22.P: 1 unit / 146 bytes; COM_30.P: 1 unit / 36 bytes; COM_31.P: 1 unit / 56 bytes; COM_32.P: 1 unit / 40 bytes; COM_68.P: 2 units / 532 bytes; SRUN_A.P: 72 units / 5,522 bytes; SRUN_M.PRG: 21 units / 2,636 bytes; SRUN_S.PRG: 20 units / 2,100 bytes; SRUN_X.P: 18 units / 1,702 bytes. The separate SRUN_A pilot contributes 734 bytes.
- The static whole-disc gate passed for 138 assembled ranges including the pilot (137 manifest assembly units), preserving 190,415,680 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: b04e4bd877d4de3ff6e1cdf34a94e0e40d874886fec6d28dc2660a9b16ffa082. Runtime execution of the new functions remains unobserved.
- Recent accepted Tier 1 units include SRUN_A.P +0x132A (28 bytes), +0x7D98 (28 bytes), +0x0E68 (36 bytes), +0x0E8C (36 bytes), +0x6D52 (36 bytes), +0x799A (36 bytes), +0xAD04 (38 bytes), +0x79BE (42 bytes), +0x6826 (44 bytes), +0x0E3A (46 bytes), +0xAE92 (46 bytes), and +0x701E (52 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.
- Discovery v6 covers runtime pointer tables in all 44 game executables: 222 pointer tables, 6,065 validated pointer targets, 71 new table-target candidates and 9 code-gap candidates. The current queue has 21,489 entries. Each gap requires 3+ clean instructions ending in RTS/RTE/JMP, explicit incoming call/table-root evidence, and no overlap with any schema-2 Ghidra function-body range. See DISCOVERY.md.
- Function census: fresh Ghidra schema-2 exports cover all 44 game candidates and all 21,479 reported entries. Strict Capstone M68000 decoding accepted all 21,479 entries and complete bodies (338,277 instructions), with zero missing ranges or invalid bodies. Exact-byte grouping yields 3,320 unique body groups; 1,546 groups recur across instances. See [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md) and [function_census.json](../reference/function_census.json). These counts describe exported Ghidra bodies; they do not establish a total-function or game-authored denominator.
- Comparison-only Ghidra maps for `MSCDM.BIN` and `MSCDS.BIN` are recorded in `reference/ghidra_vendor_comparison.json`; raw reports/projects remain under ignored scratch and the modules remain out of candidate generation. At neutral file-relative base 0, Ghidra found 12 and 5 functions, respectively, and compared 21,479 game functions: 0 exact function-span matches and 32 instruction-signature matches. The repeated 14-byte COM forms rank Tier 3 (8 exact byte occurrences; signature in 11 corpus files); exact supplier attribution remains unproved.
- The pre-Ghidra 5,861-entry candidate queue had 895 journal closures (691 DEDUP_SKIPPED, 114 MATCH, 63 BLOCKED, 27 PARTIAL). The refreshed candidate inventory has 21,489 entries and the authoritative queue has 1,593 closed identities (1,369 DEDUP_SKIPPED, 131 MATCH, 66 BLOCKED, 27 PARTIAL), with 0 active claims. These are candidates, not a complete-function denominator.
- Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not show every enrolled function executing.
- Pipeline tooling: allowlisted sync copied and hash-verified 163 managed files; a subsequent parity check passed. It excludes queue journals/state and Git metadata, and refuses to replace divergent append-only ledgers. The incremental cache tracks mtime and SHA-256 for 46 executable inputs; the verified cache seed took 62.96 seconds and the unchanged run took 0.40 seconds with 0/46 binaries re-indexed.

## OPEN

- No trustworthy total-function denominator is known. The strict-validated Ghidra inventory is 21,479 function entries and 3,320 exact-body groups, but entry-root completeness, residual code/data classification, and game/vendor/shared ownership remain unresolved. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- SRUN_A.P +0x7DC2 is BLOCKED at park 0: its provisional envelope spans independently called +0x7DD4/+0x7DE2 entries and a reused decimal-formatting core. Retry after direct-call descendants of indirect roots are promoted into the entry map and the narrow wrapper receives separate boundary/ownership review. No source was authored.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Ghidra vendor comparison found 12 functions in `MSCDM.BIN`, 5 in `MSCDS.BIN`, 0 exact function-span matches and 32 complete instruction-signature matches (two repeated 14-byte MSCDM shapes across COM overlays). The analysis used neutral base 0 because runtime mapping is unresolved; both modules remain preserved and excluded from candidate generation.
- SRUN_A.P +0x7A14 is matched as a 26-byte Tier 1 body with one direct call at +0x6792 in +0x66EC. Code beginning at unclassified +0x79E8 also falls through into the suffix, but that region is not part of the enrolled match. SRUN_A.P +0x132A is now matched as a 28-byte Tier 1 high-byte lookup; it returns a zero-based table index, with zero also used for no match. Caller behavior supports game-specific ownership as an inference. See the 2026-11-30 attempt ledger; field semantics and runtime behavior remain unknown.

- SRUN_A.P +0x7D98 is matched as a 28-byte Tier 1 carry-return comparison. It returns C set iff unsigned $FFBD28 is below D0 masked to 16 bits; all eight direct local callers use BCC. SRUN_M.PRG +0x0436 initializes the value and adjacent SRUN_A helpers adjust/read it. Ownership is inferred from this game-local state flow; runtime and value meaning remain unknown.
- SRUN_A.P +0x0E68 is matched as a 36-byte Tier 1 indexed eight-byte record copy. Three direct calls include one from matched +0x13C8; local buffer scanning supports game-specific ownership as an inference. Runtime and record meaning remain unknown.
- SRUN_A.P +0x0E8C is matched as a 36-byte Tier 1 descriptor-transfer setup that tail-branches to preserved helper +0x3536. Two callers include matched +0x13C8; caller inputs support game-specific ownership as an inference. Runtime and field meaning remain unknown.
- SRUN_A.P +0x6D52 is matched as a 36-byte Tier 1 helper-derived state flag setter. Its sole call is in an executable block outside Ghidra’s exported body ranges; the caller root and runtime reachability remain unverified.

## Static evidence

The clean source checkpoint `048a49a` passed `python -m tools.doctor --full`: 124 tests, 11 checks, zero warnings and zero failures. The [static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) binds the four handlers, canonical ranges, source hashes, uniqueness counts and [whole-disc receipt](../reference/static-checkpoints/indirect-handlers-2026-11-29/gate.json) to that revision.

Clean overnight source checkpoint `b74f2e0` passed 124 unit tests and all 11 doctor checks with zero warnings or failures. The [overnight static audit](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/evidence.json) binds 10 new matches / 808 bytes to their committed sources and the [whole-disc receipt](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/gate.json). One mixed-entry formatter candidate (+0x7DC2) was preserved BLOCKED at zero parks at that checkpoint. Runtime execution of those ten matches remained unobserved.

## Latest canonical gates

- Static gate: VERIFIED as above.
- `python -m tools.doctor --full` passed all 146 unit tests with 0 failures, and its static gate verified 138 assembled ranges including the pilot (137 manifest units), preserving 190,415,680 non-target bytes and the canonical ISO SHA-256 above. Runtime execution of the newly matched functions remains unobserved.
- Runtime execution of the newly matched functions remains unobserved.
