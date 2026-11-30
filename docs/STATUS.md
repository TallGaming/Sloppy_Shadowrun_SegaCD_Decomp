# Status

Use [definitions](definitions.md) and [agent.md](../agent.md) for the procedure and dated audit trail.

## VERIFIED

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. The supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates, two suspected vendor modules).
- Authored matching count is **122 total**: one historical pilot plus 121 post-pilot assembly units; total authored coverage is 12,948 bytes.
- Post-pilot coverage: COM_22.P: 1 unit / 146 bytes; COM_30.P: 1 unit / 36 bytes; COM_31.P: 1 unit / 56 bytes; COM_32.P: 1 unit / 40 bytes; COM_68.P: 2 units / 532 bytes; SRUN_A.P: 56 units / 4,966 bytes; SRUN_M.PRG: 21 units / 2,636 bytes; SRUN_S.PRG: 20 units / 2,100 bytes; SRUN_X.P: 18 units / 1,702 bytes. The separate SRUN_A pilot contributes 734 bytes.
- The static whole-disc gate passed for 122 assembled units, preserving 190,416,236 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `d8e3206da57299e6baf4ee444c596b477c6e680e3b20309a13e4da23c6e45c9f`. Runtime execution of the new functions remains unobserved.
- Overnight continuation from the 29-unit checkpoint: 93 additional matched functions, 9,132 bytes. Latest accepted units: SRUN_X.P +0x3A6E (94 bytes), SRUN_X.P +0x3F76 (126 bytes), SRUN_X.P +0x39AA (144 bytes), SRUN_X.P +0x3628 (294 bytes), COM_22.P +0xA570 (146 bytes), COM_30.P +0xA562 (36 bytes), COM_31.P +0xA4DE (56 bytes), COM_32.P +0xA512 (40 bytes), and SRUN_A.P +0x7DB4 (14 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.
- Discovery covers runtime pointer tables in all 44 game executables and conservative terminal CFG candidates in unclaimed gaps of the four core executables: 222 pointer tables, 6,065 validated pointer targets, 71 new table-target candidates and 70 code-gap candidates. Bounded indexed JMP/JSR instruction slots are supported; no qualifying direct indexed site was found in this corpus. Each candidate requires boundary and ownership review; see [DISCOVERY.md](DISCOVERY.md).
- The pre-Ghidra 5,861-entry candidate queue had 895 journal closures (691 DEDUP_SKIPPED, 114 MATCH, 63 BLOCKED, 27 PARTIAL). The expanded catalog now has 21,567 entries and 896 journal closures (691 DEDUP_SKIPPED, 115 MATCH, 63 BLOCKED, 27 PARTIAL), with 0 active claims. Current ranking reports 135 Tier 1, 22 Tier 2 and 21,367 Tier 3 candidates. These are candidates, not a complete-function denominator.
- Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not show every enrolled function executing.

## OPEN

- No trustworthy total-function denominator is known. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- SRUN_A.P +0x7DC2 is BLOCKED at park 0: its provisional envelope spans independently called +0x7DD4/+0x7DE2 entries and a reused decimal-formatting core. Retry after direct-call descendants of indirect roots are promoted into the entry map and the narrow wrapper receives separate boundary/ownership review. No source was authored.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Ghidra 12.2 and Temurin JDK 25.0.5.1 are installed outside Git in Ubuntu WSL. The ignored local path config points to `analyzeHeadless`; all scratch projects/reports are under ignored `build/scratch/ghidra/`. The completed pass covered 44 game executables and exported 21,479 functions with 59,684 incoming XREFs; 20,487 function candidates were imported. After enrolling SRUN_A.P +0x7DB4, 21,567 candidates remain, with 135 Tier 1, 22 Tier 2 and 21,367 Tier 3. Import did not change the journal; the later MATCH is recorded in the dated ledger. Spans and XREFs are discovery evidence only; boundary and authorship require review.
- Review the next Ghidra-ranked Tier 1, SRUN_A.P +0x7AC8 (16 bytes); verify its complete CFG, digit-table data flow, and already matched caller at +0x7A2E.

## Static evidence

The clean source checkpoint `048a49a` passed `python -m tools.doctor --full`: 124 tests, 11 checks, zero warnings and zero failures. The [static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) binds the four handlers, canonical ranges, source hashes, uniqueness counts and [whole-disc receipt](../reference/static-checkpoints/indirect-handlers-2026-11-29/gate.json) to that revision.

Clean overnight source checkpoint `b74f2e0` passed 124 unit tests and all 11 doctor checks with zero warnings or failures. The [overnight static audit](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/evidence.json) binds 10 new matches / 808 bytes to their committed sources and the [whole-disc receipt](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/gate.json). One mixed-entry formatter candidate (+0x7DC2) is preserved BLOCKED at zero parks. The overnight goal remains active; runtime execution remains unobserved.

## Latest canonical gates

- Static gate: VERIFIED as above.
- Full doctor passed 133 unit tests and all 11 checks with zero warnings or failures at canonical commit `7170655`; it also passed the 122-unit static whole-disc gate. The verified full-history bundle contains `HEAD`.
- Runtime execution of the newly matched functions remains unobserved.
