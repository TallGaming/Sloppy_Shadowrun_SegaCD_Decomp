# Handoff

## Current checkpoint

As of 2026-12-01, there are **164 total authored matches**: the historical 734-byte pilot plus 163 post-pilot units. Authored coverage is 15,532 bytes.

The static whole-disc gate passed for 164 assembled ranges including the pilot (163 manifest assembly units), preserving 190,413,652 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 2392f7461985c535e0d261ea414dbd56deee9399bf6a9b5c698db805e94246fd. Runtime execution remains unobserved.

The candidate inventory has 21,462 entries. The authoritative shared queue and canonical effective state agree at 1,621 closed identities (1,369 DEDUP_SKIPPED, 157 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 157 queue MATCH closures plus those six units account for 163 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_X.P +0x374E is a matched 12-byte Tier 1 script-cursor replacement handler. Four stream pointers refer to it; maintained +0x3494 initializes the stream and maintained +0x3628/+0x376C use the same cursor/dispatcher. It stores the longword at A1 into A0+0x3C and tail-jumps to preserved +0x34EE. Ownership is inferred; stream-event meanings and runtime remain unknown. Ghidra also associates the common dispatcher range, which is preserved outside this JMP-bounded unit.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.