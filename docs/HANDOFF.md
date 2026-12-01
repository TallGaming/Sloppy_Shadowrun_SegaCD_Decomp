# Handoff

## Current checkpoint

As of 2026-12-01, there are **163 total authored matches**: the historical 734-byte pilot plus 162 post-pilot units. Authored coverage is 15,520 bytes.

The static whole-disc gate passed for 163 assembled ranges including the pilot (162 manifest assembly units), preserving 190,413,664 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 25e4e23ff64e471856defa074358e0102703b1a6bd8ecbd2065fb33a273d5151. Runtime execution remains unobserved.

The candidate inventory has 21,463 entries. The authoritative shared queue and canonical effective state agree at 1,620 closed identities (1,369 DEDUP_SKIPPED, 156 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 156 queue MATCH closures plus those six units account for 162 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_S.PRG +0x08A6 is a matched 20-byte Tier 1 matrix-word scale helper at Sub-CPU runtime 0x108A6. Verified calls +0x07F2/+0x0802 are inside maintained +0x07CA, called by maintained mode builder +0x0618. It signed-multiplies D2.w by word 0x10574, shifts the product right by eight and restores D0. Ownership is inferred; coefficient/coordinate/field meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.