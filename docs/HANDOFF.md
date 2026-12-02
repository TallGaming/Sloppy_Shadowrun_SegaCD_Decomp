# Handoff

## Paused verified checkpoint — 2026-12-01

206 authored matches = one 734-byte historical pilot + 205 enrolled assembly_units (17,394 bytes), totaling 18,128 authored bytes. The current static gate covers all 206 ranges and preserves 190,411,056 non-target ISO bytes; canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Current `build/disc/static/gate_receipt.json` SHA-256 `951863b3846d4062e09a5a4dbff1294170c97b4e856768f27fee47a1ce4041ae`.

Authoritative shared and canonical queue state agree: 1,673 closed identities (1,369 DEDUP_SKIPPED, 199 MATCH, 78 BLOCKED, 27 PARTIAL), zero active claims. Open after queue-next filters: 19,939 candidates — Tier 1 = 30, Tier 2 = 18, Tier 3 = 19,891. The generated inventory has 21,449 entries; historical closed identities are not a disjoint partition of that inventory. Six earliest post-pilot units predate queue claims.

Matching and queue expansion are paused by the user. The completed run added 15 Tier 1 COM_68.P matches / 1,168 bytes and two provenance BLOCKED closures, with no added parks. All 17 attempts have exact START/CLOSE ledger and journal parity; no new attempt was opened for this handoff.

Game-specific ownership remains inferred. Field/helper/supplier meanings and runtime execution of later units remain unknown; historical pilot traces do not bind this static receipt. Game-authored denominator UNKNOWN. Preserve MSCDM.BIN, MSCDS.BIN and multi-overlay shared/template routines. SRUN_A.P +0x6D76 retains unknown caller root and runtime.

## Next candidate — unclaimed

COM_68.P +0x4256, Tier 1, 108-byte candidate [0x4256,0x42C2), SHA-256 `af9cc6fe008f5316ec064065b26e1ecbdc727ea26820285a74b39f5f10ebdf68`; zero parks, unclaimed. Queue evidence: complete decoded candidate extent, one incoming XREF and pointer-table entry 0/13 at +0xA446. Incoming session must recheck history, CFG and game-specific ownership before claiming; ranking is not authorship proof.

## Next three priorities

1. Keep matching paused. On a future authorized resume, read the dated logs, reconcile/preview dedupe and re-run queue next before claiming the candidate above.
2. Review exact CFG and game-specific ownership; preserve vendor/shared bytes and retry provenance blocks only when their evidence triggers change.
3. Continue census entry/ownership reconciliation before publishing a game-function denominator. See FUNCTION_CENSUS.md.

## Handoff validation

Final handoff validation passed: doctor --full (150 tests, 10 passes / one expected pre-commit working-tree warning / zero failures), explicit baseline gate --static, candidate-inventory check, discovery check and census check. Canonical ISO identity and current receipt SHA-256 are unchanged; both queues have zero active claims and append-only journals were untouched. Final commits and new unique full-history bundles are sealed after these checks.

Evidence: [reference/static-checkpoints/clean-handoff-206-b935be09-2026-12-01/evidence.json](../reference/static-checkpoints/clean-handoff-206-b935be09-2026-12-01/evidence.json).
