# Handoff

## Current checkpoint

As of 2026-12-01, there are **175 total authored matches**: the historical 734-byte pilot plus 174 post-pilot units. Authored coverage is 16,238 bytes.

The static whole-disc gate passed for 175 assembled ranges including the pilot (174 manifest assembly units), preserving 190,412,946 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 68498e546cee150ffc341d49617e9a159aa8117c6d08114771e4684f5df56520. Runtime execution remains unobserved.

The candidate inventory has 21,480 entries. The authoritative shared queue and canonical effective state agree at 1,633 closed identities (1,369 DEDUP_SKIPPED, 168 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 168 queue MATCH closures plus those six units account for 174 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_41.P +0xA500 is a matched 72-byte Tier 1 flagged-record task setup, table entry 7 consumed at +0x8A78. It registers preserved callback +0xA548, initializes record words/bytes and local payload +0xA562, increments word 0x21AC10 and sets 0xFFCEB1 after two helper calls. Ownership is inferred; record/field/payload/helper/event meanings, full flag lifecycle and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.