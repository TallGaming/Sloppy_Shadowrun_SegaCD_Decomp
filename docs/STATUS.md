# Status

Use [definitions](definitions.md) and the [document index](../agent.md) for current rules and the dated audit trail.

## VERIFIED

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. Four supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; the comparison corpus contains 46 hash-verified executable-bearing files (44 game candidates, two suspected vendor modules).
- Authored matching count is **26 total**: one historical pilot plus 25 post-pilot units; total authored coverage is 3,676 bytes.
- The static whole-disc gate passed for 26 assembled units, preserving 190,425,508 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `dde6eccd3af50ff09ffb0cfce54d2ef4fd2ff39682eee8d3e0aa90d2ed42e9f9`. Runtime execution of the new handler was not observed.
- Discovery now covers validated absolute runtime pointer tables in all 44 game executables and terminal CFG candidates in unclaimed gaps of the four core executables. The current inventory records 203 plausible pointer tables, 4,777 queued table targets and 392 code-gap entries. Bounded masked/scaled indexed JMP/JSR instruction-slot tables are supported; no qualifying indexed instruction site was found in this corpus. Unknown index bounds remain unresolved. All entries require manual boundary and ownership review.
- The recovered +0x60A8 table handler has exact bytes and a complete aligned mnemonic/size signature unique across all 46 comparison files. Its table membership, consumer and state-field path support a game-specific handler classification as an inference from binary evidence; external ownership symbols are unavailable.
- COM_50.P +0x0122 is closed BLOCKED: [0x122,0x1EE), 204 bytes, initializer signature in 31 COM overlays, parks 0. The dated ledger and journal agree; no source was written. Stop Tier 3 template reviews unless new supplier/provenance evidence emerges.
- The 6,109-entry candidate queue has 788 journal closures (691 DEDUP_SKIPPED, 19 MATCH, 51 BLOCKED, 27 PARTIAL), 0 active claims, and 5,292 selectable entries: 201 Tier 1, 17 Tier 2 and 5,074 Tier 3. These are candidates, not a complete-function denominator.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not prove execution of all enrolled units.

## OPEN

- No trustworthy total-function denominator is known. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Review SRUN_A.P +0x55F6 (46 bytes, Tier 1) after the shared-queue claim; establish table consumer, boundary and game-specific data flow before source reconstruction.

## Latest canonical gates

- Static gate: VERIFIED as above.
- Full doctor: passed 124 unit tests and the static gate before commit, with 10 checks passing and one working-tree warning; final clean audit follows the checkpoint bundle.
- Runtime execution of the new units remains unobserved.
