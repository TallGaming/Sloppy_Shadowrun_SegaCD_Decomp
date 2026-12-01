# Handoff

## Current checkpoint

As of 2026-12-01, there are **180 total authored matches**: the historical 734-byte pilot plus 179 post-pilot units. Authored coverage is 16,536 bytes.

The static whole-disc gate passed for 180 assembled ranges including the pilot (179 manifest assembly units), preserving 190,412,648 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 924dd448b4905d7895e662a8d7f4a6317e5c1fa4ca487349d0bbd9959d8936b9. Runtime execution remains unobserved.

The candidate inventory has 21,475 entries. The authoritative shared queue and canonical effective state agree at 1,643 closed identities (1,369 DEDUP_SKIPPED, 173 MATCH, 74 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 173 queue MATCH closures plus those six units account for 179 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_65.P +0xA4E4 is a matched 82-byte Tier 1 record-parameter byte setup, table entry 4 consumed at +0x8A78. It copies bytes 0xFFBFE4/E5 separately into record +0x42/+0x43, initializes record fields and sets word 0x21AC10 to 1. Local +0x81E4 supplies the input word from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.