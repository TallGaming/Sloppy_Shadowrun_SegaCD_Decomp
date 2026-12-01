# Handoff

## Current checkpoint

As of 2026-12-01, there are **182 total authored matches**: the historical 734-byte pilot plus 181 post-pilot units. Authored coverage is 16,644 bytes.

The static whole-disc gate passed for 182 assembled ranges including the pilot (181 manifest assembly units), preserving 190,412,540 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 73a1752867ae5eeaceb3ce2fc2d3268f38bca87738ccd44cd549927801c2cad2. Runtime execution remains unobserved.

The candidate inventory has 21,473 entries. The authoritative shared queue and canonical effective state agree at 1,646 closed identities (1,369 DEDUP_SKIPPED, 175 MATCH, 75 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 175 queue MATCH closures plus those six units account for 181 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_68.P +0x21CA is a matched 44-byte Tier 1 stream-state command entry. Its verified dispatcher selects table slot 106; it transfers stream words into local state and continues at preserved +0x21F6. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Review the dated census audit's source-entry and root-evidence worklists; classify ownership and residual bytes before publishing a game-function denominator. See FUNCTION_CENSUS.md.