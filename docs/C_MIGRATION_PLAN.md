# C decompilation audit and migration plan
**User direction update — 2026-12-02:** the matching-C/readable-assembly recommendations below are historical audit context. The active project direction is original-binary static recompilation for a native N64 port. Assembly matching is paused; follow [CODE_MAP_BRIEF.md](CODE_MAP_BRIEF.md). No compiler-origin inference is needed to authorize code mapping.

**Status: AUDIT COMPLETE; MIGRATION NOT RECOMMENDED. Plan revision 1, dated 2026-12-02.** This read-only audit changed no source, manifest, queue, or bundle. It asks whether the project should move from matching assembly to a matching C decompilation, and how. The evidence below shows that the shipped game code was **not produced by a C compiler**. A matching C decompilation in the N64, PS1, or GBA sense has no original compiler to calibrate against. The plan therefore puts a falsification gate (Phase 1) before any C investment and recommends a readable-assembly track as the default outcome.

Each count below is labeled **MEASURED** (reproduced in this audit from the canonical bytes) or **PLANNED** (not yet done). No planned step is a verified gate.

## 0. Bottom line

1. **Origin: hand-written 68000 assembly, not C or a hybrid.** The corpus has 44 game-candidate files, 21,479 Ghidra bodies and 338,277 strictly decoded M68000 instructions. Across all of it there are **zero** `LINK`/`UNLK` frames and **zero** caller stack cleanups after calls. There are also zero `PEA`s, zero plain `MOVE`-to-`-(A7)` argument pushes, zero `EXT.W`/`EXT.L` instructions, and only 3 `(A7)`/`d16(A7)` operands. Every 68000 C compiler of the era emits these. The code instead shows idioms no C compiler emits: coroutine tasks that pop their own return address, carry-flag status returns, branches into other routines' bodies, `BRA` to the next instruction, single-register `MOVEM`, and `MOVE #imm` where `MOVEQ` would fit.
2. **Toolchain: an unidentified 68000 macro assembler producing flat absolute images, not a compiler.** No executable contains a toolchain, runtime, or copyright string. Overlays carry no object or linker header, only a 42-byte self-copy stub. The assembler's encoding behavior is already reproduced exactly by the pinned `vasm 1.9a -Fbin -m68000 -no-opt`, as verified by 238 byte-exact units and the whole-ISO SHA-256 gate.
3. **Existing 238 units: 0 show C-compiler ABI evidence.**
   - 131 units (15,464 bytes) contain at least one construct a C compiler cannot emit from portable C.
   - 88 units (7,634 bytes) are hand-written in style.
   - 19 trivial leaf/glue units (1,146 bytes) are ABI-neutral.
4. **Real scope:**
   - 21,479 function *instances*, but only **3,320 exact-distinct bodies** (328,340 bytes) and about **2,074 distinct routine shapes** once overlay link addresses are normalized (186,158 bytes).
   - About 1,100 of those shapes are a common overlay engine assembled into many overlays.
   - `MSCDM.BIN`/`MSCDS.BIN` (17 Ghidra functions) are Compile's cross-title Mega-CD driver, shared byte-for-byte with Robo Aleste.
   - None of this is C.
5. **Recommendation:**
   - Keep `.asm` as the matching source of truth, because it is the original language.
   - Spend the "decompilation" effort on symbolized, include-structured, documented assembly plus optional *non-matching* C reference pseudocode.
   - Run the 5-function C calibration in Phase 1 only as a bounded falsification test. Its predicted result is 2/5 trivial matches that prove nothing and 3/5 structural failures. A local vbcc probe already produced exactly that result (section 2.6).

## 1. Audit verdict

### 1.1 Method and inputs (MEASURED)

- **Units:** the 238 accepted units (the 734-byte pilot plus 237 `src/units/*.asm`), decoded from their canonical slices in `extracted/full/files/` using the `reference/manifest.json` ranges.
- **Corpus:** every exact body range in the schema-2 `reference/ghidra_function_discovery.json` (44 files, 21,479 bodies), decoded with pinned Capstone 5.0.7 in strict M68000 mode. Overlay and `SRUN_M.PRG` addresses use the documented `$FF0000` base.
- **Raw scans:** even-aligned opcode scans over all 46 executable-bearing files, including data regions, for compiler prologue, epilogue and cleanup opcodes. Printable-string scans used a minimum of 8 characters.
- **Calibration probe:** the locally pinned but inactive `vbccm68k` (vbcc V0.9i pre, m68k code generator V1.15) and `vasmm68k_mot` compiled and assembled C versions of 5 small units in a scratch directory outside the repository (section 2.6).

