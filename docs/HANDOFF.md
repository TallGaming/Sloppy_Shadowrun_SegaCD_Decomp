# Handoff

## Current checkpoint

As of 2026-12-01, there are **157 total authored matches**: the historical 734-byte pilot plus 156 post-pilot units. Authored coverage is 14,966 bytes.

The static whole-disc gate passed for 157 assembled ranges including the pilot (156 manifest assembly units), preserving 190,414,218 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: a55d9d3ececf6e118c41fcf64bd19190bd024fc958f0a542254327ff36931bb3. Runtime execution remains unobserved.

The candidate inventory has 21,469 entries. The authoritative shared queue and canonical effective state agree at 1,614 closed identities (1,369 DEDUP_SKIPPED, 150 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 150 queue MATCH closures plus those six units account for 156 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_M.PRG +0x4EF8 is a matched 18-byte Tier 1 indexed word marker. BSR callers +0x4E7A/+0x4EB2 are local input paths that update 0xFFCF4C and derive A0+0x0A as twice (15-selector). It writes 0x0EEE at 0xFFC8D0 indexed by that record word. Ownership is inferred; caller root, buffer/value meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.