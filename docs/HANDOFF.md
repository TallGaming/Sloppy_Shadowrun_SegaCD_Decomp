# Handoff

## Current checkpoint

As of 2026-11-30, there are **150 total authored matches**: the historical 734-byte pilot plus 149 post-pilot assembly units. Authored coverage is 14,302 bytes.

The latest static whole-disc gate passed 150 assembled ranges including the pilot (149 manifest units), preserving 190,414,882 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2`. Receipt SHA-256: `bd6277b7f110406a4ccfcf858b197a2e3331c685c672ca0492e54b47cb708962`. Runtime execution remains unobserved.

The census contains 21,479 strict-valid Ghidra entries and does not establish the game-authored denominator. The candidate queue has 21,476 entries. Canonical and shared queue states agree: 1,605 closed identities (1,369 DEDUP_SKIPPED, 143 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled assembly units predate queue claims, so the 143 queue MATCH closures plus those six baseline units account for all 149 post-pilot manifest units.

Latest match: `SRUN_A.P +0x7944 [0x7944,0x799A)` is an 86-byte Tier 1 selection-record list builder. Callback +0x7864, registered by matched +0x7826, calls it with saved record fields. It scans a 32-bit mask, uses matched helpers +0x799A and +0x7A2E, and writes an FF-terminated index list. Local ownership is inferred; field meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Reconcile and preview the authoritative queue, then inspect its next Tier 1/Tier 2 candidate after verifying full history and local ownership.
2. Continue eligible Tier 1/Tier 2 matching and indirect/code-gap discovery; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
