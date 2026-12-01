# Handoff

## Current checkpoint

As of 2026-11-30, there are **147 total authored matches**: the historical 734-byte pilot plus 146 post-pilot assembly units. Authored coverage is 14,060 bytes.

The latest static whole-disc gate passed 147 assembled ranges including the pilot (146 manifest units), preserving 190,415,124 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2`. Receipt SHA-256: `a85bfc29043af0a640d045cc665cd616a32a6379c78061c647f919ee6e082723`. Runtime execution remains unobserved.

The current census contains 21,479 strict-valid Ghidra entries; it does not establish the game-authored denominator. The candidate queue contains 21,479 entries. The authoritative queue has 1,602 closed identities (1,369 DEDUP_SKIPPED, 140 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled assembly units predate queue claims, so 140 queue MATCH closures plus those six baseline units correspond to 146 enrolled post-pilot matches. The canonical queue state and journal now match the shared authority.

Latest match: `SRUN_A.P +0x5172 [0x5172,0x51B6)` is a 68-byte Tier 1 callback-record setup. Its caller is in local callback block +0x5116, registered by +0x50F6; it registers adjacent callback +0x51B6 and updates record/state fields. The local callback chain supports inferred game authorship. Helpers, field meanings, and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. `verify_receipts --write-current` could not publish against the new static receipt because the prior runtime receipt does not bind it; this does not affect the static match gate.

## Next priorities

1. Review the queue's next Tier 1 candidate, `SRUN_A.P +0x7542` (74 bytes, one incoming XREF); verify history, full CFG, and game-specific ownership before claiming.
2. Continue eligible Tier 1/Tier 2 matching and indirect/code-gap discovery; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue the denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
