# Handoff

## Current checkpoint

As of 2026-12-01, there are **183 total authored matches**: the historical 734-byte pilot plus 182 post-pilot units. Authored coverage is 16,666 bytes.

The static whole-disc gate passed for 183 assembled ranges including the pilot (182 manifest assembly units), preserving 190,412,518 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 5572cd80205c26ccbb53ae2d59b6d9ed08dc75976de9e88fdb3f7f9a45553547. Runtime execution remains unobserved.

The candidate inventory has 21,472 entries. The authoritative shared queue and canonical effective state agree at 1,647 closed identities (1,369 DEDUP_SKIPPED, 176 MATCH, 75 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 176 queue MATCH closures plus those six units account for 182 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_68.P +0x5166 is a matched 22-byte Tier 1 record-cell conditional clear. Rooted command +0x2B62 selects records by +0x47 and calls it through +0x830A; it clears the cell high byte only when the masked record identifier matches. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.