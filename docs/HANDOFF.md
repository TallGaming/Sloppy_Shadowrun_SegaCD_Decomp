# Handoff

## Current checkpoint

As of 2026-12-01, there are **169 total authored matches**: the historical 734-byte pilot plus 168 post-pilot units. Authored coverage is 15,862 bytes.

The static whole-disc gate passed for 169 assembled ranges including the pilot (168 manifest assembly units), preserving 190,413,322 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: c89e580b2ba88d42a21a1238f12b9da9a7022211ba97398cf23a7efe72b7cb40. Runtime execution remains unobserved.

The candidate inventory has 21,457 entries. The authoritative shared queue and canonical effective state agree at 1,627 closed identities (1,369 DEDUP_SKIPPED, 162 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 162 queue MATCH closures plus those six units account for 168 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_22.P +0xA53A is a matched 54-byte Tier 1 first-eligible-record marker. Table entry 16 registers callback +0xA510, which uses its carry result. It scans 32 local records, sets byte +0x7C to FF on the first eligible record and clears carry, or sets carry when none qualify. Ownership is inferred; record/field/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.