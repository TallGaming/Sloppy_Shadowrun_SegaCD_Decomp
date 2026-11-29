# Progress

For current matching rules and dated evidence, see [definitions](definitions.md), [status](STATUS.md), and the [central index](../agent.md).

## Project milestones

- Inventory and toolchain: established the immutable ISO/file inventory, pinned native build tools, and verified the canonical full-disc hash.
- Pilot: authored the 734-byte `SRUN_A.P [0x2A,0x308)` unit with labeled data; component and reinsertion checks reproduce the canonical bytes.
- Runtime: qualified a natural GX trace for the historical pilot and corrected the Sub-CPU program mapping to `$010000`; later function execution remains only partially observed.
- Matching: enrolled 16 post-pilot units—5 `SRUN_A.P`, 4 `SRUN_M.PRG`, 5 `SRUN_S.PRG`, 2 `SRUN_X.P`—for 17 total authored matches and 2,382 authored bytes including the pilot.
- Queue audit: reconciled `COM_42.P +0x00AC` and `+0x00C8` as PARTIAL at park 1. Direct-anchor audit kept 114 initial skips backed by PARTIAL/BLOCKED spans, reopened 176 that cited only other DEDUP rows, then closed 41 newly eligible direct aliases. Net, 155 aliases remain directly anchored; the queue has 534 closed, 414 open, and no active claims. The audit is in [the dated ledger](pre-park-2026-11-29.md).
- Pipeline: implemented inventory-hash verification, exact-byte batch deduplication, and uniqueness-first queue ranking across 46 executable-bearing files. Seven focused pipeline tests pass in the shared checkout; full canonical checks remain pending.

State: 17 total authored matches (1 pilot + 16 post-pilot); 155 exact aliases remain closed on direct PARTIAL/BLOCKED anchors; 414 queue entries remain open.
Evidence: `python -m unittest tests.test_queue_pipeline -q` passed 7 tests; 16 enrolled byte slices and complete mnemonic/size signatures were unique across all 46 verified files.
Next: sync the verified checkpoint to the canonical checkout; run `python -m tools.doctor --full` and `python -m tools.baseline gate --static`, then record actual results.
