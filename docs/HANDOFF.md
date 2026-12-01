# Handoff

## Current checkpoint

As of 2026-12-01, there are **154 total authored matches**: the historical 734-byte pilot plus 153 post-pilot units. Authored coverage is 14,662 bytes.

The static whole-disc gate passed for 154 assembled ranges including the pilot (153 manifest assembly units), preserving 190,414,522 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 195362f2b9a25aa044fff5eb8b205915b7f312d817b1f43daa024b4251731cf0. Runtime execution remains unobserved.

The candidate inventory has 21,472 entries. The authoritative shared queue and canonical effective state agree at 1,609 closed identities (1,369 DEDUP_SKIPPED, 147 MATCH, 66 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 147 queue MATCH closures plus those six units account for 153 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_A.P +0x7400 is a matched 96-byte Tier 1 indexed two-row VDP writer. Calls +0x73A0/+0x73AA are in local callback +0x7342, registered at +0x7322 through preserved +0x314E; the callback supplies table +0x7460 and two bytes from each of four local records. Ownership is inferred; broader root, field/resource/display/helper meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.