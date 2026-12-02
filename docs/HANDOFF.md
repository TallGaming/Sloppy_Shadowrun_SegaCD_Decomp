# Handoff

## Verified checkpoint — 2026-12-01

196 authored matches = one 734-byte historical pilot + 195 enrolled assembly_units (16,534 bytes), totaling 17,268 authored bytes. The fresh static gate verifies all 196 ranges and preserves 190,411,916 non-target ISO bytes; canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Current gate_receipt.json SHA-256 `821ec5e8983d62e1aa3dfe328a71925052234d6014258434ac2b875740c5c5ba`.

The authoritative shared queue and canonical effective state agree: 1,662 closed identities (1,369 DEDUP_SKIPPED, 189 MATCH, 77 BLOCKED, 27 PARTIAL), zero active claims. Open candidates after queue-next filters: 19,950 total, Tier 1 = 41, Tier 2 = 18, Tier 3 = 19,891. Candidate inventory has 21,459 entries; historical closed identities do not form a disjoint partition of it. Six earliest assembly units predate queue claims.

Current 15-match task: 5 new verified matches / 308 bytes from baseline 191; 1 additional BLOCKED closures at zero parks. Continue autonomously to 206 total or a hard external blocker. Heavy checkpoints run every five matches or ten blocked/dedup closures.

Game-specific ownership remains inferred. Field/helper/supplier meanings and runtime execution of later units remain unknown; historical pilot traces do not bind the current receipt. Game-authored denominator UNKNOWN. Preserve MSCDM.BIN, MSCDS.BIN and multi-overlay shared/template routines.

## Next candidate — unclaimed

COM_68.P +0xAC64, Tier 1, 76 bytes, SHA-256 77ede037e9f730b0a880680f9cbe40b773d665038bdb43bb295a0d0e3af143e8; unclaimed. Entry/CFG and ownership require review before source reconstruction.

## Next priorities

1. Claim and review the next highest-priority Tier 1/Tier 2 candidate; continue to 206 matches.
2. Review exact CFG, dated attempts and game-specific ownership; preserve shared/vendor routines and unchanged blockers.
3. Continue census entry/ownership reconciliation before publishing a game-function denominator.

Batch validation passed: doctor --full (150 tests, zero failures; expected pre-commit working-tree warning), per-unit static gates, candidate-inventory check, discovery check and census check. A documentation coverage-phrase test failed initially; restored the required coverage statement and reran the full doctor successfully. Runtime remains unobserved.
