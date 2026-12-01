# Handoff

## Current checkpoint

As of 2026-11-30, there are **149 total authored matches**: the historical 734-byte pilot plus 148 post-pilot assembly units. Authored coverage is 14,216 bytes.

The latest static whole-disc gate passed 149 assembled ranges including the pilot (148 manifest units), preserving 190,414,968 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2. Receipt SHA-256: c7a1a3e08a664bf9b509d284eaed9c94f8283e598fbbdb10bae408f44ebed2a5. Runtime execution remains unobserved.

The census contains 21,479 strict-valid Ghidra entries and does not establish the game-authored denominator. The candidate queue has 21,477 entries. Canonical and shared queue states agree: 1,604 closed identities (1,369 DEDUP_SKIPPED, 142 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled assembly units predate queue claims, so the 142 queue MATCH closures plus those six baseline units account for all 148 post-pilot manifest units.

Latest match: SRUN_A.P +0x7052 [0x7052,0x70A4) is an 82-byte Tier 1 three-byte selector-state handler. It replaces a matching or first-empty slot with the pending byte, and sets carry when all three slots are occupied by other values. Its sole caller at +0x6EDC in +0x66EC uses carry to choose a local state update. The local map/state path supports inferred game-specific ownership; field meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules MSCDM.BIN/MSCDS.BIN remain preserved. COM_50.P +0x122 remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the next Tier 1 candidate, SRUN_A.P +0x7944 (86 bytes, one incoming XREF), for history, complete CFG boundary, and game-specific ownership before claiming.
2. Continue eligible Tier 1/Tier 2 matching and indirect/code-gap discovery; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