The detection scripts were scratch files and are not committed. Phase 1 step 1 turns them into a committed, test-covered `tools/origin_audit.py` before any decision relies on re-running them.

### 1.2 Corpus fingerprint: what a C compiler would leave vs. what is present (MEASURED)

| Idiom | Every surveyed 1990s 68k C compiler | Observed in 338,277 instructions |
|---|---|---:|
| `LINK An,#d` / `UNLK An` stack frame | Emitted by default (Microtec, InterTools, Green Hills, Aztec, Lattice/SAS, GCC without `-fomit-frame-pointer`) | **0 / 0** (raw `4E56` at even offsets in all 46 files: **0**) |
| Caller pops stack args (`ADDQ.L #n,A7` / `LEA d(A7),A7` after `JSR`/`BSR`) | Always, for stack-argument calls | **0** (raw `588F`/`508F`/`4FEF` in 44 game files: **0**) |
| Stack args/locals (`d16(A7)`, `d16(A6)`) | Pervasive | **3** `(A7)` operands in total |
| Argument pushes (`PEA`, `MOVE.L x,-(A7)`) | Pervasive | **0 / 0** |
| `EXT.W`/`EXT.L` for char/short promotion | Pervasive | **0** |
| `MOVEQ` for constants −128…127 into Dn | Always | **468** `MOVEQ` vs **10,882** `MOVE #imm,Dn` with MOVEQ-eligible values |
| `MOVE #0` instead of `CLR`/`MOVEQ #0` | Rare | **1,686** (with 15,597 `CLR`) |
| Single-register save via `MOVEM` | Never (uses `MOVE.L Dn,-(A7)`) | **6,813** |
| Call immediately followed by `RTS` (no tail call) | Optimizers fold it into a jump or epilogue | **1,232** |
| Callee returns status in the carry flag (`BCC`/`BCS` right after a call) | Not expressible in C | **2,361** |
| Routine pops its own return address at entry (task/coroutine yield) | Not expressible in C | **888** |
| Absolute resume-PC stored into a task record (`MOVE.L #$FFxxxx,d(A0)`) | Not expressible in C | **870** |
| Branch into another routine's body (shared tails) | Not emitted | **6,696** |
| `SR` writes (interrupt-mask changes) | Only via inline asm or intrinsics | **3,317** |
| `BRA` to the next instruction | Removed by every jump optimizer | **289** |
| `x*2` as `LSL #1` vs `ADD Dn,Dn` | Compilers prefer `ADD` | **3,144** vs **200** |

**Verdict:** no C compiler output exists in the 44 game modules at any measurable rate. The game is not a C/asm hybrid in any sense this audit can detect.

### 1.3 Breakdown of the 238 accepted units (MEASURED)

| Class | Units | Bytes | Definition |
|---|---:|---:|---|
| C-compiler ABI evidence | **0** | 0 | Any frame, stack argument, caller cleanup or compiler promotion. |
| H1: structurally non-C | **131** | 15,464 | At least one of: coroutine return-pop (17), resume-PC store (22), carry-flag protocol (55), branch into another routine (23), SR write (23), direct hardware register (27), `BRA` to next (5). |
| H2: hand-written style | **88** | 7,634 | No H1 marker, but register-passed inputs, `DBRA` loops (65 units overall), `MOVE #0` (31 units), single-register `MOVEM` (114 instances across units), and only 11 `MOVEQ` against 223 MOVEQ-eligible immediates across all units. |
| N: ABI-neutral leaf/glue | **19** | 1,146 | Short straight-line stores, loads or calls with no discriminating idiom. Any assembler programmer or compiler could produce them. |

The 19 N-class units are SRUN_A `+04BE`, `+1346`, `+564A`, `+661C`, `+6D52`, `+A896`; SRUN_M `+0436`; SRUN_S `+0216`, `+0274`, `+153C`; SRUN_X `+0298`, `+375A`, `+3830`; COM_30 `+A562`; COM_32 `+A512`; COM_34 `+A544`; COM_68 `+238E`, `+5A8A`, `+711E`. Even these show hand habits, not compiler output:

