# Handoff

## Current checkpoint

As of 2026-12-01, there are **171 total authored matches**: the historical 734-byte pilot plus 170 post-pilot units. Authored coverage is 15,966 bytes.

The static whole-disc gate passed for 171 assembled ranges including the pilot (170 manifest assembly units), preserving 190,413,218 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 23906596da201a79b6639af09c0dc77fbde7e361dc349258eeed4040bf2792c5. Runtime execution remains unobserved.

The candidate inventory has 21,455 entries. The authoritative shared queue and canonical effective state agree at 1,629 closed identities (1,369 DEDUP_SKIPPED, 164 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 164 queue MATCH closures plus those six units account for 170 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_32.P +0xA558 is a matched 48-byte Tier 1 local sequence-task setup, entry 9 of the table consumed at +0x8A78. It registers preserved callback +0xA588, initializes record fields and installs preserved payload +0xA58E. Ownership is inferred; payload/field/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.