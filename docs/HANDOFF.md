# Handoff

## Current checkpoint

As of 2026-12-01, there are **159 total authored matches**: the historical 734-byte pilot plus 158 post-pilot units. Authored coverage is 15,060 bytes.

The static whole-disc gate passed for 159 assembled ranges including the pilot (158 manifest assembly units), preserving 190,414,124 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 5156e70914ab7f540dac46b05ebf2b8c9ad7b46d6cc8bb9c1906a06d7f808f62. Runtime execution remains unobserved.

The candidate inventory has 21,467 entries. The authoritative shared queue and canonical effective state agree at 1,616 closed identities (1,369 DEDUP_SKIPPED, 152 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 152 queue MATCH closures plus those six units account for 158 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_M.PRG +0x4F0A is a matched 62-byte Tier 1 timed table-word writer. Its sole call is callback entry +0x4E36, registered at +0x4DD6 through preserved +0x5232. It counts down a record byte, advances through preserved table +0x4F48 with FFFE wrap, and writes into 0xFFC8D0 using the same derived offset as matched +0x4EF8. Ownership is inferred; wider entry/root, field/helper/buffer/value meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.