# Code-map brief: function counts, ownership, and gaps

**Status: CODE MAP GENERATED 2026-12-02; explicit unresolved items remain.** Mapping tools, metadata and PC exports are new; assembly/pilot source, manifest ranges, matching claims and the raw ISO remain unchanged. This brief hands the function knowledge gathered during the [C migration audit](C_MIGRATION_PLAN.md) to the next phase: **code mapping for static recompilation**.

The project's end goal is now a native **Nintendo 64 port** built by 68000→C static recompilation, with no PC port. The tools are mstan's `segacdrecomp` / `segagenesisrecomp` / `m68k-recomp-core`, with the output ported to libdragon. A recompiler works from the original binaries, so byte-exact assembly matching is **paused**. What the port needs is a complete, evidence-backed map of every executable entry point and every code/data byte.

Labels used throughout:
- **Counts** were reproduced from canonical bytes using the schema-2 Ghidra catalog, the [census reconciliation audit](../reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.json), and strict Capstone 5.0.7 M68000 decoding.
- **Inference** marks a role or meaning that is not proven.

## 1. What the code is

- The game code is **hand-written 68000 assembly** in all 44 game-candidate files. There is no C compiler output (evidence in [C_MIGRATION_PLAN.md](C_MIGRATION_PLAN.md)).
- **House conventions** (these matter for mapping):
  - `A0` = the current task/record.
  - Coroutine tasks pop their own return address at entry. There are **888** routines like this.
  - Resume PCs are stored into task records with `MOVE.L #$FFxxxx,d(A0)`.
  - Status comes back in the **carry flag**.
  - Branches land in other routines' bodies (**6,696** sites).
  - All indirect control flow goes through address registers: **1,020** `JMP (An)`/`JMP d(An)` and **473** `JSR (An)`-family sites. There are **0** PC-indexed jump tables.
- **Main-CPU programs** (`SRUN_M.PRG`, `SRUN_A.P`, `SRUN_X.P`, `COM_*.P`) are flat absolute images.
  - Each begins with a 42-byte stub that copies the image to `$FF0000` and jumps to `$FF002A`.
  - Offset 0 is `BRA.W size`, where `size` is `MOVE.L #len,D0; RTS`.
  - Every main overlay therefore runs at **the same `$FF0000` base**.
- **`SRUN_S.PRG`** is the Sub-CPU program, at base `$010000` per [LAYOUT.md](LAYOUT.md).
  - It calls the Sub-CPU BIOS through `JSR $5F22.w`/`$5F16.w`/`$5F3A.w`/`$5F10.w`.
  - It contains the full disc file-name table.

## 2. Counts and what is left

| Measure | Count | Bytes |
|---|---:|---:|
| Ghidra function instances (44 files) | 21,479 | 1,355,508 body bytes |
| Exact-distinct bodies | **3,320** | 328,340 |
| Address-normalized distinct shapes (`$FFxxxx` operands and intra-routine targets masked) | **~2,074** | ~186,158 |
| Distinct (CPU, PC, instruction bytes) keys over all known instructions | **72,543** | from 338,277 instruction instances |
| Bytes in the 44 files outside every exported Ghidra body | 741,388 | (data or unmapped code) |
| Entries with no decoded call and no literal pointer (root evidence missing) | 4,222 | — |

The 72,543 keys are the measured catalog instruction-key count, not a proven final entry count or an 8 MB memory-fit guarantee. Treating every even address as an entry would give about 1.05M instead; new mapped code can add keys and overlay identity/state must still be preserved.

### Done versus left (exact-distinct bodies)

| Ownership class | Total | Matched | Left | Bytes left |
|---|---:|---:|---:|---:|
| Unique to one SRUN file (core game) | 455 | 151 | 304 | 22,312 |
| Unique to one COM overlay (area-specific) | 1,322 | 70 | 1,252 | 166,946 |
| Shared among SRUN files only | 14 | 1 | 13 | 518 |
| Shared among COM overlays only (COM overlay engine) | 1,364 | 0 | 1,364 | 110,482 |
| Shared by SRUN and COM (overlay kernel) | 165 | 0 | 165 | 6,858 |
| **Total** | **3,320** | **222** | **3,098** | **307,116** |

