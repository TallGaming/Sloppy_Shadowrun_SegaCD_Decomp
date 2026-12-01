# Handoff

## Current checkpoint

As of 2026-12-01, there are **170 total authored matches**: the historical 734-byte pilot plus 169 post-pilot units. Authored coverage is 15,918 bytes.

The static whole-disc gate passed for 170 assembled ranges including the pilot (169 manifest assembly units), preserving 190,413,266 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 13278a8e1616ec05fb77ac09f6e422bc0ed53fac448f7c7b51e47bc6db2b755f. Runtime execution remains unobserved.

The candidate inventory has 21,456 entries. The authoritative shared queue and canonical effective state agree at 1,628 closed identities (1,369 DEDUP_SKIPPED, 163 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 163 queue MATCH closures plus those six units account for 169 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: COM_31.P +0xA56C is a matched 56-byte Tier 1 record/table selection helper. Its sole caller is the continuation installed by maintained +0xA4DE. It derives two record bytes through word multiply/byte addition, saves the old local pointer at 0x21AC12, installs preserved pointer +0xA5A4 and calls preserved +0x3EFA. Ownership is inferred; field/table/helper/event meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.