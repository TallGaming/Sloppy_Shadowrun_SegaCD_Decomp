# Handoff

## Current checkpoint

As of 2026-12-01, there are **188 total authored matches**: the historical 734-byte pilot plus 187 post-pilot units. Authored coverage is 16,822 bytes.

The static whole-disc gate passed for 188 assembled ranges including the pilot (187 manifest assembly units), preserving 190,412,362 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 6e53f1e56eb5f44fd7f4c5d50aba9702b8b4837cac8cffec76d73c71848b9f48. Runtime execution remains unobserved.

The candidate inventory has 21,467 entries. The authoritative shared queue and canonical effective state agree at 1,652 closed identities (1,369 DEDUP_SKIPPED, 181 MATCH, 75 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 181 queue MATCH closures plus those six units account for 187 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_68.P +0x8EAC is a matched 36-byte Tier 1 cell-address routine for the local record-association buffer. Its callers validate bounds and interpret the cell high byte against the 0x80-byte record pool; matched clear/assign entries use the same state protocol. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.