# Status

Use [definitions](definitions.md) and [agent.md](../agent.md) for the procedure and dated audit trail.

## VERIFIED

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. The supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates, two suspected vendor modules).
- Authored matching count is **101 total**: one historical pilot plus 100 post-pilot units; total authored coverage is 11,034 bytes.
- Post-pilot coverage: COM_68.P: 2 units / 532 bytes; SRUN_A.P: 55 units / 4952 bytes; SRUN_M.PRG: 21 units / 2636 bytes; SRUN_S.PRG: 19 units / 1858 bytes; SRUN_X.P: 3 units / 322 bytes. The separate SRUN_A pilot contributes 734 bytes.
- The static whole-disc gate passed for 101 assembled units, preserving 190,418,150 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `40f8d5e2abddc173078383035c804bda69ccf7c1baea7a57a5ef940f978dec89`. Runtime execution of the new functions remains unobserved.
- Overnight continuation from the 29-unit checkpoint: 72 additional matched functions, 7218 bytes. Latest accepted units: SRUN_S.PRG +0xAD6 (98 bytes), SRUN_S.PRG +0x274 (28 bytes), SRUN_S.PRG +0x504 (54 bytes), SRUN_S.PRG +0x4C8 (60 bytes), SRUN_S.PRG +0x153C (90 bytes), SRUN_S.PRG +0x7CA (140 bytes), SRUN_S.PRG +0x13F0 (224 bytes), SRUN_S.PRG +0x167E (232 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.
- Discovery covers runtime pointer tables in all 44 game executables and conservative terminal CFG candidates in unclaimed gaps of the four core executables: 209 plausible tables, 4,805 queued table targets and 127 code-gap entries. Bounded indexed JMP/JSR instruction slots are supported; no qualifying direct indexed site was found in this corpus. Each candidate requires boundary and ownership review; see [DISCOVERY.md](DISCOVERY.md).
- The 5,872-entry candidate queue has 874 journal closures (691 DEDUP_SKIPPED, 94 MATCH, 62 BLOCKED, 27 PARTIAL), 0 active claims, and 5,054 selectable entries: 50 Tier 1, 11 Tier 2 and 4,993 Tier 3. These are candidates, not a complete-function denominator.
- Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not show every enrolled function executing.

## OPEN

- No trustworthy total-function denominator is known. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- SRUN_A.P +0x7DC2 is BLOCKED at park 0: its provisional envelope spans independently called +0x7DD4/+0x7DE2 entries and a reused decimal-formatting core. Retry after direct-call descendants of indirect roots are promoted into the entry map and the narrow wrapper receives separate boundary/ownership review. No source was authored.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Review SRUN_S.PRG +0x618 (242 bytes, Tier 1) after a shared-queue claim; verify the complete CFG, entry/consumer and game-specific data flow.

## Static evidence

The clean source checkpoint `048a49a` passed `python -m tools.doctor --full`: 124 tests, 11 checks, zero warnings and zero failures. The [static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) binds the four handlers, canonical ranges, source hashes, uniqueness counts and [whole-disc receipt](../reference/static-checkpoints/indirect-handlers-2026-11-29/gate.json) to that revision.

Clean overnight source checkpoint `b74f2e0` passed 124 unit tests and all 11 doctor checks with zero warnings or failures. The [overnight static audit](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/evidence.json) binds 10 new matches / 808 bytes to their committed sources and the [whole-disc receipt](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/gate.json). One mixed-entry formatter candidate (+0x7DC2) is preserved BLOCKED at zero parks. The overnight goal remains active; runtime execution remains unobserved.

## Latest canonical gates

- Static gate: VERIFIED as above.
- Full doctor for this source checkpoint passed 124 unit tests and the static gate; zero failures, with only the pre-commit working-tree warning. The following verified commit/bundle checkpoint resolves that warning.
- Runtime execution of the newly matched functions remains unobserved.
