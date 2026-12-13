# Handoff - 2026-12-13

The pilot and 13081 assembly units cover 13082 spans and 1003960 bytes from 2173 sources. Indexed actor actions and scene state added 20 routines, 44 spans and 7382 bytes.

Strict mapped game code is 1002246 / 1603300 bytes (62.51%). Cataloged-body overlap is 799042 / 1355508 (58.95%). Unique catalog overlap is 192936 / 328340 (58.76%). Unique source length is 276908 bytes. The historical game-code denominator excludes BTL images.

The full queue has 9639 entries and 14530 closed identities, with no active claims. It includes 88 Track C2 callbacks. All nine conditional BTL_11 vectors match. Ownership remains open.

The pilot and static ISO gates passed. All six gates and 248 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 db37ea2bfa64e10434b666b749ffb815fc22ac655021fa2d1cc6d78f4c13d350. Doctor reports missing pinned Git Perl and a Python version warning.

## Track F storage and dispatch

The exact opcode-fetch signature occurs in 32 COM images. COM_10 has 118 contiguous table slots at `[0x15DE,0x17B6)`; 31 COM images use that layout. COM_68 has 116 slots at `[0x161E,0x17EE)`. The fetch reads a word opcode and a word argument, stores the advanced cursor, shifts the opcode word left two bits and calls through the table. It has no local bounds check.

COM_10 `+0x157C` copies ten longwords from Word RAM `$210000` to `$FFCE82`; `+0x1592` copies the first longword to `$FFC40C`. The COM_11.P to BTL_11.D boot binding is proved below; other file and copy bindings remain unproved. Among the 32 files with this dispatcher, 31 corresponding BTL first pointers are `$210028`; BTL_68.D uses `$210024`. There are 40 BTL files in the inventory. Other cursor writers and script boundaries remain unresolved.

## Track E normal-input trace

The clean replay used the saved input schedule and reached frame 130300 with zero dropped events. The COM_11.P request occurred at `$006072` at frame 128519; the complete COM image was present at the BTL request. Its SHA-256 is `5baaf2f24d9fa413f04f91ec5424c4aabec320aaed7d48dbc7074675de7b2cbb`.

The BTL_11.D request occurred at `$01030A` at frame 128563, with destination Sub `$090000`. The trace captured 21504 matching word writes from frames 128578 to 128594. The BTL SHA-256 is `c1bada735f9cccce18340e07f16153ae76848c9732daf1523698fe280bde78f9`. In 2M mode Sub `$090000` and Main `$210000` address Word-RAM offset `+$10000`. No other 68000, Z80, CDC or CD-graphics write overlapped the BTL region before the header copy.

At frame 128594 the ten-longword copy reached `$FFCE82` in 2M mode. The saved values were `$FFCEA2 = $0021079A` and `$FFC40C = $00210028`. Both `$0102A8` and `$006072` were observed during the COM interval in 2M mode with register 2 and pending DMNA 1. The hash-bound receipt is `build/runtime/subcpu-trace/run-6_4s64eq/validated-boot-receipt.json`; the input schedule is `build/runtime/subcpu-trace/run-prompt37-clean/guided-inputs.json`. The trace captures writes before CPU access and after device access; unknown mappings fail validation.

Track E freezes the receipt summary in `reference/track_e_evidence.json`. It adds 10 contextual edges from supported COM_11 callers and 9 complete BTL_11 vector CFGs totaling 1600 bytes; all 9 bodies now match. The edges require BTL_11 to remain resident and unchanged; they do not resolve all executions of those COM sites. The calls at COM_11 `+0x4BB6` and `+0x4BC6` belong to an unsupported entry and remain excluded. The 30 sibling overlays remain unproved: the common startup loader reads the runtime index `$FFBD08`, while five sibling loader sequences differ. Matching bytes alone do not prove the selected BTL file. COM_68 is excluded.

## Static proof limits

SRUN_A +0x17E uses $FFBD22 and $FFBD08 to select a COM file. The startup loader uses the index at $FFBD08 again for BTL. Script handlers can set that index independently of the requested COM ID. Require bounded script operands and an unchanged selector, or collect a paired trace. BTL_11 +0x28 starts with words $0021, $0021, $0290. An unchanged cursor at COM_11 +0x15D2 would select +0x2102. The COM_11 replay confirmed that path.

The 32 call encodings belong to eight unrooted blocks. COM_23/24 +0x5E24 and COM_42/43/44/53/54/74 +0x6296 follow unconditional branches. Internal callbacks cannot prove initial entry.

## Track F and Track D2

Both boot replays had zero drops. See `build/runtime/subcpu-trace/run-h_12_lsy/validated-boot-receipt.json` and `run-abjefsx8` under the same parent. The first run proves 2047 dispatches across 19 opcodes. Selectors 0 through 5 at +0x8A78 reached three handlers. The scheduler called +0x8AD2 and resumed record $FFD080 through +0x927E, +0x95C6 and +0x9338. These observations apply only to COM_11. The 29 edges have 26 distinct targets.

## Next priorities

Read the current commit with git rev-parse --short HEAD. The remaining 30 Track D2 gap candidates cover 8820 bytes at +0x8B2E and COM_50 +0x8B7E. Check COM_23 and COM_24 +0x48B4 and +0x4898 for the next static batch. After an authorized checkpoint push, capture another battle and multiple COM overlays for Tracks E and F. Prove the +0x8AD2 scheduler edge and saved +0x8D30 continuation per copy. Keep +0x401E on hold pending the +0x417A selector proof. See the battle entry and selector audit in MATCHING.md.