- `+564A` loads through callee-saved `A4` without saving it.
- `+A896` saves a single register with `MOVEM`.
- `+1346` and `+5A8A` end with `BSR`/`RTS` instead of a tail call.
- `+1346` tests a register right after `MOVE` set the flags.

### 1.4 What the `.asm` phase actually gained

- **A working exact-reconstruction pipeline:** pinned and qualified tools, per-unit build plus canonical comparison, reinsertion that preserves 190,404,940 non-target bytes, whole-ISO SHA-256 `ce442155…6b2`, receipts and full-history bundles. This pipeline is language-agnostic and carries forward unchanged.
- **238 readable, commented, byte-exact units (24,244 bytes) in the original source language.** That is about 7.4% of distinct exact body bytes and about 1.8% of all instance body bytes. Because the original is assembly, these units *are* the matching decompilation; they are not an intermediate step toward C.
- **Recovered architecture knowledge:**
  - The `$FF0000` overlay model and its self-copy stub.
  - The A0 task-record and coroutine convention (resume PC at `$2(A0)`, saved return at `$38(A0)`).
  - The carry-flag status protocol.
  - The Word RAM (`$20xxxx`/`$21xxxx`) record and grid structures.
  - Sub-CPU BIOS entry use (`JSR $5F22.w`/`$5F16.w`/`$5F3A.w`/`$5F10.w` in `SRUN_S.PRG`).
  - The census and ownership framework.
- **Encoding rules:** explicit `.w`/`.s` branch widths and `.l` absolute forms, captured in [FLAG_EVIDENCE.md](FLAG_EVIDENCE.md) and [PRAGMAS.md](PRAGMAS.md).

What it did **not** gain: any evidence or tooling for a C compiler, because there is none to find.

## 2. Toolchain

### 2.1 Binary and header forensics (MEASURED)

- **Strings:** none name a toolchain, runtime, library, compiler or copyright. Printable runs are game data, for example `SHADOWRUN_0` save names, the `SRUN_S.PRG` file-name table, debug and menu labels such as `ADVENTURE`, `COMBAT`, `MATRIX` and `S2 -> n`, and the CIRCUS NETWORK text.
- **The 42-byte `.P` / `SRUN_M.PRG` header is a self-relocating copy stub, not a linker header.** It consists of:
  - `BRA.W size` at offset 0, so calling the image at +0 returns its copy length
  - `LEA -6(PC),A0`, then `LEA $FF0000,A1`
  - `JSR size(PC)` → `LSR.L #1,D0`, `SUBQ.L #1,D0`, then split into two `DBRA` counters
  - `MOVE.W (A0)+,(A1)+` loop
  - `JMP $FF002A`

  The `size` routine is an ordinary in-image routine whose offset depends on module layout (for example `SRUN_A.P` +0x405A, `COM_10.P` +0x2D12). It is `MOVE.L #$BD00,D0; RTS`, where `$BD00` is the 48,384-byte file length; COM_23/24 and the +0x3A4A family copy `#$B200` bytes instead. There is no relocation table, symbol table, or a.out, COFF, ELF, X68000 `HU` or Sega object signature. Code is position-dependent at `$FF0000`: 10,836 `LEA abs.l` against 1 `LEA (PC)`, and 394 in-overlay `JSR abs.l`.
- **`SRUN_S.PRG`** is the Sub-CPU program, base-0 analyzed. It calls the Sub-CPU BIOS through absolute-short `JSR $5Fxx.w` entries (15 sites).
- **`MSCDM.BIN` / `MSCDS.BIN`** start with `BRA.W` jump tables, contain no frames, and use `ADDQ.L #4,A7` only to discard return addresses before a `BRA` (2 sites). Previously verified cross-title runs with Robo Aleste (Compile, 1992) make them Compile's shared Mega-CD driver, which is also assembly. The preservation policy is unchanged.

### 2.2 Candidate compiler comparison (MEASURED against 2.1 and 1.2)

