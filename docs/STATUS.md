# Status

For current matching rules and the audit trail, use [definitions](definitions.md) and the [central document index](../agent.md).

## VERIFIED

- The supplied four-file Japanese dump is the project's canonical byte reference. ISO length is 190,429,184 bytes; SHA-256 is `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`. Preserve the ISO9660-declared geometry and all 450 trailing zero sectors.
- Strict inventory reconciles 1,211 regular ISO files. The executable-bearing comparison corpus has 46 hash-verified files: 44 game candidates and two suspected-vendor modules. The generated queue has 940 candidate entries; it is not a count of all functions.
- Authored matching count is **25 total**: one historical 734-byte pilot plus 24 post-pilot units (5 `SRUN_A.P`, 5 `SRUN_M.PRG`, 9 `SRUN_S.PRG`, 3 `SRUN_X.P`, and 2 `COM_68.P`). The post-pilot units total 2,922 bytes; total authored coverage is 3,656 bytes.
- The pilot source and all 24 post-pilot units passed the static integrated gate. It preserved all non-target bytes, file layout, WAV/CUE and trailing zero sectors; rebuilt ISO SHA-256 matches canonical. Latest gate receipt SHA-256: `cbc6d9729cdf4b11943cc484d548556b9be43219a6f1ba4c72b21dffa5f22226`.
- All 24 post-pilot byte slices and complete aligned mnemonic/size signatures were checked as unique across the 46 executable-bearing files. Two suspected-vendor modules were comparison-only; this does not assign ownership to unclassified code.
- The legacy-ledger parser reads historical middle-dot and pipe outcomes, including Markdown-wrapped fields, and hash-verifies exact spans before using BLOCKED/PARTIAL entries as dedup anchors. Since the prior checkpoint, deterministic exact-byte batches closed 160 aliases with zero helpers and parks. Current queue totals and the five latest substantive reviews are summarized below.
- The pinned native toolchain and Japanese BIOS are qualified in the canonical workstation checkout. After queue/parser sync, the static gate passed for 25 assembled units: 3,656 authored bytes, 190,425,528 non-target bytes preserved, and canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2`; source receipt SHA-256 remains `cbc6d9729cdf4b11943cc484d548556b9be43219a6f1ba4c72b21dffa5f22226`. The full doctor passed 108 tests and 10 checks with one warning for 13 uncommitted checkpoint paths and no failures. A clean post-commit/post-bundle doctor run is still required.
- Historical natural GX evidence captured the pilot and observed Sub-CPU startup paths. It does not show that all 24 post-pilot units execute at runtime.

## OPEN

- No trustworthy total-function denominator is known. Do not report 25/940 as percent complete.
- Exact ownership and boundaries for suspected Sega/Compile/shared code remain unresolved. `MSCDM.BIN`, `MSCDS.BIN`, and multi-overlay template bodies stay byte-preserved and unauthored.
- `COM_42.P +0x00AC` and `+0x00C8` are PARTIAL, each at park 1. The second is a distinct 32-byte operand variant with a recurring seven-instruction mnemonic/size template. No source was written. The requested 10-active-minute helper cap could not be independently confirmed; the dated ledger records the timing limitation.
- `COM_68.P +0x3DB2 [0x3DB2,0x3E1C)` and `+0x39B6 [0x39B6,0x3A58)` are BLOCKED at park 0: their unique bodies are paired generic callback/state scheduler routines, and no authoritative ownership evidence separates them from suspected shared Compile runtime code. Both remain preserved and unauthored.
- Current journal state: 774 closures (688 DEDUP_SKIPPED, 18 MATCH, 41 BLOCKED, 27 PARTIAL), no active claims, and 166 entries without journal closures. Dated-history filtering leaves 133 selectable entries; all rank Tier 3, with no Tier 1 or Tier 2. The five latest GPT-6 Luna medium reviews produced no new matches: SRUN_S.PRG +0x0290 (shared gate-array poll), +0x1238 (branch veneer to a matched expander), and entry +0x0000 (non-returning startup dispatcher), plus SRUN_X.P +0x441C (likely shared Z80 loader) and +0x290E (recurring overlay vector/setup template). Each is preserved and logged BLOCKED on provenance or boundary. The next preview is SRUN_X.P +0x3202 (26 bytes; exact bytes and signature each recur in 35 files).
- Runtime observations remain incomplete; the newest units have not been observed executing.

## Latest canonical gates

- Latest `python -m tools.doctor --full` after sync passed 108 tests and 10 checks, with 1 warning for the 13 uncommitted checkpoint paths and 0 failures. The explicit static whole-disc gate also passed after sync, preserving 190,425,528 non-target bytes and reproducing canonical ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6c0b6cadd90e96b2`; run doctor again after commit and bundle to confirm a clean checkout.
- `python -m tools.baseline gate --static`: passed for 25 units; pilot map 734 bytes/8 spans/620 code/114 data; ISO `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`; 190,425,528 non-target bytes preserved; receipt SHA-256 `cbc6d9729cdf4b11943cc484d548556b9be43219a6f1ba4c72b21dffa5f22226`.
- The static gate does not check runtime execution. Runtime proof and vendor attribution remain separate open work.
