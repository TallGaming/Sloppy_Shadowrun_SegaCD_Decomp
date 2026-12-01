# Handoff

## Current checkpoint

As of 2026-12-01, there are **167 total authored matches**: the historical 734-byte pilot plus 166 post-pilot units. Authored coverage is 15,638 bytes.

The static whole-disc gate passed for 167 assembled ranges including the pilot (166 manifest assembly units), preserving 190,413,546 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: 349a9daaf8ac3fa6d8d1dce88b814c799e4b28980fa8c6222729b5c871a19681. Runtime execution remains unobserved.

The candidate inventory has 21,459 entries. The authoritative shared queue and canonical effective state agree at 1,625 closed identities (1,369 DEDUP_SKIPPED, 160 MATCH, 69 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 160 queue MATCH closures plus those six units account for 166 post-pilot units. These counts do not establish a game-authored denominator. The census remains 21,479 strict-valid Ghidra entries; denominator UNKNOWN.

Latest match: SRUN_X.P +0x427E is a matched 52-byte Tier 1 record mailbox-pointer setup. One of its two calls is in maintained +0x3F76, which supplies a 0x200200-based input pointer. It publishes (record pointer - 0x200200 + 0xC0200), signals mailbox bit 2, sets the record cursor to 0x210000 and tail-branches to preserved +0x3236. Ownership is inferred; address-domain/banking, mailbox/field/helper meanings and runtime remain unknown.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next authoritative Tier 1/Tier 2 candidate for prior history, complete CFG and local ownership, then claim once.
2. Continue eligible matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in FUNCTION_CENSUS.md; Ghidra entries are candidates, not a game-function total.