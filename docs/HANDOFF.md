# Handoff

## Current checkpoint

As of 2026-12-01, there are **153 total authored matches**: the historical 734-byte pilot plus 152 post-pilot assembly units. Authored coverage is 14,566 bytes.

The latest static whole-disc gate passed 153 assembled ranges including the pilot (152 manifest units), preserving 190,414,618 non-target bytes and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Receipt SHA-256: `910d3ce87b401b4e3c80f7b7ff4f56e013b63c492fe177d2349d4599c7bb6483`. Runtime execution remains unobserved.

The census contains 21,479 strict-valid Ghidra entries and does not establish the game-authored denominator. The candidate queue has 21,473 entries. The canonical and shared queues agree at 1,608 closed identities (1,369 DEDUP_SKIPPED, 146 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled units predate queue claims, so the 146 queue MATCH closures plus those six baseline units account for all 152 post-pilot manifest units.

Latest match: SRUN_A.P +0x6D76 is a matched 90-byte Tier 1 selection-list populator. Its sole BSR caller +0x6C4A initializes local A0 list fields and calls matched +0x7CA4/+0x7AD8. It scans twenty records, appends active indices and an FF terminator, and stores the count at A0+$42. Game-specific ownership is inferred; the caller root, field/helper/resource meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules `MSCDM.BIN`/`MSCDS.BIN` remain preserved. `COM_50.P +0x122` remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review next Tier 1 candidate SRUN_A.P +0x7400 [0x7400,0x7460), 96 bytes; inspect its two incoming XREFs, prior history and local ownership before a new claim.
2. Continue eligible Tier 1/Tier 2 matching; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
