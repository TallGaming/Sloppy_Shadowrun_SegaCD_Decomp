# Progress

For current matching rules and dated evidence, see [definitions](definitions.md), [status](STATUS.md), and the [central index](../agent.md).

## Project milestones

- Inventory and toolchain: established the immutable ISO/file inventory, pinned native build tools, and verified the canonical full-disc hash.
- Pilot: authored the 734-byte `SRUN_A.P [0x2A,0x308)` unit with labeled data; component and reinsertion checks reproduce the canonical bytes.
- Runtime: qualified a natural GX trace for the historical pilot and corrected the Sub-CPU program mapping to `$010000`; later function execution remains only partially observed.
- Matching: enrolled 16 post-pilot units—5 `SRUN_A.P`, 4 `SRUN_M.PRG`, 5 `SRUN_S.PRG`, 2 `SRUN_X.P`—for 17 total authored matches and 2,382 authored bytes including the pilot.
- Queue audit: reconciled `COM_42.P +0x00AC` and `+0x00C8` as PARTIAL at park 1. Direct-anchor audit kept 114 initial skips backed by PARTIAL/BLOCKED spans, reopened 176 that cited only other DEDUP rows, then closed 41 newly eligible direct aliases. Net, 155 aliases remain directly anchored; the queue has 534 closed, 414 open, and no active claims. The audit is in [the dated ledger](pre-park-2026-11-29.md).
- Pipeline: implemented inventory-hash verification, direct PARTIAL/BLOCKED-anchor batch deduplication, and uniqueness-first ranking across 46 executable-bearing files. At canonical commit `f2408d2`, all 97 unit tests passed, doctor returned READY (11/0/0), and the static ISO gate passed.

State: 17 total authored matches (1 pilot + 16 post-pilot); 155 exact aliases are closed on direct PARTIAL/BLOCKED anchors; 414 queue entries remain open.
Evidence: canonical `doctor --full` passed 97 tests and 11 checks (0 warned/failed); `baseline gate --static` passed with ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. All 16 enrolled byte slices and complete mnemonic/size signatures were unique across all 46 verified files.
Next: audit the true boundary and ownership for the `SRUN_A.P +0x193E` provisional queue entry, then claim it only if its dated log and evidence permit.