| Candidate | Expected fingerprint | Present? | Verdict |
|---|---|---|---|
| Microtec Research `mcc68k` | `LINK A6` frames, stack args, `ADDQ/LEA` cleanup, `MOVEQ`, `EXT` | No | Excluded |
| Intermetrics InterTools C | `LINK A6`, stack args, caller cleanup | No | Excluded |
| Green Hills `c68000` | Frames or `-fomit` style `d(A7)` locals, cleanup, `MOVEQ` | No | Excluded |
| GCC 2.x m68k | `LINK A6` (or `d(A7)` with `-fomit-frame-pointer`), `addql #n,sp` after calls, `moveq`, `extw`/`extl`, no `BRA`-to-next | No | Excluded |
| Manx Aztec C | `LINK A5`/`A6`, stack args, cleanup | No | Excluded |
| Lattice / SAS/C (including `__regargs`) | Register args possible, but still `MOVEQ`, `EXT`, `d(A7)` locals and saved-register discipline | No | Excluded |

None of these fits even a small fraction of the corpus. Even a register-argument compiler variant would leave thousands of `MOVEQ`, `EXT` and stack-local sites across 21k routines; the corpus has 468, 0 and 3. There is no "#1 suspect C compiler", and acquiring one would not produce matching output.

### 2.3 Assembler fingerprint (MEASURED)

- **Backward branches are auto-sized:** all 1,803 backward branches that fit 8 bits are `.S`, and 0 are `.W`.
- **Forward branches are not auto-sized:** 24,415 are `.S`, and 9,962 are `.W` although `.S` would fit. This is the classic "size known only for already-seen labels" assembler profile.
- **No absolute-short optimization:** 44,182 `abs.l` operands are short-encodable, against 118 `abs.w`.
- **No `MOVE`→`MOVEQ`/`CLR` peephole.**
- **Output is a flat absolute image per overlay.**

This profile fits several Japanese-studio 68000 assemblers (SNASM68K/ASM68K-style defaults, Microtec ASM68K, X68000 HAS with optimization disabled). No string identifies which one. The project already reproduces the behavior deterministically: `vasmm68k_mot -Fbin -m68000 -no-opt` with explicit widths in source. **No new assembler is needed for matching.**

### 2.4 Local environment inventory (MEASURED 2026-12-02)

| Tool | Location | Status |
|---|---|---|
| vasm 1.9a (`vasmm68k_mot`, `_std`, `_madmac`) | `dependencies/vasm-package/vbcc/bin/` | Active and pinned for `_mot`; the others are unused. |
| vbcc V0.9i pre, m68k code generator V1.15 (`vbccm68k.exe`, `vbccm68ks.exe`, `vc.exe`) | same | Present in the pinned archive, inactive and not locked. Supports `__reg("dN")` register parameters. |
| vlink V0.17a | same | Inactive; no linker is needed. |
| w64devkit 2.5.0 (GCC 15.2.0) | `dependencies/w64devkit-2.5.0/` | x86-64 host compiler only (emulator builds). |
| WSL Ubuntu 26.04.1 (host `gcc`, Python 3, Ghidra 12.2 `analyzeHeadless`) | `~/.local/bin` in WSL | Discovery only; **no m68k cross compiler installed.** |
| Capstone 5.0.7, scdtools, BlastEm 1.0.0, Genesis Plus GX | pinned per [TOOLCHAIN.md](TOOLCHAIN.md) | Active (decode, runtime). |
| `m68k-elf-gcc` / `m68k-linux-gnu-gcc` | none | Not installed (Windows or WSL). |

**To acquire:** nothing is needed for matching. For the Phase 1 falsification test only, add one GCC m68k cross compiler, for example WSL `apt install gcc-m68k-linux-gnu`. Pin it in `config/tools.lock.json` like every other tool.

### 2.5 ABI rules any C experiment must honour

Section 1 shows the original "ABI" is per-routine and register-based:

- Arguments and results are in `D0`–`D2` and `A0`–`A1`; `A0` is the current task record.
- Status comes back in the carry flag.
- Callee-saved registers do not exist as a convention (`A4` is clobbered freely).
- Globals sit at fixed absolute addresses (`$FFxxxx` work RAM, `$20xxxx`/`$21xxxx` Word RAM).
- There are no stack frames.

A C experiment therefore needs:

- Per-prototype register binding: vbcc `__reg("d0")`, or GCC `register … asm("d0")` locals and call wrappers.
- Globals placed by absolute-address macros or linker symbols.
- Frame-pointer omission.
- Assembly of the compiler's `.s` output with `-no-opt`, so the assembler cannot alter compiler choices.

Carry-flag returns, coroutine yields, shared tails and SR writes have no C form. Units with those constructs need inline asm, which defeats the purpose.

