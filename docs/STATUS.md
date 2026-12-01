# Status

Use [definitions](definitions.md) and [agent.md](../agent.md) for the procedure and dated audit trail.

## VERIFIED

Requested autonomous run from 181 to 191 authored matches is complete: ten new Tier 1 COM_68.P units add 360 exact bytes; one additional candidate (+0x18F6) is BLOCKED for provenance at zero parks. No active claim remains. All game-ownership classifications are inferences; field/helper/supplier meanings and runtime remain unknown. The game-authored denominator remains UNKNOWN.

- The 2026-12-01 census reconciliation audit independently reproduced 3,320 exact-body groups: 1,774 single-instance groups, 1,543 groups recurring across files and three repeating within one file only. It found 4,222 catalog entries with neither a decoded incoming call in exported bodies nor a verified literal runtime pointer, plus 741,388 bytes outside exported bodies. These are review counts; they establish no game-only denominator. See FUNCTION_CENSUS.md and its immutable audit.

- Canonical ISO: 190,429,184 bytes, SHA-256 `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2`, including all 450 trailing zero sectors. The supplied files remain the canonical byte reference; raw-disc provenance is unresolved.
- Inventory: 1,211 regular ISO files; comparison corpus: 46 hash-verified executable-bearing files (44 game candidates, two suspected vendor modules).
- Authored matching count is **191 total**: one historical pilot plus 190 post-pilot units; total authored coverage is 16,960 bytes.
- Post-pilot coverage: COM_22.P: 2 units / 200 bytes; COM_30.P: 1 units / 36 bytes; COM_31.P: 2 units / 112 bytes; COM_32.P: 2 units / 88 bytes; COM_33.P: 1 units / 48 bytes; COM_34.P: 2 units / 152 bytes; COM_41.P: 1 units / 72 bytes; COM_50.P: 1 units / 50 bytes; COM_51.P: 1 units / 48 bytes; COM_61.P: 2 units / 118 bytes; COM_65.P: 1 units / 82 bytes; COM_67.P: 1 units / 64 bytes; COM_68.P: 12 units / 892 bytes; SRUN_A.P: 90 units / 6,966 bytes; SRUN_M.PRG: 26 units / 3,104 bytes; SRUN_S.PRG: 22 units / 2,204 bytes; SRUN_X.P: 23 units / 1,990 bytes. The separate pilot contributes 734 bytes.
- The static whole-disc gate passed for 191 assembled ranges including the pilot (190 manifest assembly units), preserving 190,412,224 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: f315ac8c31a4cba0bbe6d50e4b33dbd23d0fe4a5a8eafbfd547c0f5f78de4fc9. Runtime execution remains unobserved.
- Recent accepted Tier 1 units include SRUN_A.P +0x132A (28 bytes), +0x7D98 (28 bytes), +0x0E68 (36 bytes), +0x0E8C (36 bytes), +0x6D52 (36 bytes), +0x799A (36 bytes), +0xAD04 (38 bytes), +0x79BE (42 bytes), +0x6826 (44 bytes), +0x0E3A (46 bytes), +0xAE92 (46 bytes), +0x701E (52 bytes), +0x7E1E (52 bytes), +0x6440 (62 bytes), +0x7826 (62 bytes), +0x70B8 (66 bytes), +0x7D22 (66 bytes), +0x0EB0 (68 bytes), +0x5172 (68 bytes), +0x7542 (74 bytes), +0x7052 (82 bytes), +0x7944 (86 bytes), +0xA350 (86 bytes), +0x765A (88 bytes), and +0x6D76 (90 bytes). Individual entry, boundary and ownership reasoning is recorded in the dated ledgers; ownership classifications remain binary-evidence inferences, with helper/shared bodies preserved.
- Discovery v6 covers runtime pointer tables in all 44 game executables: 222 pointer tables, 6,048 validated pointer targets, 70 new table-target candidates and 9 code-gap candidates. The current queue has 21,464 entries. Each gap requires 3+ clean instructions ending in RTS/RTE/JMP, explicit incoming call/table-root evidence and no overlap with schema-2 Ghidra body ranges. See DISCOVERY.md.
- Function census: fresh Ghidra schema-2 exports cover all 44 game candidates and all 21,479 reported entries. Strict Capstone M68000 decoding accepted all 21,479 entries and complete bodies (338,277 instructions), with zero missing ranges or invalid bodies. Exact-byte grouping yields 3,320 unique body groups; 1,546 groups recur across instances. See [FUNCTION_CENSUS.md](FUNCTION_CENSUS.md) and [function_census.json](../reference/function_census.json). These counts describe exported Ghidra bodies; they do not establish a total-function or game-authored denominator.
- Comparison-only Ghidra maps for `MSCDM.BIN` and `MSCDS.BIN` are recorded in `reference/ghidra_vendor_comparison.json`; raw reports/projects remain under ignored scratch and the modules remain out of candidate generation. At neutral file-relative base 0, Ghidra found 12 and 5 functions, respectively, and compared 21,479 game functions: 0 exact function-span matches and 32 instruction-signature matches. The repeated 14-byte COM forms rank Tier 3 (8 exact byte occurrences; signature in 11 corpus files); exact supplier attribution remains unproved.
- The candidate inventory has 21,464 entries. The authoritative shared queue and canonical effective state agree at 1,656 closed identities (1,369 DEDUP_SKIPPED, 184 MATCH, 76 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 184 queue MATCH closures plus those six units account for 190 post-pilot units. These counts do not establish a game-authored denominator.
- Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.
- Historical GX evidence captures the pilot and selected Sub-CPU startup paths; it does not show every enrolled function executing.
- Pipeline tooling: allowlisted sync manages 218 files; queue journals/state and Git metadata stay outside that file sync. Ghidra enrollment checks use actual body blocks. Full inventory/discovery checks validate additive updates, and discovery totals come from their verified output.

## OPEN

- COM_68.P +0x18F6 is BLOCKED at zero parks for provenance. Its rooted stream command registers an input-wait callback, but the reviewed handshake does not establish a distinguishing game-specific protocol or supplier boundary. Preserve it until the STUCK.md retry trigger changes.

- COM_66.P +0xA506 is BLOCKED at zero parks for provenance. Its 30-byte wrapper registers an RTS-only callback and invokes generic initialization helpers; the verified table entry does not establish a distinguishing game-specific protocol or supplier boundary. Preserve it and its helpers until the STUCK.md trigger changes.

- COM_51.P +0xA4F2 is BLOCKED at zero parks for provenance. Its 52-byte default record setup has a verified table entry, but uses common callback address +0x8AD2 and a payload prefix recurring across 32 files; no distinguishing game-specific producer or attributable source boundary was established. Preserve it until the STUCK.md trigger changes.

- COM_50.P +0x3A7C, +0xA8BE and +0xA930 are BLOCKED at zero parks for provenance. Their unique bodies implement display-word transfer or indexed buffer expansion, with no reviewed game-specific producer or attributable supplier boundary. All three and their related helpers remain preserved; retry triggers are in STUCK.md and the dated ledger.

- COM_50.P +0xA7CE is BLOCKED at zero parks for provenance. Its unique 18-byte conditional rendering wrapper has seven static call references, but the reviewed render interface and buffers do not establish game-authored ownership or attributable supplier boundaries. Preserve it and both helpers until rooted producer/source evidence changes the trigger; see STUCK.md and the dated ledger.

- SRUN_X.P +0x03F6 is BLOCKED at zero parks for provenance. Its generic sixteen-word hardware-transfer interface and four-group buffer caller do not yet establish game-authored ownership. Preserve both until source-boundary or game-specific producer evidence changes the trigger; see STUCK.md and the dated ledger.


- SRUN_A.P +0x5966 is BLOCKED at zero parks pending disjoint-range source/manifest/reinsertion support that preserves two six-byte gaps. Its dispatch-table root is confirmed, strengthening the static entry evidence for matched +0x5B44; runtime and field meanings remain unknown. See STUCK.md and the dated ledger.

- SRUN_A.P +0x68DC is BLOCKED at zero parks: its only supported entry is an internal BEQ from +0x66EC, with no independent call/pointer identified. Preserve it until an independent entry or corrected enclosing CFG is established; see STUCK.md and the 2026-12-01 ledger.

- No trustworthy total-function denominator is known. The strict-validated Ghidra inventory is 21,479 function entries and 3,320 exact-body groups, but entry-root completeness, residual code/data classification, and game/vendor/shared ownership remain unresolved. An expanded candidate inventory is not authored coverage.
- Preserve `MSCDM.BIN`, `MSCDS.BIN` and multi-overlay shared routines; exact supplier attribution remains unresolved.
- COM_42.P +0xAC/+0xC8 remain PARTIAL at park 1; COM_68.P +0x39B6/+0x3DB2 remain BLOCKED at park 0 for shared-runtime provenance. Their historical retry triggers remain in the dated ledgers.
- SRUN_A.P +0x7DC2 is BLOCKED at park 0: its provisional envelope spans independently called +0x7DD4/+0x7DE2 entries and a reused decimal-formatting core. Retry after direct-call descendants of indirect roots are promoted into the entry map and the narrow wrapper receives separate boundary/ownership review. No source was authored.
- Code-gap entries can start inside data or an existing routine; validate true entry/boundary and ownership before authoring. Pointer runs can contain data addresses; table association alone proves no ownership.
- Ghidra vendor comparison found 12 functions in `MSCDM.BIN`, 5 in `MSCDS.BIN`, 0 exact function-span matches and 32 complete instruction-signature matches (two repeated 14-byte MSCDM shapes across COM overlays). The analysis used neutral base 0 because runtime mapping is unresolved; both modules remain preserved and excluded from candidate generation.
- SRUN_A.P +0x7A14 is matched as a 26-byte Tier 1 body with one direct call at +0x6792 in +0x66EC. Code beginning at unclassified +0x79E8 also falls through into the suffix, but that region is not part of the enrolled match. SRUN_A.P +0x132A is now matched as a 28-byte Tier 1 high-byte lookup; it returns a zero-based table index, with zero also used for no match. Caller behavior supports game-specific ownership as an inference. See the 2026-11-30 attempt ledger; field semantics and runtime behavior remain unknown.

- SRUN_A.P +0xA350 is matched as an 86-byte Tier 1 script service wrapper. Its sole incoming transfer is the tail JMP from matched +0x18C4. It registers adjacent callback +0xA3A6, invokes two overlay-local resource descriptors, and calls matched +0xA816. Local game-specific ownership is inferred; helper and field meanings and runtime remain unknown.
- SRUN_A.P +0x765A is matched as an 88-byte Tier 1 selection-list slot transfer. Its sole caller +0x7648 is callback +0x763C, registered by setup +0x761C through preserved +0x314E. It scans six local state bytes; nonzero values other than 0x11 flow through local +0x76B2 and preserved +0xB912/+0x7E56. Local ownership is inferred; field/display meanings and runtime remain unknown.
- SRUN_A.P +0x7D98 is matched as a 28-byte Tier 1 carry-return comparison. It returns C set iff unsigned $FFBD28 is below D0 masked to 16 bits; all eight direct local callers use BCC. SRUN_M.PRG +0x0436 initializes the value and adjacent SRUN_A helpers adjust/read it. Ownership is inferred from this game-local state flow; runtime and value meaning remain unknown.
- SRUN_A.P +0x0E68 is matched as a 36-byte Tier 1 indexed eight-byte record copy. Three direct calls include one from matched +0x13C8; local buffer scanning supports game-specific ownership as an inference. Runtime and record meaning remain unknown.
- SRUN_A.P +0x0E8C is matched as a 36-byte Tier 1 descriptor-transfer setup that tail-branches to preserved helper +0x3536. Two callers include matched +0x13C8; caller inputs support game-specific ownership as an inference. Runtime and field meaning remain unknown.
- SRUN_A.P +0x6D52 is matched as a 36-byte Tier 1 helper-derived state flag setter. Its sole call is in an executable block outside GhidraÃƒÂ¢Ã¢â€šÂ¬Ã¢â€žÂ¢s exported body ranges; the caller root and runtime reachability remain unverified.
- SRUN_A.P +0x7E1E is matched as a 52-byte Tier 1 decimal digit-pair VDP writer. Its two calls are in +0x7DE2, whose decimal conversion indexes the overlay-local table at +0x7E9C; both bytes and aligned signature occur once across the 46-file corpus. The local display path supports inferred game-specific ownership. Runtime and glyph/VRAM meanings remain unknown.

- SRUN_A.P +0x6D76 is a matched 90-byte Tier 1 selection-list populator. Its sole BSR caller +0x6C4A initializes local A0 list fields and calls matched +0x7CA4/+0x7AD8. It scans twenty records, appends active indices and an FF terminator, and stores the count at A0+$42. Game-specific ownership is inferred; the caller root, field/helper/resource meanings and runtime remain unknown.

- SRUN_A.P +0x7400 is a matched 96-byte Tier 1 indexed two-row VDP writer. Calls +0x73A0/+0x73AA are in local callback +0x7342, registered at +0x7322 through preserved +0x314E; the callback supplies table +0x7460 and two bytes from each of four local records. Ownership is inferred; broader root, field/resource/display/helper meanings and runtime remain unknown.

- SRUN_A.P +0x6DD0 is a matched 136-byte Tier 1 selected-record triplet display routine. Sole BSR +0x6B3C is in callback +0x6B30, registered by setup +0x6B10 through preserved +0x314E. It selects a record, copies three bytes to 0x21AB10-12 and calls local display helpers. Ownership is inferred; broader caller root, field/helper/resource meanings and runtime remain unknown.

- SRUN_A.P +0x5B44 is a matched 150-byte Tier 1 input-state sampler. Sole BSR +0x5A54 in +0x5966 tests its carry result. It checks bits 6/2/3/0/1 at 0xFFC3F9, bounds changes to the packed word at A0+0x28 and tail-branches to matched +0x5BDA. Caller +0x5966 is now linked to dispatch-table slot +0x4F86 consumed at +0x1F8C. Ownership is inferred; higher-level reachability, input/state meanings and runtime remain unknown.

- SRUN_M.PRG +0x4EF8 is a matched 18-byte Tier 1 indexed word marker. BSR callers +0x4E7A/+0x4EB2 are local input paths that update 0xFFCF4C and derive A0+0x0A as twice (15-selector). It writes 0x0EEE at 0xFFC8D0 indexed by that record word. Ownership is inferred; caller root, buffer/value meanings and runtime remain unknown.

- SRUN_M.PRG +0x4D24 is a matched 32-byte Tier 1 opposed-word pattern fill. Setup +0x4C90 and its registered callback +0x4CE6 supply A0+0x26, initially 0x140 and decreased by four per callback. It fills 112 four-word records at 0xFFC49E with (value,0,-value,0). Ownership is inferred; wider entry/root, field/display/helper meanings and runtime remain unknown.

- SRUN_M.PRG +0x4F0A is a matched 62-byte Tier 1 timed table-word writer. Its sole call is callback entry +0x4E36, registered at +0x4DD6 through preserved +0x5232. It counts down a record byte, advances through preserved table +0x4F48 with FFFE wrap, and writes into 0xFFC8D0 using the same derived offset as matched +0x4EF8. Ownership is inferred; wider entry/root, field/helper/buffer/value meanings and runtime remain unknown.

- SRUN_M.PRG +0x4A5C is a matched 102-byte Tier 1 four-entry callback setup. Sole BSR +0x48D2 lies in callback +0x47FE, registered by +0x47C0. It registers preserved callback +0x4AC2 and calls preserved +0x5C1C four times with low-byte indices 0-3/value 2 and the local data pointer at 0xFFCE8E. Ownership is inferred; wider root, field/helper/data meanings and runtime remain unknown.

- SRUN_M.PRG +0x495E is a matched 254-byte Tier 1 local command interpreter. Its sole external BSR is callback entry +0x47FE, registered by +0x47C0; the other five Ghidra XREFs are internal backedges. It interprets high-word commands from preserved table +0x4BB0, maintaining loop/delay fields and calling preserved transfer/data helpers. Ownership is inferred; wider root, field/helper/data meanings and runtime remain unknown.

- SRUN_S.PRG +0x14D0 is a matched 84-byte Tier 1 alternate bitmap-row expander at Sub-CPU runtime 0x114D0. Two BSRs in maintained +0x13F0 split an out-of-range record word into byte indices. It expands sixteen input bytes from 0x5C000 + index*16 into sixteen output longwords using alternating phases and byte 0x141A2. Ownership is inferred; higher-level caller, field/visual meanings and runtime use remain unknown.

- SRUN_S.PRG +0x08A6 is a matched 20-byte Tier 1 matrix-word scale helper at Sub-CPU runtime 0x108A6. Verified calls +0x07F2/+0x0802 are inside maintained +0x07CA, called by maintained mode builder +0x0618. It signed-multiplies D2.w by word 0x10574, shifts the product right by eight and restores D0. Ownership is inferred; coefficient/coordinate/field meanings and runtime remain unknown.

- SRUN_X.P +0x374E is a matched 12-byte Tier 1 script-cursor replacement handler. Four stream pointers refer to it; maintained +0x3494 initializes the stream and maintained +0x3628/+0x376C use the same cursor/dispatcher. It stores the longword at A1 into A0+0x3C and tail-jumps to preserved +0x34EE. Ownership is inferred; stream-event meanings and runtime remain unknown. Ghidra also associates the common dispatcher range, which is preserved outside this JMP-bounded unit.

- SRUN_X.P +0x375A is a matched 18-byte Tier 1 stream-state cleanup handler. Three canonical stream pointers target it; maintained +0x3494 initializes the stream consumed by preserved +0x34EE. It calls preserved +0x2456, clears 0xFFCEB0/0xFFC414 and returns. Ownership is inferred; helper/flag/event meanings and runtime remain unknown.

- SRUN_X.P +0x1EFA is a matched 36-byte Tier 1 script-backstep service wrapper, command-table entry 54 at +0x179A. Consumer +0x16A0 reads commands through 0xFFC40C and calls through the table at +0x16B6. It backs the cursor up by two, sets 0xFFC415, passes pointer 0xFFCF78 and a low-byte argument to preserved +0x2F2E, then tail-branches to +0x2A4E. Ownership is inferred; pointer/helper/flag/event meanings and runtime remain unknown.

- SRUN_X.P +0x427E is a matched 52-byte Tier 1 record mailbox-pointer setup. One of its two calls is in maintained +0x3F76, which supplies a 0x200200-based input pointer. It publishes (record pointer - 0x200200 + 0xC0200), signals mailbox bit 2, sets the record cursor to 0x210000 and tail-branches to preserved +0x3236. Ownership is inferred; address-domain/banking, mailbox/field/helper meanings and runtime remain unknown.

- SRUN_X.P +0x1E50 is a matched 170-byte Tier 1 script-transfer service, entry 53 at +0x1796 in the table consumed at +0x16A0. It stages local transfer fields, reads three header words at 0x204400, invokes preserved transfer/dispatch helpers and saves 0xFFCF68 to 0xFFCF78 for adjacent matched +0x1EFA. Ownership is inferred; field/header/address-domain/helper/event meanings and runtime remain unknown.

- COM_22.P +0xA53A is a matched 54-byte Tier 1 first-eligible-record marker. Table entry 16 registers callback +0xA510, which uses its carry result. It scans 32 local records, sets byte +0x7C to FF on the first eligible record and clears carry, or sets carry when none qualify. Ownership is inferred; record/field/helper/event meanings and runtime remain unknown.

- COM_31.P +0xA56C is a matched 56-byte Tier 1 record/table selection helper. Its sole caller is the continuation installed by maintained +0xA4DE. It derives two record bytes through word multiply/byte addition, saves the old local pointer at 0x21AC12, installs preserved pointer +0xA5A4 and calls preserved +0x3EFA. Ownership is inferred; field/table/helper/event meanings and runtime remain unknown.

- COM_32.P +0xA558 is a matched 48-byte Tier 1 local sequence-task setup, entry 9 of the table consumed at +0x8A78. It registers preserved callback +0xA588, initializes record fields and installs preserved payload +0xA58E. Ownership is inferred; payload/field/helper/event meanings and runtime remain unknown.

- COM_33.P +0xA4E2 is a matched 48-byte Tier 1 flagged-record setup, table entry 6 consumed at +0x8A78. It registers preserved callback +0xA512, initializes two record fields with local payload +0xA534 and sets 0xFFCEB2. Its callback tests that flag before changing record state/continuation. Ownership is inferred; full flag lifecycle, payload/field/helper/event meanings and runtime remain unknown.

- COM_34.P +0xA4F2 is a matched 68-byte Tier 1 stream-record publish setup, table entry 8 consumed at +0x8A78. It registers preserved callback +0xB5F8, initializes local payload/continuation pointers, calls the stream selector, increments 0xFFCEB1 and publishes record byte +0x01 at 0xFFCFE0. Ownership is inferred; field/payload/helper/event meanings and runtime remain unknown.

- COM_34.P +0xA544 is a matched 84-byte Tier 1 record-continuation handoff, entry 16 in the table consumed at +0x1BF8/+0x1C06. It publishes a returned pointer at 0x21ABD4/DA, saves and replaces a record continuation, and copies 0xFFCFE0 from maintained +0xA4F2 into record +0x7F. Ownership is inferred; record/field/helper/event meanings and runtime remain unknown.

- COM_41.P +0xA500 is a matched 72-byte Tier 1 flagged-record task setup, table entry 7 consumed at +0x8A78. It registers preserved callback +0xA548, initializes record words/bytes and local payload +0xA562, increments word 0x21AC10 and sets 0xFFCEB1 after two helper calls. Ownership is inferred; record/field/payload/helper/event meanings, full flag lifecycle and runtime remain unknown.

- COM_50.P +0xA54E is a matched 50-byte Tier 1 paired record-marker insertion, table entry 17 consumed at +0x1BF8/+0x1C06. It searches four-byte records at 0xFFC0E4, writes 0x110000FF and then 0x130000FF into zero-first-byte slots, and reuses D6 unchanged between searches. Ownership is inferred; list capacity, marker/record/consumer meanings and runtime remain unknown.

- COM_51.P +0xA548 is a matched 48-byte Tier 1 flag-conditioned record setup, table entry 5 consumed at +0x8A78. It registers preserved callback +0xA578, installs local payload +0xA588, initializes a record word and conditionally calls +0xB0A0 when record byte +0x07 has bit 6 set. Ownership is inferred; field/payload/table/helper/event meanings and runtime remain unknown.

- COM_61.P +0xA5BC is a matched 48-byte Tier 1 callback/continuation record setup, table entry 6 consumed at +0x8A78. It registers preserved callback +0xA5EC, initializes a record word and local payload +0xA61E, and stores preserved +0xB294 at record +0x1A. Its local callback uses flag 0xFFCEB0 and advances a local record-state path. Ownership is inferred; flag lifecycle and field/payload/helper/event meanings and runtime remain unknown.

- COM_61.P +0xA4F2 is a matched 70-byte Tier 1 tagged record-parameter setup, table entry 9 consumed at +0x8A78. It initializes a record, increments word 0x21AC10, sets tag 2 at +0x40 and copies word 0xFFBFE4 to +0x42. Local +0x81E4 supplies that word from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown.

- COM_65.P +0xA4E4 is a matched 82-byte Tier 1 record-parameter byte setup, table entry 4 consumed at +0x8A78. It copies bytes 0xFFBFE4/E5 separately into record +0x42/+0x43, initializes record fields and sets word 0x21AC10 to 1. Local +0x81E4 supplies the input word from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown.

- COM_67.P +0xA50A is a matched 64-byte Tier 1 record-parameter word setup, table entry 8 consumed at +0x8A78. It initializes a record, copies 0xFFBFE4 to record +0x42 and increments word 0x21AC10. Local +0x81E4 supplies that parameter from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown.

- COM_68.P +0x21CA is a matched 44-byte Tier 1 stream-state command entry. Its verified dispatcher selects table slot 106; it transfers stream words into local state and continues at preserved +0x21F6. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0x5166 is a matched 22-byte Tier 1 record-cell conditional clear. Rooted command +0x2B62 selects records by +0x47 and calls it through +0x830A; it clears the cell high byte only when the masked record identifier matches. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0x517C is a matched 26-byte Tier 1 record-cell assignment. Caller +0x4634 clears the old association through matched +0x5166, changes record coordinates and assigns the six-bit identifier through this entry. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0x5196 is a matched 30-byte Tier 1 conditional record-cell assignment. It assigns the six-bit identifier only when the cell high byte is zero, retaining the low byte. Local constructors and movement paths use this companion to matched clear/assign entries. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0x5A8A is a matched 30-byte Tier 1 record-context capture. Three table-dispatched state paths snapshot selected record/selector words before using a preserved state dispatcher and record +0x7C transitions. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0xA03A is a matched 34-byte Tier 1 related-record position setup. Two locally dispatched constructors link records and use selected source state plus 0x21ABA0 to initialize two word fields. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0x8EAC is a matched 36-byte Tier 1 cell-address routine for the local record-association buffer. Its callers validate bounds and interpret the cell high byte against the 0x80-byte record pool; matched clear/assign entries use the same state protocol. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0x711E is a matched 40-byte Tier 1 record-value presentation dispatcher. The local editable-state transaction copies record +0x6F..+0x75 to scratch and can write it back; this entry selects additional groups using byte +0x40. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0xACCE is a matched 44-byte Tier 1 record-value pair/sum routine. It publishes an indexed record byte and byte +0x73 separately, then their word sum, for local mode-dispatched state paths. Ownership is inferred; value/helper/supplier meanings and runtime remain unknown.

- COM_68.P +0xA6DA is a matched 54-byte Tier 1 seven-ID lookup. It returns the +0x16 byte of the first 24-byte table record whose ID is 11..14, for a local mode-specific calculation. Ownership is inferred; category/field/helper/supplier meanings and runtime remain unknown.

## Static evidence

The clean source checkpoint `048a49a` passed `python -m tools.doctor --full`: 124 tests, 11 checks, zero warnings and zero failures. The [static audit](../reference/static-checkpoints/indirect-handlers-2026-11-29/evidence.json) binds the four handlers, canonical ranges, source hashes, uniqueness counts and [whole-disc receipt](../reference/static-checkpoints/indirect-handlers-2026-11-29/gate.json) to that revision.

Clean overnight source checkpoint `b74f2e0` passed 124 unit tests and all 11 doctor checks with zero warnings or failures. The [overnight static audit](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/evidence.json) binds 10 new matches / 808 bytes to their committed sources and the [whole-disc receipt](../reference/static-checkpoints/overnight-2026-11-29-b74f2e0/gate.json). One mixed-entry formatter candidate (+0x7DC2) was preserved BLOCKED at zero parks at that checkpoint. Runtime execution of those ten matches remained unobserved.

## Latest canonical gates

- Static gate: VERIFIED as above.
- The current +0xA6DA static gate passed as above. Full-doctor validation passed: 150 tests, all static checks, 10 passes / one expected uncommitted-work warning / zero failures. Candidate-inventory, discovery and census checks also passed. Runtime execution remains unobserved; the prior runtime receipt does not bind the latest static receipt.
- Runtime execution of the newly matched functions remains unobserved.
