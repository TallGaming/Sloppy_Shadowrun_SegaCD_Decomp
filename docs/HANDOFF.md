# Handoff

## Current checkpoint

As of 2026-12-01, there are **156 total authored matches**: the historical 734-byte pilot plus 155 post-pilot units. Authored coverage is 14,948 bytes.

The static whole-disc gate passed for 156 assembled ranges including the pilot (155 manifest assembly units), preserving 190,414,236 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 4c88c4da0702d6a25727dc90941296bc9ce76c5e10925b454dbf7f3115eea650. Runtime execution remains unobserved.

The candidate inventory has 21,470 entries. The authoritative shared queue and canonical effective state agree at 1,612 closed identities (1,369 DEDUP_SKIPPED, 149 MATCH, 67 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 149 queue MATCH closures plus those six units account for 155 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_A.P +0x5B44 is a matched 150-byte Tier 1 input-state sampler. Sole BSR +0x5A54 in +0x5966 tests its carry result. It checks bits 6/2/3/0/1 at 0xFFC3F9, bounds changes to the packed word at A0+0x28 and tail-branches to matched +0x5BDA. Ownership is inferred; broader caller root, input/state meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.