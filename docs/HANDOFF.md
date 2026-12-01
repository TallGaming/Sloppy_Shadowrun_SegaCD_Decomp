# Handoff

## Current checkpoint

As of 2026-12-01, there are **177 total authored matches**: the historical 734-byte pilot plus 176 post-pilot units. Authored coverage is 16,336 bytes.

The static whole-disc gate passed for 177 assembled ranges including the pilot (176 manifest assembly units), preserving 190,412,848 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 8ccc63b3962959f0b0b75fdf7ca03fec2cd500a688dfd9ef3e1811f2153f550d. Runtime execution remains unobserved.

The candidate inventory has 21,478 entries. The authoritative shared queue and canonical effective state agree at 1,639 closed identities (1,369 DEDUP_SKIPPED, 170 MATCH, 73 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 170 queue MATCH closures plus those six units account for 176 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_51.P +0xA548 is a matched 48-byte Tier 1 flag-conditioned record setup, table entry 5 consumed at +0x8A78. It registers preserved callback +0xA578, installs local payload +0xA588, initializes a record word and conditionally calls +0xB0A0 when record byte +0x07 has bit 6 set. Ownership is inferred; field/payload/table/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.