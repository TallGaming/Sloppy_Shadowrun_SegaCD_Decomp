# Handoff

## Current checkpoint

As of 2026-12-01, there are **168 total authored matches**: the historical 734-byte pilot plus 167 post-pilot units. Authored coverage is 15,808 bytes.

The static whole-disc gate passed for 168 assembled ranges including the pilot (167 manifest assembly units), preserving 190,413,376 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: cfaf5664664f14d74e40d7b47d098fdac9421eb9c57aa938952074670989ab43. Runtime execution remains unobserved.

The candidate inventory has 21,458 entries. The authoritative shared queue and canonical effective state agree at 1,626 closed identities (1,369 DEDUP_SKIPPED, 161 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 161 queue MATCH closures plus those six units account for 167 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_X.P +0x1E50 is a matched 170-byte Tier 1 script-transfer service, entry 53 at +0x1796 in the table consumed at +0x16A0. It stages local transfer fields, reads three header words at 0x204400, invokes preserved transfer/dispatch helpers and saves 0xFFCF68 to 0xFFCF78 for adjacent matched +0x1EFA. Ownership is inferred; field/header/address-domain/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.