### 2.6 Calibration probe already run (MEASURED, scratch only)

Five small units were written as straightforward C, compiled with local `vbccm68k -cpu=68000 -O=0/1/2`, assembled with `vasmm68k_mot -Fbin -m68000` at each unit's `org`, and compared to canonical bytes:

| Unit | Bytes | Construct | Result at any `-O` |
|---|---:|---|---|
| SRUN_M.PRG +0x0436 startup counters | 34 | four absolute stores | **MATCH** (O0, O1 and O2) |
| SRUN_X.P +0x375A stream-state cleanup | 18 | call + two `CLR.B` | **MATCH** (O0, O1 and O2) |
| SRUN_A.P +0x564A Word RAM pair mirror | 20 | `LEA …,A4` / `(A4)+` | DIFF: vbcc uses `A1`/`A0` and separate `ADDQ`; 28–48 bytes |
| SRUN_A.P +0x6D52 derived runtime flag | 36 | `D0` register argument + two `RTS` exits | DIFF: zero-extends with `MOVEQ #0,D0`, `MOVE.B` instead of `TST.B`, single exit |
| SRUN_S.PRG +0x0274 shared counter ack | 28 | volatile poll loop | DIFF: different loop shape at O1 (20 bytes); at O0/O2 vbcc spills to a stack temporary and emits a `CMP` form vasm rejects for 68000 |

**Caveat:** the probe kept vbcc's own `opt` directives, so vasm optimizations were on. That contributes to the +0x0274 O1 difference (absolute→PC-relative). The +0x564A and +0x6D52 differences are code-generation choices. The two matches are straight-line stores that every compiler and every assembler programmer writes identically. They are **zero-information matches** about origin.

## 3. True scope (MEASURED)

| Measure | Count | Bytes | Meaning |
|---|---:|---:|---|
| Ghidra function instances (44 files) | 21,479 | 1,355,508 | Per-overlay copies counted separately; not a source-routine count. |
| Exact-distinct bodies | 3,320 | 328,340 | Upper bound on distinct source routines. |
| Address-normalized distinct shapes | 2,074 | 186,158 | `$FFxxxx` operands and intra-routine branch targets normalized; approximate lower bound on distinct source routines. |
| – unique to one SRUN file | 417 | 31,556 | Main/system/Sub-CPU-specific game code. |
| – shared among SRUN files only | 19 | 1,528 | |
| – unique to one COM overlay | 551 | 66,942 | Overlay-specific (scene/battle/matrix) logic. |
| – shared among COM overlays only | 910 | 78,858 | COM overlay engine and per-family variants. |
| – shared by SRUN and COM | 177 | 7,274 | Overlay kernel (interrupts, DMA, Word RAM transfer, task scheduler). |
| `MSCDM.BIN` + `MSCDS.BIN` (excluded) | 17 functions | 8,846 file bytes | Compile cross-title driver; preserve. |

**Overlay layout families** (offset of the size routine that the offset-0 `BRA.W` targets, which reflects module layout):

- 31 overlays share `+0x2D12`. Each repeats about 440 engine routines (~26 KB) plus about 35 overlay-specific routines (~5.7 KB). COM_50 is the exception, with 180 unique bodies.
- COM_23/24 use `+0x34A8`.
- COM_42/43/44 and COM_53/54/74 use `+0x3A4A`.
- COM_68 uses `+0x2FB6` and carries 330 unique bodies.
- 44 bodies (1,070 bytes) appear in at least 40 files.

**Scope implications:**

- The realistic total is about **2,100–3,300 distinct hand-written routines (~186–328 KB)**, not 21,479.
- The proportion of compiled C is **≈0%**.
- About half of the distinct work is a common engine linked into many overlays at different addresses. That is the main lever for coverage (section 4, Track A step 3). It requires a user decision, because [AGENTS.md](../AGENTS.md) currently forbids authoring multi-overlay shared routines.
- The 238 units cover about 7.4% of distinct exact body bytes. The game-authored denominator remains **UNKNOWN** under [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md) until ownership is classified; this audit does not change that status.

## 4. Strategy options

