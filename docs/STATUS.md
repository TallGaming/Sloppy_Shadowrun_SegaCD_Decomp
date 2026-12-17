# Status - 2026-12-17

Assembly Matching + Integrated Code Mapping is active. Preserve MSCDM.BIN, MSCDS.BIN, VDP-transfer and renderer families, locked COM_10 families, frame-transfer variants, generic allocators and mailboxes.

## Verified on this workstation

- The shared scene publisher adds 15 spans and 510 bytes.

- The shared scene publisher adds 15 spans and 510 bytes.

- The 2 scene slot source bodies add 15 spans and 808 bytes.

- The 2 scene slot source bodies add 15 spans and 808 bytes.

- The 2 scene slot source bodies add 16 spans and 880 bytes.

- The 4 grid and scene slot source bodies add 16 spans and 1136 bytes.

- The 14 combat movement and display routines add 14 spans and 1868 bytes.

- The 18 battle vector and actor routines add 19 spans and 4058 bytes.

- The saved replay verified COM_10.P and BTL_10.D at frame 220175. It recorded 749545 events with zero drops. All 21504 BTL writes matched. The header copy completed at frame 217034.

- The second combat load adds 128 observed edges and 10 conditional vector edges.

- The clean victory replay verified 12 contextual transfers in COM_11 with zero drops. SRUN_A returned at frame 159180. That earlier replay ended before the second load.

- The baseline verified four files, 92983 ISO sectors and 450 trailing zero sectors. Raw-disc provenance remains unresolved.
- The pilot and 15167 assembly units cover 15168 spans and 1096416 bytes from 2624 sources.
- **15168 total** accepted spans. The total authored coverage is 1096416 bytes from 2624 source files.
- Strict mapped game code is 1093102 / 1606682 bytes (68.03%). Cataloged-body overlap is 881886 / 1355508 (65.06%). Unique catalog overlap is 231262 / 328340 (70.43%). Unique source length is 321118 bytes. The historical game-code denominator excludes BTL images.
- The full queue has 7587 entries and 16616 closed identities, with no active claims. It includes 78 Track C2 callbacks.
- Track E cycle 1 added 7 battle-grid routines, 7 spans and 1458 bytes.
- Track C2 cycle 2 added one shared callback in 2 spans and 584 bytes.
- Four scene-state routines added 12 spans and 1020 bytes.
- Two battle vectors and three indexed state callbacks added 33 spans and 9690 bytes.
- Dialogue and slot callbacks added 10 spans and 8944 bytes.
- Selection callbacks added 16 spans and 5908 bytes.
- Scene and script callbacks added 12 routines, 51 spans and 7086 bytes.
- Script waits and dialogue prompts added 14 routines, 49 spans and 818 bytes.
- Script delays and record waits added 15 routines, 50 spans and 960 bytes.
- Grid, scene and script controllers added 15 routines, 243 spans and 15154 bytes.
- Selection and scene updates added 15 routines, 53 spans and 2658 bytes.
- Selection cursors and grid updates added 15 routines, 30 spans and 1322 bytes.
- Grid row and record phase updates added 15 routines, 15 spans and 1050 bytes.
- Record tasks and completion handlers added 14 routines, 16 spans and 824 bytes.
- Selected record calculations added 13 routines, 13 spans and 260 bytes.
- Record metrics and option tables added 15 routines, 15 spans and 302 bytes.
- Record tables and selection commands added 13 routines, 13 spans and 228 bytes.
- Shared script and record helpers added 12 routines, 116 spans and 1254 bytes.
- Selection input and saved continuations added 12 routines, 16 spans and 1140 bytes.
- Track D2 opened 261 candidates covering 38942 bytes for review. Track F added 29 contextual edges and 228 mapped bytes in COM_11.
- Grid movement and action results added 15 routines, 19 spans and 7206 bytes.
- Action result variants added 14 routines, 14 spans and 5370 bytes.
- Action choice setup added 11 routines, 15 spans and 3660 bytes.
- Action choice variants added 11 routines, 11 spans and 2684 bytes.
- Action component sums added 14 routines, 18 spans and 2376 bytes.
- Record component variants added 14 routines, 14 spans and 1848 bytes.
- Scene history and traced actor tasks added 11 routines, 20 spans and 1666 bytes.
- Scene actions and record state added 11 routines, 81 spans and 2962 bytes.
- Choice commands and grid state added 15 routines, 61 spans and 730 bytes.
- Actor modes and script blocks added 10 routines, 134 spans and 5192 bytes.
- Battle script control and operands added 10 routines, 10 spans and 206 bytes.
- Actor scans and scene choices added 15 routines, 28 spans and 2132 bytes.
- Actor mode scans added 15 routines, 15 spans and 1410 bytes.
- Actor scans and script tasks added 15 routines, 79 spans and 2614 bytes.
- Actor modes, record panels and scene motion added 15 routines, 233 spans and 13410 bytes.
- Script dispatch and actor editing added 15 routines, 460 spans and 15626 bytes.
- Actor attribute editors added 13 routines, 17 spans and 31688 bytes.
- Actor attribute editors added 13 routines, 13 spans and 24232 bytes.
- Scene and group script commands added 14 routines, 418 spans and 34400 bytes.
- Scene input and script records added 15 routines, 348 spans and 13676 bytes.
- Script conditions and viewport setup added 15 routines, 487 spans and 15722 bytes.
- Scene grids and script fields added 18 routines, 411 spans and 8650 bytes.
- Actor commands and scene banks added 19 routines, 324 spans and 5320 bytes.
- Overlay script variants added 18 routines, 18 spans and 2374 bytes.
- Scene choices and script conditions added 18 routines, 100 spans and 3992 bytes.
- Group flags and scene branches added 18 routines, 100 spans and 3112 bytes.
- Script state and input commands added 19 routines, 98 spans and 2416 bytes.
- Scene actor setup added 19 routines, 23 spans and 4186 bytes.
- Actor setup and grid records added 16 routines, 134 spans and 10726 bytes.
- Grid actor registration and scene commands added 20 routines, 127 spans and 3070 bytes.
- Scene descriptors and paired actions added 20 routines, 49 spans and 8130 bytes.
- Indexed actor actions and scene state added 20 routines, 44 spans and 7382 bytes.
- Record panels and scene choices added 20 routines, 182 spans and 6558 bytes.
- Actor editor commands added 19 routines, 570 spans and 4560 bytes.
- Dialogue resources and record choices added 15 routines, 102 spans and 3496 bytes.
- Script waits and scene flags added 20 routines, 65 spans and 2364 bytes.
- Script choices and resource slots added 20 routines, 37 spans and 920 bytes.
- Scene scripts and dialogue waits added 20 routines, 98 spans and 2124 bytes.
- Scene script operands and display flags added 20 routines, 46 spans and 972 bytes.
- Scene operands and input tasks added 20 routines, 28 spans and 640 bytes.
- Indexed scene records and script tasks added 16 routines, 34 spans and 2428 bytes.
- Scene transitions and dialogue tasks added 16 routines, 16 spans and 726 bytes.
- Actor setup and record selection added 16 routines, 93 spans and 2648 bytes.
- Grid actors and record status added 20 routines, 21 spans and 1096 bytes.
- Scene actor frames and record status added 18 routines, 18 spans and 622 bytes.
- Scene flags and actor placement added 15 routines, 125 spans and 2180 bytes.
- Track D verifies eight more selection controllers covering 10912 bytes. Track C2 adds the 1714-byte COM_68 +0x6AD6 controller for review. The combat replay added 45 contextual scheduler edges and six instruction starts. No assembly was enrolled in the tooling commit.
- The pilot and static ISO gates passed. All six gates and 271 tests passed. Static ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2; receipt SHA-256 27a7e904656edefd77a6510c8393e5735e619288a7e338ced2a96e6f60f19369.
- A zero-drop clean boot replay captured the COM_11.P and BTL_11.D requests and all 21504 BTL word writes. No CPU, Z80, CDC or CD-graphics write overlapped the loaded BTL before the header copy. The trace sets $FFCEA2 to $0021079A and $FFC40C to $00210028.
- Track E binds this single pair and records 10 conditional call edges. Nine rooted BTL vector bodies total 1600 bytes; all nine are enrolled. Two call sites in an unsupported block and all sibling pairs remain excluded.
- The COM dispatcher signature occurs in 32 COM images: 31 use 118 slots and COM_68 uses 116. Their corresponding BTL first pointers target in-file offsets +0x28 in 31 files and +0x24 in BTL_68.D. Only the COM_11.P to BTL_11.D load and copy are runtime-proved. Track F verified 19 opcodes in COM_11. Other paths remain open.

