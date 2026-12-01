# Handoff

## Current checkpoint

As of 2026-11-30, there are **148 total authored matches**: the historical 734-byte pilot plus 147 post-pilot assembly units. Authored coverage is 14,134 bytes.

The latest static whole-disc gate passed 148 assembled ranges including the pilot (147 manifest units), preserving 190,415,050 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0c6badd90e96b2. Receipt SHA-256: c1f129679088f667fa57474ee99413ffad61b0f3fa0696945ea77de4247ebbb0. Runtime execution remains unobserved.

The census contains 21,479 strict-valid Ghidra entries and does not establish the game-authored denominator. The candidate queue has 21,478 entries. The canonical and shared queue states now agree: 1,603 closed identities (1,369 DEDUP_SKIPPED, 141 MATCH, 66 BLOCKED, 27 PARTIAL) and 0 active claims. Six earliest enrolled assembly units predate queue claims, so the 141 queue MATCH closures plus those six baseline units account for the 147 post-pilot manifest units.

Latest match: SRUN_A.P +0x7542 [0x7542,0x758C) is a 74-byte Tier 1 indexed VDP tile-pair writer. Local setup +0x748C installs callback +0x74D8, whose loop calls this unit with an overlay table index. Ownership is inferred from the local callback/table/VDP path; field/table meanings and runtime remain unknown. See [MATCHING.md](MATCHING.md) and the dated ledger.

Tier 3 multi-overlay templates and suspected vendor modules MSCDM.BIN/MSCDS.BIN remain preserved. COM_50.P +0x122 remains BLOCKED with no new supplier evidence. Runtime receipt publication remains open because the previous runtime receipt does not bind the latest static receipt. The total authored-function denominator remains unknown.

## Next priorities

1. Review SRUN_A.P +0x7052 (82 bytes, one incoming XREF, Tier 1) for history, CFG boundary, and local ownership before claiming.
2. Continue eligible Tier 1/Tier 2 matches and indirect/code-gap discovery; preserve shared/vendor routines and skip Tier 3 templates absent new provenance evidence.
3. Continue denominator reconciliation in [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md); keep 21,479 Ghidra entries labeled as candidates, not a confirmed game-function total.
