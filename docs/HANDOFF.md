# Handoff

## Current checkpoint

As of 2026-12-01, there are **172 total authored matches**: the historical 734-byte pilot plus 171 post-pilot units. Authored coverage is 16,014 bytes.

The static whole-disc gate passed for 172 assembled ranges including the pilot (171 manifest assembly units), preserving 190,413,170 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 31c4ceeb38fb7d47aa1fc388e124b01fce07edcfcdaefa31822cf1743c5b7ef1. Runtime execution remains unobserved.

The candidate inventory has 21,483 entries. The authoritative shared queue and canonical effective state agree at 1,630 closed identities (1,369 DEDUP_SKIPPED, 165 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 165 queue MATCH closures plus those six units account for 171 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_33.P +0xA4E2 is a matched 48-byte Tier 1 flagged-record setup, table entry 6 consumed at +0x8A78. It registers preserved callback +0xA512, initializes two record fields with local payload +0xA534 and sets 0xFFCEB2. Its callback tests that flag before changing record state/continuation. Ownership is inferred; full flag lifecycle, payload/field/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.