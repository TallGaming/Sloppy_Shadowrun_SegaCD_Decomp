# Handoff

## Current checkpoint

As of 2026-12-01, there are **184 total authored matches**: the historical 734-byte pilot plus 183 post-pilot units. Authored coverage is 16,692 bytes.

The static whole-disc gate passed for 184 assembled ranges including the pilot (183 manifest assembly units), preserving 190,412,492 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 2df508c810064954a2e69297689fd352a001b96be020d8aa5c3a969e9a0a9f7a. Runtime execution remains unobserved.

The candidate inventory has 21,471 entries. The authoritative shared queue and canonical effective state agree at 1,648 closed identities (1,369 DEDUP_SKIPPED, 177 MATCH, 75 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 177 queue MATCH closures plus those six units account for 183 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_68.P +0x517C is a matched 26-byte Tier 1 record-cell assignment. Caller +0x4634 clears the old association through matched +0x5166, changes record coordinates and assigns the six-bit identifier through this entry. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.