| Track | What it is | Matching? | Cost | Recommendation |
|---|---|---|---|---|
| **A. Readable-assembly decompilation** | Keep `.asm` authoritative. Replace hex addresses with symbols, share RAM/struct include files, add macros for the task and carry idioms, write per-routine C-like pseudocode comments, and use one source for many identical overlay instances. | Yes (unchanged gate) | Low–medium | **Default.** It delivers most of what a C decomp offers for human understanding, in the original language. |
| **B. Non-matching C reference** | Ghidra-assisted C for documentation and semantic understanding, kept *outside* the ISO build. Optionally validated against emulator traces. | No | Medium–high | Optional, after Track A symbolization. |
| **C. Matching C** | `.c` units compiled to exact bytes. | Only for ABI-neutral trivial leaves | High for little yield | **Only if Phase 1 passes its discriminating cases**, which this audit predicts it will not. |

## 5. Build and gate architecture for mixed units (PLANNED, needed only for Track C or one-source-many-sites)

Invariants that never change:

- The canonical ISO SHA-256 gate.
- Non-overlap validation.
- No `incbin` of reference bytes.
- Vendor preservation.
- Per-unit canonical comparison before reinsertion.
- Receipts.

Byte identity stays the only acceptance criterion, whatever the source language.

1. **Manifest schema 2** (`reference/manifest.json`):
   - Add optional `"language": "asm" | "c"` (default `asm`) and `"toolchain": "<lock key>"` to each unit.
   - Keep `authored_source`, `start`, `end_exclusive`, `length` and `sha256` exactly as today.
   - For one-source-many-sites, allow `"instances": [{file, file_lba, start, end_exclusive, sha256, org}]` under one source, each verified independently.
   - Schema 1 manifests must keep validating unchanged.
2. **Lock file** (`config/tools.lock.json`):
   - Add one entry per compiler: executable hash, version banner, an exact flag vector such as `vbccm68k -quiet -cpu=68000 -O=1`, and a post-assembly vector that must be `vasmm68k_mot -Fbin -m68000 -no-opt`.
   - Strip or forbid `opt` directives in generated `.s`.
   - Refuse any unpinned compiler.
3. **Build path** (`tools/assembly_units.py` → a new `tools/units.py` dispatcher):
   - `c`: compile → generated `.s` (kept as a build artifact and receipt input) → prepend `org` and absolute-symbol `equ`s from a shared symbol file → vasm flat binary.
   - `asm`: the current path, unchanged.
   - Both feed the existing `verify_unit` and `insert_units`.
   - Receipts add the compiler hash, flags and generated-`.s` SHA-256.
4. **Symbols:** add a single generated `src/include/symbols.inc` (and a `symbols.h` mirror), giving RAM, Word RAM and routine addresses per overlay. Tracks A and C both use it, which removes hex literals from sources.
5. **Gates:**
   - `python -m tools.baseline gate --static` and `tools.doctor --full` stay the acceptance commands.
   - Add tests: mixed-language manifests, refusal of unpinned compilers, refusal of `opt` directives, `instances` overlap checks, and an unchanged whole-ISO hash with an all-`asm` manifest.

## 6. Phased roadmap

### Phase 0 — Decision (this document)

The user chooses: Track A only; Track A plus a bounded Phase 1; or Phase 1 first. The user also decides separately whether the "preserve multi-overlay shared routines" rule may be relaxed for routines with in-game ownership evidence. That rule governs the largest coverage lever.

### Phase 1 — 5-function C calibration (falsification gate, PLANNED, about one session)

1. Commit `tools/origin_audit.py` with tests that reproduce sections 1.2–1.3 and 3 from canonical bytes (`--check` mode).
2. Calibration set, chosen to include two controls and three discriminators:
   - Controls: SRUN_M +0x0436 and SRUN_X +0x375A, straight-line stores expected to match under any compiler.
   - Discriminators: SRUN_A +0x564A (`A4` use), SRUN_A +0x6D52 (register argument and two exits), and SRUN_S +0x0274 (poll loop).
3. Compilers:
   - Pinned vbcc (local), using `__reg()` prototypes, at `-O=0/1/2`.
   - One pinned GCC m68k cross compiler (WSL), using `-m68000 -fomit-frame-pointer -O1/-O2/-Os`, register-asm locals and absolute-address macros.
   - All output assembled with `-no-opt` after stripping `opt` lines.
   - Cap: 20 flag combinations and 30 active minutes per function, in line with [definitions.md](definitions.md) budgets.
