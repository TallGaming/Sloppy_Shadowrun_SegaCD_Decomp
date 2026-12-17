# Handoff - 2026-12-17

The pilot and 15042 assembly units cover 15043 spans and 1085838 bytes from 2616 sources. The final 18 action and scene entries share two bodies and add 72 bytes.

Strict mapped game code is 1084124 / 1604946 bytes (67.55%). Cataloged-body overlap is 875366 / 1355508 (64.58%). Unique catalog overlap is 231018 / 328340 (70.36%). Unique source length is 319824 bytes. The historical game-code denominator excludes BTL images.

The full queue has 7694 entries and 16491 closed identities, with no active claims. It includes 80 Track C2 callbacks. All nine conditional BTL_11 vectors match. Ownership remains open.

The pilot and static ISO gates passed. All six gates and 264 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 81a00ee53f7e9c34b43896306a4b65850e7cb599f67a4af1ec58f2c82cfb738d. Doctor reports missing pinned Git Perl and a Python version warning.

## Shibuya replay and static audit

The clean boot replay reached Shibuya at frame 211000 with 1683751 events and zero drops. Only COM_11.P and BTL_11.D loaded. SRUN_A.P returned at frame 159180. Its +42EC instruction sets the interrupt mask. It gives no combat edge. See `build/runtime/subcpu-trace/run-kux1510i/validated-boot-receipt.json` and the adjacent `guided-inputs.json`. Select Talk in Shibuya to continue. The final inputs repeat Look.

Command $38 at $210042 uses argument 1. The +1C06 handler indexes +A466 and selects +8320. The store at +832A registers +83D6. The scene path calls +86E8, +8DA4 and +8726. The +927E and +9338 paths expose calls to +95B6 and +980E. The observed +B620 and +B640 entries share one 108-byte body. Slot zero reaches the separate +40E4 tail. Keep +4752, +419C and +9FBA unresolved. The map records the general +93D6 site as indirect.

The matched paths include the independent 58-byte +40E4 tail and the 108-byte +B620 body with resume +B640. The +4752 entry remains held. The static calls at +84EE, +9334 and +9386 support only the enrolled COM_11 copies. The +8A1C path uses a dynamic trampoline. The +9214 task saves its restart address at record offset +38. The helpers at +4FCA and +4FF4 leave that field intact. The terminal jump at +93D6 uses the saved address.

The ledger at `build/tmp/remainder_ledger.json` assigns each of the 520822 remaining mapped bytes to one category. Range ends are exclusive. The verified exclusions total 77230 bytes. The remaining denominator is 1527716 bytes. Adjusted coverage is 70.96%.

Continue from the Shibuya menu. Verify the actor index before using +9FC8. Keep the +4B48 and +674C vector calls conditional until each call has a residency proof. The +884E branch needs a separate queue entry and a review of the +9210 registration.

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

## Extended combat replay

The validated boot run reached frame 164599 with 1841376 events and zero drops. See `build/runtime/subcpu-trace/run-mt_ne21r/validated-boot-receipt.json` and `guided-inputs.json` in the same directory. The capture proves only the COM_11.P and BTL_11.D pair. The 24 new scheduler destinations after frame 143320 were already mapped. The scheduler evidence now has 69 distinct targets. There were 35 more visits to +0x401E. No new script opcode, +0x8A78 selector, +0x8AD2 call or +0x9FBA visit appeared.

Checkpoint exploration reached dialogue at frame 158800. The clean boot run still executed the COM_11 script dispatcher at frame 164599. Do not use the checkpoint to infer boot victory. See the later replay for the saved return address at record offset +0x38.

Both COM_68 lists end with a sentinel, a count store and RTS. The exclusive ends are +0x7652 and +0x76FA. The 32 selectors preserve 96 bytes each. Seven grid callbacks enter a declared alternate input handler.

## COM_11 victory replay

The clean boot replay reached frame 171200 with 1578189 events and zero drops. See `build/runtime/subcpu-trace/run-spipstno/validated-boot-receipt.json` and `guided-inputs.json`. The old schedule left the weapon menu open. The revised schedule changes inputs from frame 148700 and cancels the later weapon menu at frame 157615. The last enemy fell by 159000. SRUN_A returned at 159180. Dialogue was visible at 159800 and 171200. No second combat pair was observed.

At +417A the observed selectors 0, 1, 2, 3 and 7 reached +40E4, +44A0, +44AA, +45DE and +430A. Slots 4 and 5 remain unproved. The +4752 path shares +40E4 and stores +48C2 in $21AD88. The +419C path can store a script cursor there. The +9FC8 table has six entries. The actor search permits indices 0 through 7. Preserve both paths and +9FBA.

The scheduler visited +B620 and +B640. The six movement resumes retained $FFA502 in $FFD2B8 during the checked interval. Both +B43E and +B4A6 jumped to +A502. Script opcodes $0E, $27 and $3B reached +1BE6, +2312 and +1A2E. These twelve contextual edges apply only to COM_11. No complete movement body was inferred.

## Remaining proof gaps

The 30736 bytes of +11C6/+11F8 callback code depend on the held +1156 setup family. Preserve the callbacks. The original 41112 bytes outside the catalog also included 10376 other bytes. Two callback matches removed 540 of those bytes. The disjoint ledger counts 40680 unmatched bytes outside the catalog after the scene matches.

The exclusion count has a lower bound of 77230 bytes. This includes 26180 catalog bytes identical to the nine named COM_10 holds, the four-word record scan and the SRUN_A mailbox. It also includes 43 DMA bodies of 278 bytes, 43 frame helpers of 78 or 92 bytes, 40 renderer bodies of 122 bytes and the 30736 callback bytes. The historical Other category lacks a saved membership list. Do not infer an exact ownership ceiling from this subtotal.

The early display mask permits 128 values for 29 slots. The action table in COM_23 and COM_42 has holes before slot eight. Prove the actual writer and table selection before mapping the callers. Preserve the script callbacks listed with the +5624, +5744, +5856 and SRUN_M +3D44 holds.

## Candidate review

The last 18 queue identities use two shared bodies. The action term returns zero in D1.W. The scene tail enters +99F6. The matched +99CC tail completes a Track C2 gap check. COM_23 and COM_24 now offer one identical 412-byte +94AE body in two queue rows. Check [94AE,962C) and [A354,A372) together before the next batch. SRUN_A +B948 has a call at +6E76. The owner at +66EC depends on unresolved selectors at +1F98 and +1FB4. The separate +B96A tail has an unmapped call at +B7E4.

The clean replay preserves all 1578189 events through frame 171200. The next 105562 events contain no scheduler call or new combat selector. The final frame matches the exploration image. The schedule SHA-256 is 895fe929c085f4a30d4b1e8112d3e840ee08c401367622b6939586270f05c3d3. The receipt SHA-256 is 31e86946107e8f0550d46755503693a7fec86c9952010781b873f75db08f18c4.

## Next priorities

Continue from the Shibuya street menu. Check the unobserved +0x417A slots and the complete movement CFG. SRUN_M.PRG +0x534E now reuses the verified 26-byte motion source. Preserve the unobserved +0x417A slots. Preserve COM_62 and COM_63 +0xBA68 until the calls at +0xB2B6 have mapped roots.

The remaining COM_23 and COM_24 action calls include unmapped encodings at +0x53AA. The COM_42 layout has a similar gap at +0x581C. Resolve these blocks before enrolling their targets.
