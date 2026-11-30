# Status

Use [definitions](definitions.md) and [agent.md](../agent.md) for the procedure and dated audit trail.

## VERIFIED

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. Supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates and two suspected vendor modules).
- Authored matching count is **27 total**: one historical pilot plus 26 post-pilot units; total authored coverage is 3,722 bytes.
- The static whole-disc gate passed for 27 assembled units, preserving 190,425,462 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `8a1a5050c0583091330199c589c05ca50f11c9bac63287ee0fe7fae649cd3ef1`. Runtime execution of the new handlers was not observed.
- Discovery covers validated runtime pointer tables in all 44 game executables and terminal CFG candidates in unclaimed gaps of the four core executables: 203 plausible tables, 4,776 queued table targets and 392 code-gap entries. Bounded masked/scaled indexed JMP/JSR instruction-slot tables are supported; no qualifying indexed instruction site was found in this corpus. Unknown index bounds remain unresolved. Every candidate requires boundary and ownership review.
- Current indirect-handler batch: +0x60A8 (20 bytes), +0x55F6 (46 bytes); 2 accepted units, 66 bytes. Game-specific classification is inferred from the local dispatch/data paths plus full-corpus uniqueness; no external symbols are available. Shared helper bodies remain preserved.
- COM_50.P +0x0122 is closed BLOCKED: [0x122,0x1EE), 204 bytes, initializer signature in 31 COM overlays, parks 0. Journal and dated ledger agree. Stop Tier 3 template reviews unless new supplier/provenance evidence emerges.
- The 6,108-entry candidate queue has 789 journal closures (691 DEDUP_SKIPPED, 20 MATCH, 51 BLOCKED, 27 PARTIAL), 0 active claims, and 5,291 selectable entries: 200 Tier 1, 17 Tier 2 and 5,074 Tier 3. These are candidates, not a complete-function denominator.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not show all enrolled units executing.

## OPEN

- No trustworthy total-function denominator is known. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Review SRUN_A.P +0x5DC6 (46 bytes, Tier 1) after a shared-queue claim; verify the complete CFG, table consumer and game-specific data flow.

## Latest canonical gates

- Static gate: VERIFIED as above.
- Full doctor: passed 124 unit tests and the static gate for this checkpoint (10 passing checks, one expected pre-commit working-tree warning, zero failures).
- Runtime execution of the new units remains unobserved.
