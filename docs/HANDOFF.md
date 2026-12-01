# Handoff

## Current checkpoint

As of 2026-12-01, there are **166 total authored matches**: the historical 734-byte pilot plus 165 post-pilot units. Authored coverage is 15,586 bytes.

The static whole-disc gate passed for 166 assembled ranges including the pilot (165 manifest assembly units), preserving 190,413,598 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 70cd083db7955ff4724ae707d715a63f77c6d0174485d14270e93464d31ee1de. Runtime execution remains unobserved.

The candidate inventory has 21,460 entries. The authoritative shared queue and canonical effective state agree at 1,623 closed identities (1,369 DEDUP_SKIPPED, 159 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 159 queue MATCH closures plus those six units account for 165 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_X.P +0x1EFA is a matched 36-byte Tier 1 script-backstep service wrapper, command-table entry 54 at +0x179A. Consumer +0x16A0 reads commands through 0xFFC40C and calls through the table at +0x16B6. It backs the cursor up by two, sets 0xFFC415, passes pointer 0xFFCF78 and a low-byte argument to preserved +0x2F2E, then tail-branches to +0x2A4E. Ownership is inferred; pointer/helper/flag/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.