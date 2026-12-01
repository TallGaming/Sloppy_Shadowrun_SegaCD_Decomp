# Handoff

## Current checkpoint

As of 2026-12-01, there are **158 total authored matches**: the historical 734-byte pilot plus 157 post-pilot units. Authored coverage is 14,998 bytes.

The static whole-disc gate passed for 158 assembled ranges including the pilot (157 manifest assembly units), preserving 190,414,186 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: d088c350ad5b54b96ee458270117a82dfcd8ddebe875be1badee5afef6d89e11. Runtime execution remains unobserved.

The candidate inventory has 21,468 entries. The authoritative shared queue and canonical effective state agree at 1,615 closed identities (1,369 DEDUP_SKIPPED, 151 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 151 queue MATCH closures plus those six units account for 157 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_M.PRG +0x4D24 is a matched 32-byte Tier 1 opposed-word pattern fill. Setup +0x4C90 and its registered callback +0x4CE6 supply A0+0x26, initially 0x140 and decreased by four per callback. It fills 112 four-word records at 0xFFC49E with (value,0,-value,0). Ownership is inferred; wider entry/root, field/display/helper meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.