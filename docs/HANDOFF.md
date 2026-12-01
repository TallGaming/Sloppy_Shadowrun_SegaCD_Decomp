# Handoff

## Current checkpoint

As of 2026-12-01, there are **162 total authored matches**: the historical 734-byte pilot plus 161 post-pilot units. Authored coverage is 15,500 bytes.

The static whole-disc gate passed for 162 assembled ranges including the pilot (161 manifest assembly units), preserving 190,413,684 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: dd349bc24e3924d086878f1698899f11b4e0fcf183362320c0e113a1acafb294. Runtime execution remains unobserved.

The candidate inventory has 21,464 entries. The authoritative shared queue and canonical effective state agree at 1,620 closed identities (1,369 DEDUP_SKIPPED, 155 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 155 queue MATCH closures plus those six units account for 161 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_S.PRG +0x14D0 is a matched 84-byte Tier 1 alternate bitmap-row expander at Sub-CPU runtime 0x114D0. Two BSRs in maintained +0x13F0 split an out-of-range record word into byte indices. It expands sixteen input bytes from 0x5C000 + index*16 into sixteen output longwords using alternating phases and byte 0x141A2. Ownership is inferred; higher-level caller, field/visual meanings and runtime use remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Retry SRUN_S.PRG +0x08A6 with a new attempt referencing the corrected evidence: its two BSR callers are inside matched +0x07CA, called by matched +0x0618. Preserve the original BLOCKED audit; record the new evidence digest.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.