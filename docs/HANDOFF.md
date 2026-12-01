# Handoff

## Current checkpoint

As of 2026-12-01, there are **152 total authored matches**: the historical 734-byte pilot plus 151 post-pilot assembly units. Authored coverage is 14,476 bytes.

The latest static whole-disc gate passed 153 assembled ranges including the pilot (152 manifest units), preserving 190,414,708 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `3d66ba18200242f92b565a136145a829ccb16bcc3c49509ff5f4d9fc7ec73abf`. Runtime execution remains unobserved.

The census contains 21,479 strict-valid Ghidra entries and does not establish the game-authored denominator. The candidate queue has 21,474 entries. The canonical and shared queues agree at 1,607 closed identities (1,369 DEDUP_SKIPPED, 145 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled units predate queue claims, so the 145 queue MATCH closures plus those six baseline units account for all 151 post-pilot manifest units.

Latest match: `SRUN_A.P +0x765A [0x765A,0x76B2)` is an 88-byte Tier 1 selection-list slot transfer. Its sole call comes from callback +0x763C, registered by setup +0x761C through preserved +0x314E. It scans six local state bytes and routes active entries through local helper +0x76B2 and preserved helpers +0xB912/+0x7E56. Local ownership is inferred; field/display meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the current top Tier 1 candidate, SRUN_A.P +0x6D76 [0x6D76,0x6DD0), for prior history, CFG boundary, and local ownership before claiming.
2. Continue eligible Tier 1/Tier 2 matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