Address-normalized, about **1,853 of ~2,074** shapes are left. The 238 accepted units (24,244 bytes) map onto 222 exact groups; a few units do not align one-to-one with Ghidra bodies (see the census audit's 31 differing units).

## 3. What belongs to what

| Class | Members | Policy for **authoring** (decomp) | Policy for **recompilation** (port) |
|---|---|---|---|
| Sega CD BIOS | Not on disc; the user's validated Japanese BIOS | Out of scope | Recompiled from the owned BIOS file by segacdrecomp's recipe |
| Compile Mega-CD driver (vendor) | `MSCDM.BIN` (7,562 B, 12 fns), `MSCDS.BIN` (1,284 B, 5 fns); byte-shared with Robo Aleste | Preserve; never author | **Must be mapped and recompiled**: it executes. Its runtime load base is still unresolved. |
| Overlay kernel | 165 exact bodies (177 shapes) present in both SRUN and COM files: interrupt, DMA/Word RAM transfer, task services. Example: the 36-byte `$200000`→`$FFC352` Word RAM copy helper in 34 files | Preserve (multi-overlay rule) | Map once per address/bytes key |
| COM overlay engine | 1,364 exact bodies (910 shapes) shared only among COM overlays | Preserve (multi-overlay rule) | Map once per key; most share the same offsets across a layout family |
| Area-specific overlay code | 1,322 exact bodies (551 shapes) unique to one COM file | Game-authored candidate | Map per overlay |
| Core game programs | 455 exact bodies unique to `SRUN_M`/`SRUN_A`/`SRUN_X`/`SRUN_S` | Game-authored candidate | Map per file |

### Files and inferred roles

| File | Role (inference unless marked) | Fns | Unique / shared | Matched units (bytes) | Body / outside bytes | No-root entries | `JMP (An)` / `JSR (An)` | Coroutine entries |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `SRUN_S.PRG` | **Sub-CPU program** (verified: BIOS calls, file table) | 27 | 26 / 1 | 22 (2,204) | 1,610 / **14,774** | 5 | 0 / 0 | 0 |
| `SRUN_M.PRG` | Main program; strings `ADVENTURE`/`COMBAT`/`MATRIX` and `S2 -> n` debug labels suggest a mode/system controller | 296 | 122 / 174 | 28 (3,268) | 17,370 / **31,014** | 38 | 13 / 2 | 7 |
| `SRUN_A.P` | Overlay with the pilot controller and "CIRCUS NETWORK" text | 405 | 230 / 175 | 94 (7,776) | 25,024 / 23,360 | 77 | 19 / 2 | 11 |
| `SRUN_X.P` | Overlay; **80% of its bytes lie outside known bodies** | 192 | 78 / 114 | 23 (1,990) | 9,478 / **38,906** | 27 | 7 / 2 | 1 |
| `COM_68.P` | Area overlay with grid/cursor record logic (matched units); possibly the Matrix grid | 534 | 330 / 204 | 54 (7,936) | 35,426 / 12,958 | 115 | 29 / 17 | 24 |
| `COM_50.P` | Area overlay with 180 unique bodies | 522 | 180 / 342 | 1 (50) | 33,054 / 15,330 | 109 | 27 / 13 | 24 |
| Other 30 `+0x2D12` COM overlays | Area overlays sharing the main layout (COM_10–14, 20–22, 30–35, 40–41, 51–52, 60–67, 70–73) | 518–534 each | 0–44 unique each | 0–2 each | ~33 KB / ~15 KB each | 106–115 each | 27–29 / 13–15 each | 24–26 each |
| `COM_23` = `COM_24` | Byte-identical pair; layout family `+0x34A8` | 496 | 0 / 496 | 0 | 31,184 / 17,200 | 82 | 15 / 5 | 10 |
| `COM_42` = `COM_43` = `COM_44` | Byte-identical triple; family `+0x3A4A` | 473 | 0 / 473 | 0 | 30,156 / 18,228 | 73 | 13 / 5 | 13 |
| `COM_53` = `COM_54` = `COM_74` | Byte-identical triple; family `+0x3A4A` | 461 | 0 / 461 | 0 | 29,036 / 19,348 | 74 | 12 / 4 | 12 |

Further notes on the COM overlays:
- `COM_nn` uses the same area numbering as the data files `BTL_nn.D`, `MAP_nn.D`, `MSP_nn.D`, `ENE_nn.G` and `Enn_WK.G` (10–74). That suggests per-area field/combat overlays (inference).
- The 44 game files contain **39 distinct program images**.
- `COM_12`, `COM_13`, `COM_60`, `COM_62`, `COM_63` and `COM_64` have no unique bodies. Their code also appears elsewhere, and only data differs.
- Per-file details are reproducible from the census audit's `per_file` block and the commands in section 6.

## 4. Final gap dispositions and retry triggers

Stages a–f have been run. The numbered baseline below explains the original work; current dispositions are:

- Literal pointers: 236 instruction-boundary resume entries promoted (resume role remains inference); 619 MOVE targets unresolved. LEA targets classify as 18 code, two data, one pointer table and 2,559 unresolved. Retry with a decoded control consumer or typed resource producer.
- Indirect dispatch: all 1,495 known sites remain UNRESOLVED, including two beyond the original 1,493-site census. Each has a bounded backward slice and retry trigger; supply dominating selector bounds and table/record provenance. Nine direct targets also require independent CFG evidence.
- Original unrooted entries: 770 now have static evidence (two also observed in traces); 3,452 remain explicitly UNSUPPORTED. Retry with an attributed caller, table consumer, resume store or positive execution trace.
- Residual classification: 733,948 bytes remain unknown across 46 images, including 6,794 vendor bytes. The generated table below gives every file. Unknown is an explicit unresolved classification, never assumed padding. Retry with typed resource consumers or independently rooted CFGs.
- Vendor and boot: 17 vendor entries use file offsets only. CPU and execution bases remain unresolved. MSCDM residency in Sub RAM at offset 0x5D000 proves staging only. IP/SP/BIOS runtime aliases and 38 low Sub bootstrap PCs require loader/vector and executed-PC attribution.
- Runtime union: 11 qualified existing captures provide 35 observed catalog instruction keys of 72,543 (0.048247%). This is positive evidence only; unobserved code is not excluded. No emulator was launched during this pass.

All remaining gaps carry reasons and retry triggers in the map. PC exports are partial inputs; guarded recipe generation and N64 memory fit remain unqualified.

### Original baseline worklist (retained for comparison)

1. **Literal code pointers.**
   - There are 855 distinct `MOVE.L #$FFxxxx,<memory>` immediates that point inside their own image.
   - **0** of them hit a Ghidra entry; **236** land on mid-body instruction starts and **619** land outside every body.
   - The mid-body hits are coroutine **resume points**, such as `MOVE.L #$FF95F2,$2(A0)` in COM_68 +0x95E2. A recompiler must treat each one as an entry.
   - The 619 outside hits are data or unmapped code; classify each.
   - Also review 2,580 in-image `LEA $FFxxxx.l,An` targets: 6 entries, 9 mid-body, 2,565 outside bodies (mostly tables).
2. **Indirect dispatch.** Resolve the 1,020 `JMP (An)` and 473 `JSR (An)` sites.
   - [DISCOVERY.md](DISCOVERY.md) shows the typical consumer: an indexed `MOVEA` from an absolute pointer table, then `JMP (An)`.
   - For each site, backward-slice to its table and bound it, then record the targets or an explicit UNRESOLVED reason.
3. **Unrooted entries.** 4,222 catalog entries have neither a decoded call nor a literal pointer. Attach evidence (table slot, resume store, branch-in, trace) or mark them unsupported.
4. **Residual bytes.** Classify the 741,388 bytes outside bodies as code, data, pointer table, padding or unknown. Start with `SRUN_X` (38,906), `SRUN_M` (31,014), `SRUN_A` (23,360) and `SRUN_S` (14,774), then one representative per COM layout family plus its diffs.
5. **Mid-body entries and shared tails.**
   - The 888 coroutine entries and 6,696 out-of-routine branches mean entry points exist inside Ghidra "functions".
   - Model entries at the instruction level, not only per function.
6. **Vendor driver and boot.**
   - Map `MSCDM.BIN`/`MSCDS.BIN` entries and establish their runtime load bases. They must be recompiled even though they are never authored.
   - Leave the 32 KB system area (IP/SP boot code) and the BIOS to the recompiler's owned-input recipe, but record their entry vectors.
7. **Runtime evidence.** Union the executed PCs from the pinned Genesis Plus GX trace hooks as positive reachability evidence. Never infer absence from an unobserved PC.

## 5. Deliverable shape (for the recompiler)

Produce, per CPU and per program image (load base, file, SHA-256):
- **Entries:** `pc`, `kind` (`function | resume_point | table_target | indirect_target | interrupt | overlay_entry | branch_in`), evidence list, and whether Ghidra already had it.
- **Regions:** `start`, `end`, `kind` (`code | data | pointer_table | padding | unknown`) and evidence.
- **Indirect sites:** site, form, resolved targets, status.

Summary counts include distinct (CPU, PC, instruction-bytes) keys. segacdrecomp's per-title recipe accepts explicit `pc_list` roots per image. Current exports contain 73,213 distinct instruction keys; completeness, guards, overlay state and generated memory use still require qualification before assessing the N64's 8 MB RDRAM.

## 6. Reproduction

- Census and per-file root evidence: `python -m tools.function_census --check`. The historical reconciliation audit's `audit.py --check` applies at its immutable input revision; the current mapper validates its catalog/inventory bindings while preserving its historical manifest binding.
- The other counts in this brief came from scratch scripts that decode every schema-2 Ghidra body range with Capstone strict M68000 at base `$FF0000` (`$010000` for `SRUN_S.PRG`). These include exact and normalized body groups, distinct instruction keys, pointer immediates, indirect sites and coroutine entries. The requested mapping baseline is now reproduced by tested `tools/code_map.py` (`python -m tools.code_map --check`). Normalized shapes and compiler-origin fingerprints remain the separate migration audit’s measurements; this mapper does not independently prove compiler origin.

## Generated code-map checkpoint

Generated by `python -m tools.code_map --stage f`; `--check` reproduces the map and PC exports. This is a partial structural map with explicit unresolved evidence, not a completed recompiler recipe or memory-fit proof.

```json
{
  "stage": "f",
  "entries": {
    "branch_in": 1059,
    "function": 21563,
    "indirect_target": 0,
    "interrupt": 0,
    "overlay_entry": 0,
    "resume_point": 236,
    "table_target": 0
  },
  "regions": {
    "code": 4673,
    "data": 1161,
    "padding": 0,
    "pointer_table": 1,
    "unknown": 4377
  },
  "region_bytes": {
    "code": 1362406,
    "data": 9360,
    "padding": 0,
    "pointer_table": 28,
    "unknown": 733948
  },
  "entry_role_memberships": {
    "branch_in": 2878,
    "function": 21563,
    "overlay_entry": 44,
    "resume_point": 236
  },
  "unrooted_dispositions": {
    "SUPPORTED_STATIC": 768,
    "SUPPORTED_STATIC_AND_TRACE": 2,
    "UNSUPPORTED": 3452
  },
  "direct_unresolved": 9,
  "external_sites": 165,
  "indirect": {
    "RESOLVED": 0,
    "UNRESOLVED": 1495
  },
  "distinct_instruction_keys": 72543,
  "mapped_instruction_keys": 73213,
  "unsupported_entries": 3452,
  "pointer_targets_unresolved": 3178
}
```

| Image | Residual unknown bytes |
|---|---:|
| COM_10.P | 15,536 |
| COM_11.P | 15,228 |
| COM_12.P | 15,536 |
| COM_13.P | 15,536 |
| COM_14.P | 15,090 |
| COM_20.P | 14,896 |
| COM_21.P | 15,354 |
| COM_22.P | 15,072 |
| COM_23.P | 17,150 |
| COM_24.P | 17,150 |
| COM_30.P | 14,540 |
| COM_31.P | 15,296 |
| COM_32.P | 14,742 |
| COM_33.P | 15,334 |
| COM_34.P | 14,586 |
| COM_35.P | 15,278 |
| COM_40.P | 15,274 |
| COM_41.P | 15,310 |
| COM_42.P | 18,178 |
| COM_43.P | 18,178 |
| COM_44.P | 18,178 |
| COM_50.P | 15,280 |
| COM_51.P | 15,294 |
| COM_52.P | 15,536 |
| COM_53.P | 19,298 |
| COM_54.P | 19,298 |
| COM_60.P | 15,536 |
| COM_61.P | 14,660 |
| COM_62.P | 15,048 |
| COM_63.P | 15,048 |
| COM_64.P | 15,536 |
| COM_65.P | 15,288 |
| COM_66.P | 15,328 |
| COM_67.P | 15,318 |
| COM_68.P | 12,908 |
| COM_70.P | 15,248 |
| COM_71.P | 15,506 |
| COM_72.P | 15,138 |
| COM_73.P | 15,326 |
| COM_74.P | 19,298 |
| MSCDM.BIN | 6,604 |
| MSCDS.BIN | 190 |
| SRUN_A.P | 23,126 |
| SRUN_M.PRG | 30,074 |
| SRUN_S.PRG | 4,524 |
| SRUN_X.P | 38,096 |

Trace coverage: {'status': 'POSITIVE_ONLY_BOUNDED_CAPTURE', 'captures': 11, 'distinct_observed_instruction_keys': 35, 'observed_catalog_instruction_keys': 35, 'known_instruction_key_denominator': 72543, 'catalog_key_coverage_fraction': 0.0004824724646071985, 'limitation': 'Unobserved PCs remain possible. Filtered historical traces do not measure full-game coverage or establish vendor load bases.'}

Unattributed low Sub bootstrap PCs: 38. These require boot-image attribution before export.