4. Record every combination in a dated ledger with byte diffs. Write C sources only in an ignored scratch area; Phase 1 changes no manifest.
5. **Pass criterion:** all three discriminators match byte-for-byte from C without inline asm, under one flag set shared with the controls.

   **Kill criterion:** any discriminator fails across the matrix. This is the expected outcome, consistent with section 2.6.

### Phase 2 — Gate decision

- **If Phase 1 fails (expected):** close Track C. Record the result in [FLAG_EVIDENCE.md](FLAG_EVIDENCE.md) and [PERMUTER.md](PERMUTER.md) as a rejected compiler hypothesis, and proceed with Track A.
- **If Phase 1 passes:** pilot 20 more N/H2-class units in C under the section 5 architecture before scaling. H1 units stay assembly permanently.

### Phase 3A — Readable-assembly decompilation (default, PLANNED)

1. **Symbol extraction.** Generate `src/include/symbols.inc` from matched units, the Ghidra catalog and the census. Each overlay has its own `$FF0000` namespace.
2. **Mechanical refactor of the 238 units.** Use symbols, `rsreset`/`rs.x` struct layouts for task records and Word RAM records, and macros for task yield and carry return. The per-unit byte gate proves each refactor is a no-op.
3. **One source, many sites (requires the Phase 0 rule decision).** For exact-body groups with in-game ownership evidence, author once with `org`-parametrized include instances. About 1,100 shared shapes account for about 20,500 of the 21,479 instances.
4. **Continue Tier 3 matching** under the existing queue rules, with symbolized sources.
5. **Add structured pseudocode** to each unit header (C-like, explicitly non-compiled) to give readers C-level readability without a fake toolchain.

### Phase 3B — Non-matching C reference (optional, PLANNED)

- Produce per-module C reference files from symbolized assembly plus Ghidra decompilation, under `docs/` or a separate `ref/` tree.
- Never feed them into the ISO build.
- Validate semantics against emulator traces only where runtime evidence exists.

## 7. Rules this plan does not change

- Never modify the canonical dump.
- Never overwrite or delete bundles.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and suspected vendor/shared code unless the user changes that rule.
- Keep the whole-ISO SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2` as the final gate.
- Do not label a planned step verified.
- The [definitions.md](definitions.md) language row ("prefer clear commented C when feasible") stays as written. This audit shows C is *not feasible* for matching game code, so assembly remains the accepted form under that same row.

## Appendix A — Calibration probe C source (scratch, reproduced for review)

```c
#define W16(a) (*(volatile unsigned short *)(a))
#define W32(a) (*(volatile unsigned long *)(a))
#define B8(a)  (*(volatile unsigned char *)(a))
void startup_counter_init(void) {            /* SRUN_M.PRG +0x0436 */
    W32(0xFFBD28) = 10000; W16(0xFFBD2C) = 3; W16(0xFFBD2E) = 1; W16(0xFFBD22) = 0;
}
void word_ram_pair_mirror(void) {            /* SRUN_A.P +0x564A */
    volatile unsigned short *p = (volatile unsigned short *)0x204400;
    W16(0xFFCEAA) = *p++; W16(0xFFCEAC) = *p++;
}
extern void helper_2456(void);
void stream_state_cleanup(void) {            /* SRUN_X.P +0x375A */
    helper_2456(); B8(0xFFCEB0) = 0; B8(0xFFC414) = 0;
}
void shared_counter_ack(void) {              /* SRUN_S.PRG +0x0274 */
    unsigned short ack = W16(0x10214);
    while (ack == W16(0x10212)) { }
    W16(0x10214) = W16(0x10212);
}
extern void runtime_test_helper(__reg("d0") unsigned short v);
void derived_runtime_flag(void) {            /* SRUN_A.P +0x6D52 */
    runtime_test_helper(W16(0xFFCFF4));
    if (B8(0x21AB0C) != 0) { W16(0xFFC020) = 1; return; }
    W16(0xFFC020) = 0;
}
```

Compiled with `vbccm68k.exe -quiet -cpu=68000 -O=<0|1|2> probe.c -o=probe_O<n>.s`. Each function was assembled with `vasmm68k_mot.exe -quiet -Fbin -m68000` after prepending `org <runtime address>` and `equ`s for `_helper_2456 = $FF2456` and `_runtime_test_helper = $FFB8EC`, then compared with the canonical slice.
