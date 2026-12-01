# Handoff

## Current checkpoint

As of 2026-12-01, there are **176 total authored matches**: the historical 734-byte pilot plus 175 post-pilot units. Authored coverage is 16,288 bytes.

The static whole-disc gate passed for 176 assembled ranges including the pilot (175 manifest assembly units), preserving 190,412,896 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 7881c95e3ad61d1f7b739d545d7fdb2759916a89636d9dace6fa56f70f04c5c8. Runtime execution remains unobserved.

The candidate inventory has 21,479 entries. The authoritative shared queue and canonical effective state agree at 1,635 closed identities (1,369 DEDUP_SKIPPED, 169 MATCH, 70 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 169 queue MATCH closures plus those six units account for 175 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_50.P +0xA54E is a matched 50-byte Tier 1 paired record-marker insertion, table entry 17 consumed at +0x1BF8/+0x1C06. It searches four-byte records at 0xFFC0E4, writes 0x110000FF and then 0x130000FF into zero-first-byte slots, and reuses D6 unchanged between searches. Ownership is inferred; list capacity, marker/record/consumer meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.
