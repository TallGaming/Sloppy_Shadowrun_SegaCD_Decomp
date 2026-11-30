# Status

Use [definitions](definitions.md) and [agent.md](../agent.md) for the procedure and dated audit trail.

## VERIFIED

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. Supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates and two suspected vendor modules).
- Authored matching count is **29 total**: one historical pilot plus 28 post-pilot units; total authored coverage is 3,816 bytes.
- Post-pilot coverage: COM_68.P: 2 units / 532 bytes; SRUN_A.P: 9 units / 692 bytes; SRUN_M.PRG: 5 units / 666 bytes; SRUN_S.PRG: 9 units / 870 bytes; SRUN_X.P: 3 units / 322 bytes. The separate SRUN_A pilot contributes 734 bytes.
- The static whole-disc gate passed for 29 assembled units, preserving 190,425,368 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `7623d9e9d4e08e7fba91dd6bec551043f1f531e962b6d62b0fd26eafd2ba77eb`. Runtime execution of the new handlers was not observed.
- Discovery covers validated runtime pointer tables in all 44 game executables and terminal CFG candidates in unclaimed gaps of the four core executables: 203 plausible tables, 4,774 queued table targets and 392 code-gap entries. Bounded masked/scaled indexed JMP/JSR instruction-slot tables are supported; no qualifying indexed instruction site was found in this corpus. Unknown index bounds remain unresolved. Every candidate requires boundary and ownership review.
- Current indirect-handler batch: +0x60A8 (20 bytes), +0x55F6 (46 bytes), +0x5DC6 (46 bytes), +0x60D4 (48 bytes); 4 accepted units, 160 bytes. Game-specific classification is inferred from the local dispatch/data paths plus full-corpus uniqueness; no external symbols are available. Shared helper bodies remain preserved.
- COM_50.P +0x0122 is closed BLOCKED: [0x122,0x1EE), 204 bytes, initializer signature in 31 COM overlays, parks 0. Journal and dated ledger agree. Stop Tier 3 template reviews unless new supplier/provenance evidence emerges.
- The 6,106-entry candidate queue has 791 journal closures (691 DEDUP_SKIPPED, 22 MATCH, 51 BLOCKED, 27 PARTIAL), 0 active claims, and 5,289 selectable entries: 198 Tier 1, 17 Tier 2 and 5,074 Tier 3. These are candidates, not a complete-function denominator.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not show all enrolled units executing.

## OPEN

- No trustworthy total-function denominator is known. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Review SRUN_A.P +0x5CC8 (50 bytes, Tier 1) after a shared-queue claim; verify the complete CFG, table consumer and game-specific data flow.

## Static evidence

The clean source checkpoint `048a49a` passed `python -m tools.doctor --full`: 124 tests, 11 checks, zero warnings and zero failures. The [static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) binds the four handlers, canonical ranges, source hashes, uniqueness counts and [whole-disc receipt](../reference/static-checkpoints/indirect-handlers-2026-11-29/gate.json) to that revision.

## Latest canonical gates

- Static gate: VERIFIED as above.
- Full doctor on clean source revision `048a49a`: passed 124 tests and 11 checks, zero warnings and zero failures; its verified full-history bundle contains that revision.
- Runtime execution of the new units remains unobserved.
