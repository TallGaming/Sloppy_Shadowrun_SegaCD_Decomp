# Handoff

## Current checkpoint

As of 2026-12-01, there are **189 total authored matches**: the historical 734-byte pilot plus 188 post-pilot units. Authored coverage is 16,862 bytes.

The static whole-disc gate passed for 189 assembled ranges including the pilot (188 manifest assembly units), preserving 190,412,322 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: caf7085b0e236e5029f3ff099c9e7ca728b7b385fbf094da378eba63cf67e76a. Runtime execution remains unobserved.

The candidate inventory has 21,466 entries. The authoritative shared queue and canonical effective state agree at 1,654 closed identities (1,369 DEDUP_SKIPPED, 182 MATCH, 76 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 182 queue MATCH closures plus those six units account for 188 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_68.P +0x711E is a matched 40-byte Tier 1 record-value presentation dispatcher. The local editable-state transaction copies record +0x6F..+0x75 to scratch and can write it back; this entry selects additional groups using byte +0x40. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.