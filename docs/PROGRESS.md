# Progress

For current matching rules and dated evidence, see [definitions](definitions.md), [status](STATUS.md), and the [central index](../agent.md).

## Project milestones

- Inventory and toolchain: established the immutable ISO/file inventory, pinned native build tools, and verified the canonical full-disc hash.
- Pilot: authored the 734-byte `SRUN_A.P [0x2A,0x308)` unit with labeled data; component and reinsertion checks reproduce the canonical bytes.
- Runtime: qualified a natural GX trace for the historical pilot and corrected the Sub-CPU program mapping to `$010000`; later function execution remains only partially observed.
- Matching: enrolled 21 post-pilot units (5 SRUN_A, 5 SRUN_M, 9 SRUN_S, 2 SRUN_X) plus the pilot: 22 total matches and 3,018 authored bytes.
- Queue audit: closed SRUN_A.P +0x193E as a shared-dispatcher DEDUP_SKIPPED (52 bytes, zero parks/helpers), then closed 52 exact aliases using complete CFG extents and direct PARTIAL/BLOCKED anchors. Current catalog: 943 candidates, 577 closed, 366 open, no claims.
- Pipeline: ranking and exact dedupe now use complete decoded CFG extents; incomplete CFGs are unhashed and Tier 3. All 100 unit tests passed; doctor had 10 checks pass, 1 dirty-tree warning, 0 failed; static gate passed for all 22 units.

State: 22 total authored matches (1 pilot + 21 post-pilot), 3,018 authored bytes; queue 577 closed / 366 open of 943 candidates.
Evidence: the prior checkpoint had a clean full doctor (11 passed, 0 warned, 0 failed; 100 tests); final five-match run pending; static gate passed with canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2, 190,426,166 non-target bytes preserved.
Next: review dated logs and ownership for Tier 1 SRUN_X.P +0x0298 [0x298,0x302), then claim only after boundary confirmation.