- Track D2 opened 261 candidates covering 38942 bytes for review. No new assembly was enrolled in the tooling commit.
- Track F added 29 contextual edges and 228 mapped bytes. Only COM_11 has a verified +0x8AD2 caller for +0x8B2E.

- Actor attributes and selection panels added 14 routines, 179 spans and 13794 bytes.

- Actor action calculations in the first overlay group added 14 routines, 16 spans and 6880 bytes.

- Actor action calculations in the remaining overlays added 14 routines, 16 spans and 6880 bytes.

- Opposing record calculations in the first overlay group added 14 routines, 16 spans and 2944 bytes.

- Opposing record calculations in the remaining overlays added 14 routines, 16 spans and 2944 bytes.

- Target action components in the first overlay group added 14 routines, 16 spans and 3232 bytes.

- Target action components in the remaining overlays added 14 routines, 16 spans and 3218 bytes.

- COM_68 actor panel commands added 19 routines, 19 spans and 152 bytes.

- Track D verified 32 option selectors. Track C2 added seven grid callbacks. The replay added 24 scheduler targets. No assembly was enrolled.

- Actor grid and option panels added 14 routines, 48 spans and 3292 bytes.

- Actor panel commands and display slots added 14 routines, 14 spans and 124 bytes.

- Scene motion, grid access and combat actions added 13 routines, 107 spans and 2124 bytes.

## Warnings and open work

- Doctor reports missing pinned Git Perl and a Python version warning. Neither invalidates the static gate.
- Preserve the four-word RAM-record test: eight copies have 32 unmapped possible direct-call sites.
- COM_14.P +0x4F2E has an extra mapped entry at +0x4F32 and remains unenrolled.
