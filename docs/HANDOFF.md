# Handoff

## Current checkpoint

As of 2026-12-01, there are **190 total authored matches**: the historical 734-byte pilot plus 189 post-pilot units. Authored coverage is 16,906 bytes.

The static whole-disc gate passed for 190 assembled ranges including the pilot (189 manifest assembly units), preserving 190,412,278 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 7a8a6c6f1d02cd66b79f750ffbf17c702abcf8d820cbfb8eeaaee1b8851571b1. Runtime execution remains unobserved.

The candidate inventory has 21,465 entries. The authoritative shared queue and canonical effective state agree at 1,655 closed identities (1,369 DEDUP_SKIPPED, 183 MATCH, 76 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 183 queue MATCH closures plus those six units account for 189 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_68.P +0xACCE is a matched 44-byte Tier 1 record-value pair/sum routine. It publishes an indexed record byte and byte +0x73 separately, then their word sum, for local mode-dispatched state paths. Ownership is inferred; value/helper/supplier meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.