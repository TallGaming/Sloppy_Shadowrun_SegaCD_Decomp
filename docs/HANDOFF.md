# Handoff

## Current checkpoint

As of 2026-11-30, there are **151 total authored matches**: the historical 734-byte pilot plus 150 post-pilot assembly units. Authored coverage is 14,388 bytes.

The latest static whole-disc gate passed 152 assembled ranges including the pilot (151 manifest units), preserving 190,414,796 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `a58c74df12d9dfa7ffa33742793fdd56235568439817d79f5eff06ba4ff13d39`. Runtime execution remains unobserved.

The census contains 21,479 strict-valid Ghidra entries and does not establish the game-authored denominator. The candidate queue has 21,475 entries. The canonical queue has 1,606 closed identities (1,369 DEDUP_SKIPPED, 144 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled assembly units predate queue claims, so the 144 queue MATCH closures plus those six baseline units account for all 150 post-pilot manifest units.

Latest match: `SRUN_A.P +0xA350 [0xA350,0xA3A6)` is an 86-byte Tier 1 script service wrapper. Its sole transfer is the tail JMP from matched dispatcher +0x18C4; it registers adjacent callback +0xA3A6, prepares two overlay-local resource descriptors, then calls matched field transfer +0xA816. Local ownership is inferred; helper and field meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review the current top Tier 1 candidate, SRUN_A.P +0x765A [0x765A,0x76B2), for prior history, CFG boundary, and local ownership before claiming.
2. Continue eligible Tier 1/Tier 2 matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
