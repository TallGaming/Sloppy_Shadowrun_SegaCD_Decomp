# Status

For current matching rules and the audit trail, use [definitions](definitions.md) and the [central document index](../agent.md).

## VERIFIED

- The supplied four-file Japanese dump is the project's canonical byte reference. ISO length is 190,429,184 bytes; SHA-256 is `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Preserve the ISO9660-declared geometry and all 450 trailing zero sectors.
- Strict inventory reconciles 1,211 regular ISO files. The executable-bearing comparison corpus has 46 hash-verified files: 44 game candidates and two suspected-vendor modules. The generated queue has 948 direct-call candidate entries; it is not a count of all functions.
- Authored matching count is **17 total**: one historical 734-byte pilot plus 16 post-pilot units (5 in `SRUN_A.P`, 4 in `SRUN_M.PRG`, 5 in `SRUN_S.PRG`, and 2 in `SRUN_X.P`). The post-pilot units total 1,648 bytes; total authored coverage is 2,382 bytes.
- The pilot source and all 16 enrolled units previously passed the static integrated gate. The gate preserved every non-target ISO byte, file layout, WAV/CUE, and trailing zero sector; the rebuilt ISO SHA-256 matched the canonical hash. Receipt SHA-256: `757e4445ca919f3c714801e48fb94e0dfb11794d1b09d27bde53609391fd6e16`.
- The 16 post-pilot byte slices and complete aligned mnemonic/size signatures were rechecked as unique across all 46 executable-bearing files. The two suspected-vendor modules were included in comparison-only mode; this does not assign ownership to unclassified code.
- The first batch proposed 290 aliases; direct-anchor reconciliation retained 114 matches to PARTIAL/BLOCKED spans and reopened 176 that lacked a qualifying direct anchor. A second exact-only pass closed 41 additional aliases. Net, 155 aliases are directly anchored and closed; 176 are open. Queue state has 534 closed, 414 open, and zero active claims. The process used zero helpers and added zero parks; see the journal and [2026-11-29 ledger](pre-park-2026-11-29.md).
- The pinned native toolchain and local Japanese BIOS are qualified. At canonical commit `f2408d2`, `python -m tools.doctor --full` returned READY: 11 checks passed, 0 warned, 0 failed; all 97 unit tests passed. `python -m tools.baseline gate --static` separately passed. The verified bundle is `shadowrun-queue-test-fix-f2408d2.bundle`, SHA-256 `940d8cee441fca22565d553fadc8b1cd44846dea69876f7384e56b60a06910d8`.
- Historical natural GX evidence captured the pilot and observed Sub-CPU startup paths. It does not show that all 17 authored units execute at runtime.

## OPEN

- No trustworthy total-function denominator is known. Do not report 17/948 as percent complete.
- Exact ownership and boundaries for suspected Sega/Compile/shared code remain unresolved. `MSCDM.BIN`, `MSCDS.BIN`, and multi-overlay template bodies stay byte-preserved and unauthored.
- `COM_42.P +0x00AC` and `+0x00C8` are PARTIAL, each at park 1. The second is a distinct 32-byte operand variant with a recurring seven-instruction mnemonic/size template. No source was written. The requested 10-active-minute helper cap could not be independently confirmed; the dated ledger records the timing limitation.
- Function-by-function runtime observations are incomplete. The next queue preview, `SRUN_A.P +0x193E`, has a provisional extent and needs boundary/ownership review before matching work.

## Latest canonical gates

- `python -m tools.doctor --full`: READY at `f2408d2`; 11 checks passed, 0 warned, 0 failed. Unit suite: 97 passed.
- `python -m tools.baseline gate --static`: passed; pilot map verified (734 bytes, 8 spans, 620 code bytes, 114 data bytes); ISO `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; 190,426,802 non-target bytes preserved.
- The static gate does not check runtime execution. Runtime proof and vendor attribution remain separate open work.
