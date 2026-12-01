# Handoff

## Current checkpoint

As of 2026-12-01, there are **160 total authored matches**: the historical 734-byte pilot plus 159 post-pilot units. Authored coverage is 15,162 bytes.

The static whole-disc gate passed for 160 assembled ranges including the pilot (159 manifest assembly units), preserving 190,414,022 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 29caad58f4092610c5b04cbb38facdd01669e8e61bc445ac47c3e565d2d61063. Runtime execution remains unobserved.

The candidate inventory has 21,466 entries. The authoritative shared queue and canonical effective state agree at 1,617 closed identities (1,369 DEDUP_SKIPPED, 153 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 153 queue MATCH closures plus those six units account for 159 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_M.PRG +0x4A5C is a matched 102-byte Tier 1 four-entry callback setup. Sole BSR +0x48D2 lies in callback +0x47FE, registered by +0x47C0. It registers preserved callback +0x4AC2 and calls preserved +0x5C1C four times with low-byte indices 0-3/value 2 and the local data pointer at 0xFFCE8E. Ownership is inferred; wider root, field/helper/data meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.