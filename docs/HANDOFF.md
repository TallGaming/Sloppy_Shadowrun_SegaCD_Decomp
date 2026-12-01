# Handoff

## Current checkpoint

As of 2026-12-01, there are **178 total authored matches**: the historical 734-byte pilot plus 177 post-pilot units. Authored coverage is 16,384 bytes.

The static whole-disc gate passed for 178 assembled ranges including the pilot (177 manifest assembly units), preserving 190,412,800 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: e8e3bcf5b395dfdf43abbc697562c832c4b98b1a7d5f8e817900d29d1b8cd241. Runtime execution remains unobserved.

The candidate inventory has 21,477 entries. The authoritative shared queue and canonical effective state agree at 1,641 closed identities (1,369 DEDUP_SKIPPED, 171 MATCH, 74 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 171 queue MATCH closures plus those six units account for 177 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_61.P +0xA5BC is a matched 48-byte Tier 1 callback/continuation record setup, table entry 6 consumed at +0x8A78. It registers preserved callback +0xA5EC, initializes a record word and local payload +0xA61E, and stores preserved +0xB294 at record +0x1A. Its local callback uses flag 0xFFCEB0 and advances a local record-state path. Ownership is inferred; flag lifecycle and field/payload/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.