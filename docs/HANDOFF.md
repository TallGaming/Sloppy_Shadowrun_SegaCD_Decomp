# Handoff

## Current checkpoint

As of 2026-12-01, there are **155 total authored matches**: the historical 734-byte pilot plus 154 post-pilot units. Authored coverage is 14,798 bytes.

The static whole-disc gate passed for 155 assembled ranges including the pilot (154 manifest assembly units), preserving 190,414,386 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: d3ccb575a6bd2c8dcc1a7b1948d857fb90ff9469bb984a9034a4f68b6e7d83c8. Runtime execution remains unobserved.

The candidate inventory has 21,471 entries. The authoritative shared queue and canonical effective state agree at 1,611 closed identities (1,369 DEDUP_SKIPPED, 148 MATCH, 67 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 148 queue MATCH closures plus those six units account for 154 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_A.P +0x6DD0 is a matched 136-byte Tier 1 selected-record triplet display routine. Sole BSR +0x6B3C is in callback +0x6B30, registered by setup +0x6B10 through preserved +0x314E. It selects a record, copies three bytes to 0x21AB10-12 and calls local display helpers. Ownership is inferred; broader caller root, field/helper/resource meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.