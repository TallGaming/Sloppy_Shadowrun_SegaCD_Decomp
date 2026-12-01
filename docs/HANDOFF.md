# Handoff

## Current checkpoint

As of 2026-12-01, there are **165 total authored matches**: the historical 734-byte pilot plus 164 post-pilot units. Authored coverage is 15,550 bytes.

The static whole-disc gate passed for 165 assembled ranges including the pilot (164 manifest assembly units), preserving 190,413,634 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 242d4c55c350347828f4cc7595ebf1e77ef75972cf87d5dff3338332d89812e0. Runtime execution remains unobserved.

The candidate inventory has 21,461 entries. The authoritative shared queue and canonical effective state agree at 1,622 closed identities (1,369 DEDUP_SKIPPED, 158 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 158 queue MATCH closures plus those six units account for 164 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_X.P +0x375A is a matched 18-byte Tier 1 stream-state cleanup handler. Three canonical stream pointers target it; maintained +0x3494 initializes the stream consumed by preserved +0x34EE. It calls preserved +0x2456, clears 0xFFCEB0/0xFFC414 and returns. Ownership is inferred; helper/flag/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.