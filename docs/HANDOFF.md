# Handoff

## Current checkpoint

As of 2026-12-01, there are **161 total authored matches**: the historical 734-byte pilot plus 160 post-pilot units. Authored coverage is 15,416 bytes.

The static whole-disc gate passed for 161 assembled ranges including the pilot (160 manifest assembly units), preserving 190,413,768 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 3511126c3643f39d8869e0470d1541dfa759ae1dcbf2098447049601fa9b2824. Runtime execution remains unobserved.

The candidate inventory has 21,465 entries. The authoritative shared queue and canonical effective state agree at 1,618 closed identities (1,369 DEDUP_SKIPPED, 154 MATCH, 68 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 154 queue MATCH closures plus those six units account for 160 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_M.PRG +0x495E is a matched 254-byte Tier 1 local command interpreter. Its sole external BSR is callback entry +0x47FE, registered by +0x47C0; the other five Ghidra XREFs are internal backedges. It interprets high-word commands from preserved table +0x4BB0, maintaining loop/delay fields and calling preserved transfer/data helpers. Ownership is inferred; wider root, field/helper/data meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.