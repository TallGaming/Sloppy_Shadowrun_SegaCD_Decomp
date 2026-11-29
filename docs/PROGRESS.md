# Progress

For current matching rules and dated evidence, see [definitions](definitions.md), [status](STATUS.md), and the [central index](../agent.md).

## Project milestones

- Inventory and toolchain: established the immutable ISO/file inventory, pinned native build tools, and verified the canonical full-disc hash.
- Pilot: authored the 734-byte `SRUN_A.P [0x2A,0x308)` unit with labeled data; component and reinsertion checks reproduce the canonical bytes.
- Runtime: qualified a natural GX trace for the historical pilot and corrected the Sub-CPU program mapping to `$010000`; later function execution remains only partially observed.
- Matching: enrolled 20 post-pilot units (5 SRUN_A, 5 SRUN_M, 8 SRUN_S, 2 SRUN_X) plus the pilot: 21 total matches and 2,868 authored bytes.
- Queue audit: closed SRUN_A.P +0x193E as a shared-dispatcher DEDUP_SKIPPED (52 bytes, zero parks/helpers), then closed 52 exact aliases using complete CFG extents and direct PARTIAL/BLOCKED anchors. Current catalog: 944 candidates, 577 closed, 367 open, no claims.
- Pipeline: ranking and exact dedupe now use complete decoded CFG extents; incomplete CFGs are unhashed and Tier 3. All 100 unit tests passed; doctor had 10 checks pass, 1 dirty-tree warning, 0 failed; static gate passed for all 21 units.

State: 21 total authored matches (1 pilot + 20 post-pilot), 2,868 authored bytes; queue 577 closed / 367 open of 944 candidates.
Evidence: last committed checkpoint had a clean full doctor (11 passed, 0 warned, 0 failed; 100 tests); static gate passed with canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2, 190,426,316 non-target bytes preserved.
Next: review dated logs and ownership for Tier 1 SRUN_S.PRG +0x123C [0x123C,0x12D2), then claim only after boundary confirmation.
