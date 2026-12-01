# Shadowrun documentation index

Start every session with [AGENTS.md](AGENTS.md) and follow its startup order. Read this index, then the current [handoff](docs/HANDOFF.md), [three-line progress checkpoint](docs/PROGRESS.md), [verified/planned status](docs/STATUS.md), [workflow hard gates](docs/WORKFLOW.md) section 0, and [matching definitions](docs/definitions.md). Before selecting or retrying a candidate, read every dated attempt ledger and use the authoritative shared queue.

For the game-function total and coverage denominator, follow the [function census and authored denominator plan](docs/FUNCTION_CENSUS.md). It tracks verified Ghidra/census steps and open root, code/data, and ownership reconciliation. The current 21,479 Ghidra entries are not a confirmed game-function total.

**Index maintenance:** This page indexes every tracked Markdown document and the core machine-readable records, procedures, and queue files. When adding or changing a document or workflow, update its row and read/update triggers here. After a checkpoint, remove superseded counts, gate receipts, and next actions from live summaries (`agent.md`, `HANDOFF.md`, `STATUS.md`, and `PROGRESS.md`); preserve past outcomes in append-only dated ledgers and immutable receipt/bundle history.

## Current matching checkpoint

There are **191 total authored matches**: the historical 734-byte pilot plus 190 post-pilot units. Total authored coverage is 16,960 bytes.

The static whole-disc gate passed for 191 assembled ranges including the pilot (190 manifest assembly units), preserving 190,412,224 non-target bytes and canonical ISO SHA-256 ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2. Receipt SHA-256: f315ac8c31a4cba0bbe6d50e4b33dbd23d0fe4a5a8eafbfd547c0f5f78de4fc9. Runtime execution remains unobserved.

Latest accepted Tier 1 additions include SRUN_A.P +0x7DB4 (14 bytes), +0x7AC8 (16 bytes), +0x564A (20 bytes), +0x5CAE (26 bytes), +0x7A14 (26 bytes), +0x132A (28 bytes), +0x7D98 (28 bytes), +0x0E68 (36 bytes), +0x0E8C (36 bytes), +0x6D52 (36 bytes), +0x799A (36 bytes), +0x701E (52 bytes), +0x7E1E (52 bytes), +0x73CA (54 bytes), +0x7E62 (58 bytes), +0x6440 (62 bytes), +0x7826 (62 bytes), +0x70B8 (66 bytes), +0x7D22 (66 bytes), +0x0EB0 (68 bytes), +0x5172 (68 bytes), +0x7542 (74 bytes), +0x7052 (82 bytes), +0x7944 (86 bytes), +0xA350 (86 bytes), +0x765A (88 bytes), and +0x6D76 (90 bytes). Exact spans, caller evidence, uniqueness checks, caveats, and gate receipts are recorded in the dated ledger and matching notes; ownership remains an evidence-based inference, and shared helper bodies remain preserved.

The candidate inventory has 21,464 entries. The authoritative shared queue and canonical effective state agree at 1,656 closed identities (1,369 DEDUP_SKIPPED, 184 MATCH, 76 BLOCKED, 27 PARTIAL), with 0 active claims. Six earliest assembly units predate queue claims; 184 queue MATCH closures plus those six units account for 190 post-pilot units. These counts do not establish a game-authored denominator.

Tier 3 multi-overlay templates remain preserved unless materially new supplier/provenance evidence emerges. MSCDM.BIN and MSCDS.BIN remain comparison-only. COM_50.P +0x122 stays BLOCKED at zero parks; no template source reconstruction is authorized.

SRUN_A.P +0x7A14 is now matched as a 26-byte Tier 1 body; its only incoming direct call is +0x6792 in +0x66EC. The preceding unclassified +0x79E8 path falls through into the suffix and remains outside the enrolled range.

SRUN_A.P +0x132A is a 28-byte Tier 1 lookup routine. It compares D1's high byte with eight bytes at $FFCF9A and returns a zero-based index on a match; no match also returns zero. Its direct caller stores the result at A0+$4C and indexes a state byte at $FFC8A0. Exact bytes and complete signature are unique across the 46-file corpus. See the dated ledger and [matching notes](docs/MATCHING.md). Runtime remains unobserved.

SRUN_A.P +0x7D98 is a 28-byte Tier 1 carry-return comparison. It sets C when unsigned $FFBD28 is below D0 masked to its low word; all eight local callers test C with BCC. SRUN_M.PRG +0x0436 initializes $FFBD28, while adjacent SRUN_A routines +0x7DB4/+0x7DC2 adjust and read it. This supports game-specific ownership as an inference; the value meaning remains unknown. See [matching notes](docs/MATCHING.md). Runtime remains unobserved.

SRUN_A.P +0x0E68 is a 36-byte Tier 1 indexed eight-byte record copy. It reads a word at $FFBD34, uses an eight-byte stride into $FFBF5E, and copies two longwords to $FFCF9A. Three direct callers include matched +0x13C8; local buffer use supports game-specific ownership as an inference. Runtime and record meaning remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x0E8C is a 36-byte Tier 1 descriptor-transfer setup ending in a tail branch to preserved helper +0x3536. Its two callers include matched +0x13C8; the local record inputs support game-specific ownership as an inference. Descriptor and helper semantics remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x6D52 is a 36-byte Tier 1 helper-derived state flag setter. The sole call is in a code block outside Ghidraâ€™s exported body ranges, so its root and runtime reachability remain open; local game-state flow supports ownership as an inference. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x799A is a 36-byte Tier 1 selection-record value loader. Its normal path reads the indexed row word at +$12 into $21AB00 and clears carry; selector value 2 tail-branches to preserved +0x79BE for a carry result the caller consumes. The direct caller, matched +0x7A2E stager, +0x7CA4 row renderer, and +0x719C panel reader support inferred game-specific ownership. Selector and record meanings remain unnamed; see [matching notes](docs/MATCHING.md).

SRUN_A.P +0xAD04 is a 38-byte Tier 1 callback-continuation dispatcher. It pops the BSR continuation, saves it at A0+$38, invokes preserved +0xAD2A with D0=1, waits through +0x3250, and either returns on A0+$2C or restores the continuation at A0+$02 and jumps to it. The local +0xABF0 call path and matched +0xADBE stream handler support inferred game-specific ownership; caller-block root and object-field meanings remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x79BE is a 42-byte Tier 1 state-byte comparison gate reached from matched +0x799A on the selector-2 path. It preserves D0-D1/A4, calls preserved +0xB8EC, compares $FFC039 with $21AB04, and returns carry set on mismatch or clear on equality. The matched caller skips the row on carry. Helper and field meanings remain unknown; see [matching notes](docs/MATCHING.md).

SRUN_A.P +0x6826 is a 44-byte Tier 1 state-table byte-index lookup. It scans RAM bytes at $FFCDE2 for selector $FFC038, stores the matching index at A0+$40, or clears A0+$42 when it reaches $FF. Its direct caller is in callback block +0x67A2, supplied to helper +0x314E from the pointer-table-rooted +0x66EC path. Table and record meanings remain unknown; see [matching notes](docs/MATCHING.md).

SRUN_A.P +0x0E3A is a 46-byte Tier 1 sentinel-gated record-byte dispatcher. It calls matched +0x0E68 to load eight bytes at $FFCF9A, scans all eight positions, and calls +0x0EB0 for each non-$FF byte while preserving loop state. Its incoming tail branch is from +0x2DCA, reached through pointer table +0x1AC6; callback setup supports inferred game-specific ownership. Marker meanings remain unknown; see [matching notes](docs/MATCHING.md).

SRUN_A.P +0xAE92 is a 46-byte Tier 1 page copy/fill helper called only by matched +0xADBE on its $26 page-control path. It copies 160 bytes between fixed Word RAM buffers and writes 32 longwords of $80008000 at $237840. This supports inferred game-specific ownership; memory layout, fill-pattern meaning and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x701E is a matched 52-byte Tier 1 map-comparison helper. It maps $FFCFF4 through the table at +0x70A4, compares the mapped byte with four bytes at $21AB08, and returns the result in carry. Its caller at +0x6E90 is inside pointer-table-rooted +0x66EC and stores state 2 at $FFC020 when carry is set. Ownership is inferred from this game-local state flow; see matching notes.

SRUN_A.P +0x7E1E is a matched 52-byte Tier 1 decimal digit-pair VDP writer. It selects two words from the local table at +0x7E9C using the remainder computed by +0x7DE2 and writes them through $C00000. Its local display path supports inferred game-specific ownership; exact bytes/signature occur once across 46 inputs. See matching notes.

SRUN_A.P +0x7826 is a matched 62-byte Tier 1 local handler-state setup with seven incoming overlay-local branches. It registers callback entry +0x7864 through preserved allocator +0x314E, fills four record fields, sets $FFC415/$FFC414, and calls preserved setup +0x2D04. Ownership is inferred from the local callback/record path; field meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x70B8 is a matched 66-byte Tier 1 selection-panel state setup. The registered callback at +0x6AF2 selects state $8D1A and calls it at +0x6AFE. It clears $21AB10/$21AB12, calls matched +0x719C, iterates three $100-spaced D5 positions using $21AB0C and adjacent +0x728E, then calls matched +0x70FA. Exact bytes and complete instruction signature each occur once across the 46 verified executable files. Ownership is inferred from the local callback/render path; state-field meanings and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x7D22 is a matched 66-byte Tier 1 selection-row VDP pattern writer. The matched +0x7CA4 row renderer calls it at +0x7D0A after setting FFCF88 to 0x17 or 0x11, pointing A2 into the local resource at 0x237400, and setting D5 to 0xC510. The routine performs two DBRA word-transfer passes from (A2)+ to VDP port 0x00C00000, calling preserved +0x4016 before each and advancing D5 by 0x80 after each. Exact bytes and complete signature occur once across 46 verified executables. Ownership is inferred from the matched local selection-row/resource path; resource and VDP semantics and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x0EB0 is a matched 68-byte Tier 1 record-byte callback setup. Matched +0x0E3A calls it at +0x0E58 for each non-FF byte, passing the byte in D0 and the slot index in D1. It registers callback +0x0EF4 through preserved allocator +0x314E, writes record type 0x0400 and D1/D0 at offsets +0x48/+0x4A, copies the slot's two-word entry from local table +0x17DE into offsets +0x0A/+0x0E and +0x1E/+0x20, then calls matched +0x0E8C. Exact bytes and aligned signature each occur once across 46 verified executables. Ownership is inferred from the matched local caller/table/transfer path; record and table meanings and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x5172 is a matched 68-byte Tier 1 callback-record setup. Its sole incoming call at +0x5122 is in callback block +0x5116, registered by local initializer +0x50F6; +0x5172 in turn registers adjacent callback +0x51B6. It stores A0 at +$30(A1), calls preserved helpers +0x489E with D0=0/1 and +0x42DC with D0=3, then writes 0xE088/0x2012/0 to 0xFFCEB4/B6/B8. The game-local registration and record-use chain supports inferred ownership; helper/field meanings and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x7944 is a matched 86-byte Tier 1 selection-record list builder. Callback +0x7864, registered by matched +0x7826, calls it with saved record fields. It scans a 32-bit mask, uses matched helpers +0x799A and +0x7A2E, and writes an FF-terminated index list to 0xFFCDEA. The local callback/record/resource path supports inferred game-specific ownership; field meanings and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0xA350 is a matched 86-byte Tier 1 script service wrapper. Its sole transfer is the tail JMP from matched script dispatcher +0x18C4; it registers adjacent callback +0xA3A6, prepares two overlay-local resource descriptors, and invokes matched field transfer +0xA816. The local dispatch/callback/resource/state paths support inferred game-specific ownership; helper and field meanings and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x765A is a matched 88-byte Tier 1 selection-list slot transfer. Its sole caller +0x7648 is callback +0x763C, which is registered by setup +0x761C through preserved +0x314E. It scans six local state bytes and passes active entries through overlay helper +0x76B2 and preserved helpers +0xB912/+0x7E56. Local ownership is inferred; field/display meanings and runtime remain unknown. See docs/MATCHING.md.

SRUN_A.P +0x6D76 is a matched 90-byte Tier 1 selection-list populator. Its sole BSR caller +0x6C4A initializes local A0 list fields and calls matched +0x7CA4/+0x7AD8. It scans twenty records, appends active indices and an FF terminator, and stores the count at A0+$42. Game-specific ownership is inferred; the caller root, field/helper/resource meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x7400 is a matched 96-byte Tier 1 indexed two-row VDP writer. Calls +0x73A0/+0x73AA are in local callback +0x7342, registered at +0x7322 through preserved +0x314E; the callback supplies table +0x7460 and two bytes from each of four local records. Ownership is inferred; broader root, field/resource/display/helper meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x6DD0 is a matched 136-byte Tier 1 selected-record triplet display routine. Sole BSR +0x6B3C is in callback +0x6B30, registered by setup +0x6B10 through preserved +0x314E. It selects a record, copies three bytes to 0x21AB10-12 and calls local display helpers. Ownership is inferred; broader caller root, field/helper/resource meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_A.P +0x5B44 is a matched 150-byte Tier 1 input-state sampler. Sole BSR +0x5A54 in +0x5966 tests its carry result. It checks bits 6/2/3/0/1 at 0xFFC3F9, bounds changes to the packed word at A0+0x28 and tail-branches to matched +0x5BDA. Caller +0x5966 is now linked to dispatch-table slot +0x4F86 consumed at +0x1F8C. Ownership is inferred; higher-level reachability, input/state meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_M.PRG +0x4EF8 is a matched 18-byte Tier 1 indexed word marker. BSR callers +0x4E7A/+0x4EB2 are local input paths that update 0xFFCF4C and derive A0+0x0A as twice (15-selector). It writes 0x0EEE at 0xFFC8D0 indexed by that record word. Ownership is inferred; caller root, buffer/value meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_M.PRG +0x4D24 is a matched 32-byte Tier 1 opposed-word pattern fill. Setup +0x4C90 and its registered callback +0x4CE6 supply A0+0x26, initially 0x140 and decreased by four per callback. It fills 112 four-word records at 0xFFC49E with (value,0,-value,0). Ownership is inferred; wider entry/root, field/display/helper meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_M.PRG +0x4F0A is a matched 62-byte Tier 1 timed table-word writer. Its sole call is callback entry +0x4E36, registered at +0x4DD6 through preserved +0x5232. It counts down a record byte, advances through preserved table +0x4F48 with FFFE wrap, and writes into 0xFFC8D0 using the same derived offset as matched +0x4EF8. Ownership is inferred; wider entry/root, field/helper/buffer/value meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_M.PRG +0x4A5C is a matched 102-byte Tier 1 four-entry callback setup. Sole BSR +0x48D2 lies in callback +0x47FE, registered by +0x47C0. It registers preserved callback +0x4AC2 and calls preserved +0x5C1C four times with low-byte indices 0-3/value 2 and the local data pointer at 0xFFCE8E. Ownership is inferred; wider root, field/helper/data meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_M.PRG +0x495E is a matched 254-byte Tier 1 local command interpreter. Its sole external BSR is callback entry +0x47FE, registered by +0x47C0; the other five Ghidra XREFs are internal backedges. It interprets high-word commands from preserved table +0x4BB0, maintaining loop/delay fields and calling preserved transfer/data helpers. Ownership is inferred; wider root, field/helper/data meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_S.PRG +0x14D0 is a matched 84-byte Tier 1 alternate bitmap-row expander at Sub-CPU runtime 0x114D0. Two BSRs in maintained +0x13F0 split an out-of-range record word into byte indices. It expands sixteen input bytes from 0x5C000 + index*16 into sixteen output longwords using alternating phases and byte 0x141A2. Ownership is inferred; higher-level caller, field/visual meanings and runtime use remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_S.PRG +0x08A6 is a matched 20-byte Tier 1 matrix-word scale helper at Sub-CPU runtime 0x108A6. Verified calls +0x07F2/+0x0802 are inside maintained +0x07CA, called by maintained mode builder +0x0618. It signed-multiplies D2.w by word 0x10574, shifts the product right by eight and restores D0. Ownership is inferred; coefficient/coordinate/field meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_X.P +0x374E is a matched 12-byte Tier 1 script-cursor replacement handler. Four stream pointers refer to it; maintained +0x3494 initializes the stream and maintained +0x3628/+0x376C use the same cursor/dispatcher. It stores the longword at A1 into A0+0x3C and tail-jumps to preserved +0x34EE. Ownership is inferred; stream-event meanings and runtime remain unknown. Ghidra also associates the common dispatcher range, which is preserved outside this JMP-bounded unit. See [matching notes](docs/MATCHING.md).

SRUN_X.P +0x375A is a matched 18-byte Tier 1 stream-state cleanup handler. Three canonical stream pointers target it; maintained +0x3494 initializes the stream consumed by preserved +0x34EE. It calls preserved +0x2456, clears 0xFFCEB0/0xFFC414 and returns. Ownership is inferred; helper/flag/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_X.P +0x1EFA is a matched 36-byte Tier 1 script-backstep service wrapper, command-table entry 54 at +0x179A. Consumer +0x16A0 reads commands through 0xFFC40C and calls through the table at +0x16B6. It backs the cursor up by two, sets 0xFFC415, passes pointer 0xFFCF78 and a low-byte argument to preserved +0x2F2E, then tail-branches to +0x2A4E. Ownership is inferred; pointer/helper/flag/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_X.P +0x427E is a matched 52-byte Tier 1 record mailbox-pointer setup. One of its two calls is in maintained +0x3F76, which supplies a 0x200200-based input pointer. It publishes (record pointer - 0x200200 + 0xC0200), signals mailbox bit 2, sets the record cursor to 0x210000 and tail-branches to preserved +0x3236. Ownership is inferred; address-domain/banking, mailbox/field/helper meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

SRUN_X.P +0x1E50 is a matched 170-byte Tier 1 script-transfer service, entry 53 at +0x1796 in the table consumed at +0x16A0. It stages local transfer fields, reads three header words at 0x204400, invokes preserved transfer/dispatch helpers and saves 0xFFCF68 to 0xFFCF78 for adjacent matched +0x1EFA. Ownership is inferred; field/header/address-domain/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_22.P +0xA53A is a matched 54-byte Tier 1 first-eligible-record marker. Table entry 16 registers callback +0xA510, which uses its carry result. It scans 32 local records, sets byte +0x7C to FF on the first eligible record and clears carry, or sets carry when none qualify. Ownership is inferred; record/field/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_31.P +0xA56C is a matched 56-byte Tier 1 record/table selection helper. Its sole caller is the continuation installed by maintained +0xA4DE. It derives two record bytes through word multiply/byte addition, saves the old local pointer at 0x21AC12, installs preserved pointer +0xA5A4 and calls preserved +0x3EFA. Ownership is inferred; field/table/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_32.P +0xA558 is a matched 48-byte Tier 1 local sequence-task setup, entry 9 of the table consumed at +0x8A78. It registers preserved callback +0xA588, initializes record fields and installs preserved payload +0xA58E. Ownership is inferred; payload/field/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_33.P +0xA4E2 is a matched 48-byte Tier 1 flagged-record setup, table entry 6 consumed at +0x8A78. It registers preserved callback +0xA512, initializes two record fields with local payload +0xA534 and sets 0xFFCEB2. Its callback tests that flag before changing record state/continuation. Ownership is inferred; full flag lifecycle, payload/field/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_34.P +0xA4F2 is a matched 68-byte Tier 1 stream-record publish setup, table entry 8 consumed at +0x8A78. It registers preserved callback +0xB5F8, initializes local payload/continuation pointers, calls the stream selector, increments 0xFFCEB1 and publishes record byte +0x01 at 0xFFCFE0. Ownership is inferred; field/payload/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_34.P +0xA544 is a matched 84-byte Tier 1 record-continuation handoff, entry 16 in the table consumed at +0x1BF8/+0x1C06. It publishes a returned pointer at 0x21ABD4/DA, saves and replaces a record continuation, and copies 0xFFCFE0 from maintained +0xA4F2 into record +0x7F. Ownership is inferred; record/field/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_41.P +0xA500 is a matched 72-byte Tier 1 flagged-record task setup, table entry 7 consumed at +0x8A78. It registers preserved callback +0xA548, initializes record words/bytes and local payload +0xA562, increments word 0x21AC10 and sets 0xFFCEB1 after two helper calls. Ownership is inferred; record/field/payload/helper/event meanings, full flag lifecycle and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_50.P +0xA54E is a matched 50-byte Tier 1 paired record-marker insertion, table entry 17 consumed at +0x1BF8/+0x1C06. It searches four-byte records at 0xFFC0E4, writes 0x110000FF and then 0x130000FF into zero-first-byte slots, and reuses D6 unchanged between searches. Ownership is inferred; list capacity, marker/record/consumer meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_51.P +0xA548 is a matched 48-byte Tier 1 flag-conditioned record setup, table entry 5 consumed at +0x8A78. It registers preserved callback +0xA578, installs local payload +0xA588, initializes a record word and conditionally calls +0xB0A0 when record byte +0x07 has bit 6 set. Ownership is inferred; field/payload/table/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_61.P +0xA5BC is a matched 48-byte Tier 1 callback/continuation record setup, table entry 6 consumed at +0x8A78. It registers preserved callback +0xA5EC, initializes a record word and local payload +0xA61E, and stores preserved +0xB294 at record +0x1A. Its local callback uses flag 0xFFCEB0 and advances a local record-state path. Ownership is inferred; flag lifecycle and field/payload/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_61.P +0xA4F2 is a matched 70-byte Tier 1 tagged record-parameter setup, table entry 9 consumed at +0x8A78. It initializes a record, increments word 0x21AC10, sets tag 2 at +0x40 and copies word 0xFFBFE4 to +0x42. Local +0x81E4 supplies that word from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_65.P +0xA4E4 is a matched 82-byte Tier 1 record-parameter byte setup, table entry 4 consumed at +0x8A78. It copies bytes 0xFFBFE4/E5 separately into record +0x42/+0x43, initializes record fields and sets word 0x21AC10 to 1. Local +0x81E4 supplies the input word from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_67.P +0xA50A is a matched 64-byte Tier 1 record-parameter word setup, table entry 8 consumed at +0x8A78. It initializes a record, copies 0xFFBFE4 to record +0x42 and increments word 0x21AC10. Local +0x81E4 supplies that parameter from an indexed twenty-byte record. Ownership is inferred; parameter lifecycle, field/payload/helper/event meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x21CA is a matched 44-byte Tier 1 stream-state command entry. Its verified dispatcher selects table slot 106; it transfers stream words into local state and continues at preserved +0x21F6. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x5166 is a matched 22-byte Tier 1 record-cell conditional clear. Rooted command +0x2B62 selects records by +0x47 and calls it through +0x830A; it clears the cell high byte only when the masked record identifier matches. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x517C is a matched 26-byte Tier 1 record-cell assignment. Caller +0x4634 clears the old association through matched +0x5166, changes record coordinates and assigns the six-bit identifier through this entry. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x5196 is a matched 30-byte Tier 1 conditional record-cell assignment. It assigns the six-bit identifier only when the cell high byte is zero, retaining the low byte. Local constructors and movement paths use this companion to matched clear/assign entries. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x5A8A is a matched 30-byte Tier 1 record-context capture. Three table-dispatched state paths snapshot selected record/selector words before using a preserved state dispatcher and record +0x7C transitions. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0xA03A is a matched 34-byte Tier 1 related-record position setup. Two locally dispatched constructors link records and use selected source state plus 0x21ABA0 to initialize two word fields. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x8EAC is a matched 36-byte Tier 1 cell-address routine for the local record-association buffer. Its callers validate bounds and interpret the cell high byte against the 0x80-byte record pool; matched clear/assign entries use the same state protocol. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0x711E is a matched 40-byte Tier 1 record-value presentation dispatcher. The local editable-state transaction copies record +0x6F..+0x75 to scratch and can write it back; this entry selects additional groups using byte +0x40. Ownership is inferred; field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0xACCE is a matched 44-byte Tier 1 record-value pair/sum routine. It publishes an indexed record byte and byte +0x73 separately, then their word sum, for local mode-dispatched state paths. Ownership is inferred; value/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

COM_68.P +0xA6DA is a matched 54-byte Tier 1 seven-ID lookup. It returns the +0x16 byte of the first 24-byte table record whose ID is 11..14, for a local mode-specific calculation. Ownership is inferred; category/field/helper/supplier meanings and runtime remain unknown. See [matching notes](docs/MATCHING.md).

## Verified functions since the pilot

| CPU | File and entry | Bytes | Maintained source |
|---|---|---:|---|
| main 68000 | COM_68.P +0xA6DA | 54 | [com_68_first_category_value_a6da](src/units/com_68_first_category_value_a6da.asm) |
| main 68000 | COM_68.P +0xACCE | 44 | [com_68_record_value_pair_sum_acce](src/units/com_68_record_value_pair_sum_acce.asm) |
| main 68000 | COM_68.P +0x711E | 40 | [com_68_record_value_dispatch_711e](src/units/com_68_record_value_dispatch_711e.asm) |
| main 68000 | COM_68.P +0x8EAC | 36 | [com_68_record_cell_address_8eac](src/units/com_68_record_cell_address_8eac.asm) |
| main 68000 | COM_68.P +0xA03A | 34 | [com_68_related_record_position_a03a](src/units/com_68_related_record_position_a03a.asm) |
| main 68000 | COM_68.P +0x5A8A | 30 | [com_68_record_context_capture_5a8a](src/units/com_68_record_context_capture_5a8a.asm) |
| main 68000 | COM_68.P +0x5196 | 30 | [com_68_record_cell_assign_if_empty_5196](src/units/com_68_record_cell_assign_if_empty_5196.asm) |
| main 68000 | COM_68.P +0x517C | 26 | [com_68_record_cell_assign_517c](src/units/com_68_record_cell_assign_517c.asm) |
| main 68000 | COM_68.P +0x5166 | 22 | [com_68_record_cell_clear_5166](src/units/com_68_record_cell_clear_5166.asm) |
| main 68000 | COM_68.P +0x21CA | 44 | [com_68_stream_state_setup_21ca](src/units/com_68_stream_state_setup_21ca.asm) |
| main 68000 | COM_67.P +0xA50A | 64 | [com_67_record_parameter_word_setup_a50a](src/units/com_67_record_parameter_word_setup_a50a.asm) |
| main 68000 | COM_65.P +0xA4E4 | 82 | [com_65_record_parameter_byte_setup_a4e4](src/units/com_65_record_parameter_byte_setup_a4e4.asm) |
| main 68000 | COM_61.P +0xA4F2 | 70 | [com_61_tagged_record_parameter_setup_a4f2](src/units/com_61_tagged_record_parameter_setup_a4f2.asm) |
| main 68000 | COM_61.P +0xA5BC | 48 | [com_61_callback_continuation_record_setup_a5bc](src/units/com_61_callback_continuation_record_setup_a5bc.asm) |
| main 68000 | COM_51.P +0xA548 | 48 | [com_51_flag_conditioned_record_setup_a548](src/units/com_51_flag_conditioned_record_setup_a548.asm) |
| main 68000 | COM_50.P +0xA54E | 50 | [com_50_paired_record_marker_insert_a54e](src/units/com_50_paired_record_marker_insert_a54e.asm) |
| main 68000 | COM_41.P +0xA500 | 72 | [com_41_flagged_record_task_setup_a500](src/units/com_41_flagged_record_task_setup_a500.asm) |
| main 68000 | COM_34.P +0xA544 | 84 | [com_34_record_continuation_handoff_a544](src/units/com_34_record_continuation_handoff_a544.asm) |
| main 68000 | COM_34.P +0xA4F2 | 68 | [com_34_stream_record_publish_setup_a4f2](src/units/com_34_stream_record_publish_setup_a4f2.asm) |
| main 68000 | COM_33.P +0xA4E2 | 48 | [com_33_flagged_record_setup_a4e2](src/units/com_33_flagged_record_setup_a4e2.asm) |
| main 68000 | COM_32.P +0xA558 | 48 | [com_32_local_sequence_task_setup_a558](src/units/com_32_local_sequence_task_setup_a558.asm) |
| main 68000 | COM_31.P +0xA56C | 56 | [com_31_record_table_selection_a56c](src/units/com_31_record_table_selection_a56c.asm) |
| main 68000 | COM_22.P +0xA53A | 54 | [com_22_record_pool_first_mark_a53a](src/units/com_22_record_pool_first_mark_a53a.asm) |
| main 68000 | SRUN_X.P +0x1E50 | 170 | [srun_x_script_transfer_service_1e50](src/units/srun_x_script_transfer_service_1e50.asm) |
| main 68000 | SRUN_X.P +0x427E | 52 | [srun_x_record_mailbox_pointer_setup_427e](src/units/srun_x_record_mailbox_pointer_setup_427e.asm) |
| main 68000 | SRUN_X.P +0x1EFA | 36 | [srun_x_script_backstep_service_1efa](src/units/srun_x_script_backstep_service_1efa.asm) |
| main 68000 | SRUN_X.P +0x375A | 18 | [srun_x_stream_state_cleanup_375a](src/units/srun_x_stream_state_cleanup_375a.asm) |
| main 68000 | SRUN_X.P +0x374E | 12 | [srun_x_script_cursor_replace_374e](src/units/srun_x_script_cursor_replace_374e.asm) |
| main 68000 | SRUN_M.PRG +0x495E | 254 | [srun_m_local_command_interpreter_495e](src/units/srun_m_local_command_interpreter_495e.asm) |
| main 68000 | SRUN_M.PRG +0x4A5C | 102 | [srun_m_four_entry_callback_setup_4a5c](src/units/srun_m_four_entry_callback_setup_4a5c.asm) |
| main 68000 | SRUN_M.PRG +0x4F0A | 62 | [srun_m_timed_table_word_writer_4f0a](src/units/srun_m_timed_table_word_writer_4f0a.asm) |
| main 68000 | SRUN_M.PRG +0x4D24 | 32 | [srun_m_opposed_word_pattern_fill_4d24](src/units/srun_m_opposed_word_pattern_fill_4d24.asm) |
| main 68000 | SRUN_M.PRG +0x4EF8 | 18 | [srun_m_indexed_word_marker_4ef8](src/units/srun_m_indexed_word_marker_4ef8.asm) |
| main 68000 | SRUN_A.P +0x5B44 | 150 | [srun_a_input_state_sampler_5b44](src/units/srun_a_input_state_sampler_5b44.asm) |
| main 68000 | SRUN_A.P +0x6DD0 | 136 | [srun_a_selected_record_triplet_display_6dd0](src/units/srun_a_selected_record_triplet_display_6dd0.asm) |
| main 68000 | SRUN_A.P +0x7400 | 96 | [srun_a_indexed_two_row_vdp_writer_7400](src/units/srun_a_indexed_two_row_vdp_writer_7400.asm) |
| main 68000 | COM_22.P +0xA570 | 146 | [com_22_record_pool_attribute_update_a570](src/units/com_22_record_pool_attribute_update_a570.asm) |
| main 68000 | COM_30.P +0xA562 | 36 | [com_30_record_action_state_set_a562](src/units/com_30_record_action_state_set_a562.asm) |
| main 68000 | COM_31.P +0xA4DE | 56 | [com_31_record_pool_continuation_select_a4de](src/units/com_31_record_pool_continuation_select_a4de.asm) |
| main 68000 | COM_32.P +0xA512 | 40 | [com_32_periodic_action_task_setup_a512](src/units/com_32_periodic_action_task_setup_a512.asm) |
| main 68000 | COM_68.P +0x0126 | 172 | [com_68_startup_init_0126](src/units/com_68_startup_init_0126.asm) |
| main 68000 | COM_68.P +0x3AA6 | 360 | [com_68_record_builder_3aa6](src/units/com_68_record_builder_3aa6.asm) |
| main 68000 | SRUN_A.P +0x032C | 30 | [srun_a_interrupt_guard_032c](src/units/srun_a_interrupt_guard_032c.asm) |
| main 68000 | SRUN_A.P +0x034A | 198 | [srun_a_scene_initializer_034a](src/units/srun_a_scene_initializer_034a.asm) |
| main 68000 | SRUN_A.P +0x0420 | 158 | [srun_a_init_0420](src/units/srun_a_init_0420.asm) |
| main 68000 | SRUN_A.P +0x04BE | 70 | [srun_a_config_04be](src/units/srun_a_config_04be.asm) |
| main 68000 | SRUN_A.P +0x132A | 28 | [srun_a_high_byte_table_index_lookup_132a](src/units/srun_a_high_byte_table_index_lookup_132a.asm) |
| main 68000 | SRUN_A.P +0x1346 | 48 | [srun_a_state_asset_transfer_selector_1346](src/units/srun_a_state_asset_transfer_selector_1346.asm) |
| main 68000 | SRUN_A.P +0x13C8 | 284 | [srun_a_slot_insert_13c8](src/units/srun_a_slot_insert_13c8.asm) |
| main 68000 | SRUN_A.P +0x1562 | 100 | [srun_a_slot_mark_1562](src/units/srun_a_slot_mark_1562.asm) |
| main 68000 | SRUN_A.P +0x169C | 56 | [srun_a_indexed_state_marks_169c](src/units/srun_a_indexed_state_marks_169c.asm) |
| main 68000 | SRUN_A.P +0x16D4 | 126 | [srun_a_pair_block_16d4](src/units/srun_a_pair_block_16d4.asm) |
| main 68000 | SRUN_A.P +0x18C4 | 76 | [srun_a_script_operand_18c4](src/units/srun_a_script_operand_18c4.asm) |
| main 68000 | SRUN_A.P +0x4FDE | 42 | [srun_a_indexed_dispatch_4fde](src/units/srun_a_indexed_dispatch_4fde.asm) |
| main 68000 | SRUN_A.P +0x53A8 | 48 | [srun_a_repeated_mask_pass_53a8](src/units/srun_a_repeated_mask_pass_53a8.asm) |
| main 68000 | SRUN_A.P +0x54D8 | 72 | [srun_a_table_handler_54d8](src/units/srun_a_table_handler_54d8.asm) |
| main 68000 | SRUN_A.P +0x55F6 | 46 | [srun_a_record_flags_55f6](src/units/srun_a_record_flags_55f6.asm) |
| main 68000 | SRUN_A.P +0x5672 | 76 | [srun_a_asset_transfer_continuation_5672](src/units/srun_a_asset_transfer_continuation_5672.asm) |
| main 68000 | SRUN_A.P +0x56BE | 82 | [srun_a_state_gated_resource_stager_56be](src/units/srun_a_state_gated_resource_stager_56be.asm) |
| main 68000 | SRUN_A.P +0x5710 | 52 | [srun_a_descriptor_pair_setup_5710](src/units/srun_a_descriptor_pair_setup_5710.asm) |
| main 68000 | SRUN_A.P +0x5BDA | 50 | [srun_a_input_state_tail_handler_5bda](src/units/srun_a_input_state_tail_handler_5bda.asm) |
| main 68000 | SRUN_A.P +0x5C26 | 34 | [srun_a_object_resource_queue_5c26](src/units/srun_a_object_resource_queue_5c26.asm) |
| main 68000 | SRUN_A.P +0x5C48 | 52 | [srun_a_pair_numeric_field_setup_5c48](src/units/srun_a_pair_numeric_field_setup_5c48.asm) |
| main 68000 | SRUN_A.P +0x5C7C | 50 | [srun_a_decimal_glyph_field_transfer_5c7c](src/units/srun_a_decimal_glyph_field_transfer_5c7c.asm) |
| main 68000 | SRUN_A.P +0x5CC8 | 50 | [srun_a_record_fields_5cc8](src/units/srun_a_record_fields_5cc8.asm) |
| main 68000 | SRUN_A.P +0x5DC6 | 46 | [srun_a_record_setup_5dc6](src/units/srun_a_record_setup_5dc6.asm) |
| main 68000 | SRUN_A.P +0x5EA0 | 96 | [srun_a_indexed_asset_transfer_continuation_5ea0](src/units/srun_a_indexed_asset_transfer_continuation_5ea0.asm) |
| main 68000 | SRUN_A.P +0x5F00 | 70 | [srun_a_continuation_transfer_handler_5f00](src/units/srun_a_continuation_transfer_handler_5f00.asm) |
| main 68000 | SRUN_A.P +0x5F56 | 56 | [srun_a_table_operand_5f56](src/units/srun_a_table_operand_5f56.asm) |
| main 68000 | SRUN_A.P +0x5FCE | 76 | [srun_a_record_publish_5fce](src/units/srun_a_record_publish_5fce.asm) |
| main 68000 | SRUN_A.P +0x607E | 42 | [srun_a_array_transform_607e](src/units/srun_a_array_transform_607e.asm) |
| main 68000 | SRUN_A.P +0x60A8 | 20 | [srun_a_pointer_handler_60a8](src/units/srun_a_pointer_handler_60a8.asm) |
| main 68000 | SRUN_A.P +0x60D4 | 48 | [srun_a_operand_flags_60d4](src/units/srun_a_operand_flags_60d4.asm) |
| main 68000 | SRUN_A.P +0x618C | 80 | [srun_a_paired_words_618c](src/units/srun_a_paired_words_618c.asm) |
| main 68000 | SRUN_A.P +0x6440 | 62 | [srun_a_signed_tile_pair_vdp_writer_6440](src/units/srun_a_signed_tile_pair_vdp_writer_6440.asm) |
| main 68000 | SRUN_A.P +0x7826 | 62 | [srun_a_local_handler_state_setup_7826](src/units/srun_a_local_handler_state_setup_7826.asm) |
| main 68000 | SRUN_A.P +0x70B8 | 66 | [srun_a_selection_panel_state_setup_70b8](src/units/srun_a_selection_panel_state_setup_70b8.asm) |
| main 68000 | SRUN_A.P +0x7D22 | 66 | [srun_a_selection_row_vdp_pattern_writer_7d22](src/units/srun_a_selection_row_vdp_pattern_writer_7d22.asm) |
| main 68000 | SRUN_A.P +0x0EB0 | 68 | [srun_a_record_byte_callback_setup_0eb0](src/units/srun_a_record_byte_callback_setup_0eb0.asm) |
| main 68000 | SRUN_A.P +0x5172 | 68 | [srun_a_record_callback_setup_5172](src/units/srun_a_record_callback_setup_5172.asm) |
| main 68000 | SRUN_A.P +0x7542 | 74 | [srun_a_indexed_vdp_tile_pair_writer_7542](src/units/srun_a_indexed_vdp_tile_pair_writer_7542.asm) |
| main 68000 | SRUN_A.P +0x7052 | 82 | [srun_a_three_byte_selector_state_handler_7052](src/units/srun_a_three_byte_selector_state_handler_7052.asm) |
| main 68000 | SRUN_A.P +0x7944 | 86 | [srun_a_selection_record_list_builder_7944](src/units/srun_a_selection_record_list_builder_7944.asm) |
| main 68000 | SRUN_A.P +0x6D76 | 90 | [srun_a_selection_list_populator_6d76](src/units/srun_a_selection_list_populator_6d76.asm) |
| main 68000 | SRUN_A.P +0x765A | 88 | [srun_a_selection_list_slot_transfer_765a](src/units/srun_a_selection_list_slot_transfer_765a.asm) |
| main 68000 | SRUN_A.P +0xA350 | 86 | [srun_a_script_service_wrapper_a350](src/units/srun_a_script_service_wrapper_a350.asm) |
| main 68000 | SRUN_A.P +0x65D2 | 74 | [srun_a_selection_value_check_65d2](src/units/srun_a_selection_value_check_65d2.asm) |
| main 68000 | SRUN_A.P +0x661C | 50 | [srun_a_state_value_advance_661c](src/units/srun_a_state_value_advance_661c.asm) |
| main 68000 | SRUN_A.P +0x6680 | 74 | [srun_a_compact_state_list_builder_6680](src/units/srun_a_compact_state_list_builder_6680.asm) |
| main 68000 | SRUN_A.P +0x66CA | 34 | [srun_a_display_helper_66ca](src/units/srun_a_display_helper_66ca.asm) |
| main 68000 | SRUN_A.P +0x70FA | 132 | [srun_a_selection_text_dispatcher_70fa](src/units/srun_a_selection_text_dispatcher_70fa.asm) |
| main 68000 | SRUN_A.P +0x717E | 30 | [srun_a_table_text_renderer_717e](src/units/srun_a_table_text_renderer_717e.asm) |
| main 68000 | SRUN_A.P +0x719C | 208 | [srun_a_panel_field_renderer_719c](src/units/srun_a_panel_field_renderer_719c.asm) |
| main 68000 | SRUN_A.P +0x7A2E | 154 | [srun_a_glyph_and_decimal_stager_7a2e](src/units/srun_a_glyph_and_decimal_stager_7a2e.asm) |
| main 68000 | SRUN_A.P +0x7AD8 | 344 | [srun_a_list_selection_callback_7ad8](src/units/srun_a_list_selection_callback_7ad8.asm) |
| main 68000 | SRUN_A.P +0x7C6C | 42 | [srun_a_compact_selection_index_resolver_7c6c](src/units/srun_a_compact_selection_index_resolver_7c6c.asm) |
| main 68000 | SRUN_A.P +0x7CA4 | 126 | [srun_a_selection_row_renderer_7ca4](src/units/srun_a_selection_row_renderer_7ca4.asm) |
| main 68000 | SRUN_A.P +0x7AC8 | 16 | [srun_a_digit_glyph_record_writer_7ac8](src/units/srun_a_digit_glyph_record_writer_7ac8.asm) |
| main 68000 | SRUN_A.P +0x7A14 | 26 | [srun_a_dispatch_state_initializer_7a14](src/units/srun_a_dispatch_state_initializer_7a14.asm) |
| main 68000 | SRUN_A.P +0x7D98 | 28 | [srun_a_global_value_compare_carry_7d98](src/units/srun_a_global_value_compare_carry_7d98.asm) |
| main 68000 | SRUN_A.P +0x0E3A | 46 | [srun_a_sentinel_gated_record_byte_dispatch_0e3a](src/units/srun_a_sentinel_gated_record_byte_dispatch_0e3a.asm) |
| main 68000 | SRUN_A.P +0xAE92 | 46 | [srun_a_script_text_page_copy_fill_ae92](src/units/srun_a_script_text_page_copy_fill_ae92.asm) |
| main 68000 | SRUN_A.P +0x701E | 52 | [srun_a_state_four_entry_map_carry_test_701e](src/units/srun_a_state_four_entry_map_carry_test_701e.asm) |
| main 68000 | SRUN_A.P +0x7E1E | 52 | [srun_a_decimal_digit_pair_vdp_writer_7e1e](src/units/srun_a_decimal_digit_pair_vdp_writer_7e1e.asm) |
| main 68000 | SRUN_A.P +0x73CA | 54 | [srun_a_two_row_vdp_pattern_run_writer_73ca](src/units/srun_a_two_row_vdp_pattern_run_writer_73ca.asm) |
| main 68000 | SRUN_A.P +0x7E62 | 58 | [srun_a_byte_indexed_vdp_tile_pair_writer_7e62](src/units/srun_a_byte_indexed_vdp_tile_pair_writer_7e62.asm) |
| main 68000 | SRUN_A.P +0x0E68 | 36 | [srun_a_indexed_eight_byte_record_copy_0e68](src/units/srun_a_indexed_eight_byte_record_copy_0e68.asm) |
| main 68000 | SRUN_A.P +0x0E8C | 36 | [srun_a_record_transfer_setup_0e8c](src/units/srun_a_record_transfer_setup_0e8c.asm) |
| main 68000 | SRUN_A.P +0x6D52 | 36 | [srun_a_derived_runtime_flag_6d52](src/units/srun_a_derived_runtime_flag_6d52.asm) |
| main 68000 | SRUN_A.P +0x799A | 36 | [srun_a_selection_record_value_loader_799a](src/units/srun_a_selection_record_value_loader_799a.asm) |
| main 68000 | SRUN_A.P +0x79BE | 42 | [srun_a_selected_state_byte_match_gate_79be](src/units/srun_a_selected_state_byte_match_gate_79be.asm) |
| main 68000 | SRUN_A.P +0x6826 | 44 | [srun_a_state_table_byte_index_lookup_6826](src/units/srun_a_state_table_byte_index_lookup_6826.asm) |
| main 68000 | SRUN_A.P +0x7DB4 | 14 | [srun_a_state_value_counter_adjustment_7db4](src/units/srun_a_state_value_counter_adjustment_7db4.asm) |
| main 68000 | SRUN_A.P +0x7EC8 | 94 | [srun_a_state_branch_7ec8](src/units/srun_a_state_branch_7ec8.asm) |
| main 68000 | SRUN_A.P +0x7F26 | 66 | [srun_a_record_mask_7f26](src/units/srun_a_record_mask_7f26.asm) |
| main 68000 | SRUN_A.P +0x7F68 | 48 | [srun_a_threshold_table_mark_7f68](src/units/srun_a_threshold_table_mark_7f68.asm) |
| main 68000 | SRUN_A.P +0x7F98 | 70 | [srun_a_entry_filter_7f98](src/units/srun_a_entry_filter_7f98.asm) |
| main 68000 | SRUN_A.P +0x8016 | 130 | [srun_a_record_setup_8016](src/units/srun_a_record_setup_8016.asm) |
| main 68000 | SRUN_A.P +0xA522 | 140 | [srun_a_active_asset_entry_builder_a522](src/units/srun_a_active_asset_entry_builder_a522.asm) |
| main 68000 | SRUN_A.P +0xA69E | 42 | [srun_a_selected_group_index_lookup_a69e](src/units/srun_a_selected_group_index_lookup_a69e.asm) |
| main 68000 | SRUN_A.P +0xA6E0 | 54 | [srun_a_state_table_index_lookup_a6e0](src/units/srun_a_state_table_index_lookup_a6e0.asm) |
| main 68000 | SRUN_A.P +0xA816 | 128 | [srun_a_overlay_state_field_transfer_a816](src/units/srun_a_overlay_state_field_transfer_a816.asm) |
| main 68000 | SRUN_A.P +0xA896 | 250 | [srun_a_state_pointer_resolver_a896](src/units/srun_a_state_pointer_resolver_a896.asm) |
| main 68000 | SRUN_A.P +0xAA0E | 90 | [srun_a_state_publish_aa0e](src/units/srun_a_state_publish_aa0e.asm) |
| main 68000 | SRUN_A.P +0xAC7E | 50 | [srun_a_state_object_setup_ac7e](src/units/srun_a_state_object_setup_ac7e.asm) |
| main 68000 | SRUN_A.P +0xAD04 | 38 | [srun_a_callback_continuation_advance_ad04](src/units/srun_a_callback_continuation_advance_ad04.asm) |
| main 68000 | SRUN_A.P +0xADBE | 188 | [srun_a_script_text_stream_handler_adbe](src/units/srun_a_script_text_stream_handler_adbe.asm) |
| main 68000 | SRUN_M.PRG +0x0220 | 184 | [srun_m_startup_init_0220](src/units/srun_m_startup_init_0220.asm) |
| main 68000 | SRUN_M.PRG +0x02D8 | 56 | [srun_m_overlay_state_service_initializer_2d8](src/units/srun_m_overlay_state_service_initializer_2d8.asm) |
| main 68000 | SRUN_M.PRG +0x0310 | 56 | [srun_m_ram_clear_0310](src/units/srun_m_ram_clear_0310.asm) |
| main 68000 | SRUN_M.PRG +0x0348 | 238 | [srun_m_startup_data_setup_0348](src/units/srun_m_startup_data_setup_0348.asm) |
| main 68000 | SRUN_M.PRG +0x0436 | 34 | [srun_m_startup_counters_0436](src/units/srun_m_startup_counters_0436.asm) |
| main 68000 | SRUN_M.PRG +0x0458 | 154 | [srun_m_startup_fields_0458](src/units/srun_m_startup_fields_0458.asm) |
| main 68000 | SRUN_M.PRG +0x36E4 | 58 | [srun_m_table_record_resource_initializer_36e4](src/units/srun_m_table_record_resource_initializer_36e4.asm) |
| main 68000 | SRUN_M.PRG +0x3B2C | 196 | [srun_m_state_grid_renderer_3b2c](src/units/srun_m_state_grid_renderer_3b2c.asm) |
| main 68000 | SRUN_M.PRG +0x3CF6 | 50 | [srun_m_table_record_field_writer_3cf6](src/units/srun_m_table_record_field_writer_3cf6.asm) |
| main 68000 | SRUN_M.PRG +0x3E74 | 86 | [srun_m_table_pointer_record_handler_3e74](src/units/srun_m_table_pointer_record_handler_3e74.asm) |
| main 68000 | SRUN_M.PRG +0x3EF6 | 134 | [srun_m_table_record_setup_3ef6](src/units/srun_m_table_record_setup_3ef6.asm) |
| main 68000 | SRUN_M.PRG +0x4038 | 86 | [srun_m_record_pair_setup_helper_4038](src/units/srun_m_record_pair_setup_helper_4038.asm) |
| main 68000 | SRUN_M.PRG +0x409C | 104 | [srun_m_table_record_mode_initializer_409c](src/units/srun_m_table_record_mode_initializer_409c.asm) |
| main 68000 | SRUN_M.PRG +0x41D6 | 154 | [srun_m_resource_sequence_callback_41d6](src/units/srun_m_resource_sequence_callback_41d6.asm) |
| main 68000 | SRUN_M.PRG +0x44C2 | 584 | [srun_m_sequence_callback_44c2](src/units/srun_m_sequence_callback_44c2.asm) |
| main 68000 | SRUN_M.PRG +0x470A | 90 | [srun_m_sequence_callback_step_470a](src/units/srun_m_sequence_callback_step_470a.asm) |
| main 68000 | SRUN_M.PRG +0x47C0 | 62 | [srun_m_table_record_initializer_47c0](src/units/srun_m_table_record_initializer_47c0.asm) |
| main 68000 | SRUN_M.PRG +0x4C90 | 86 | [srun_m_table_record_dispatch_4c90](src/units/srun_m_table_record_dispatch_4c90.asm) |
| main 68000 | SRUN_M.PRG +0x4D44 | 66 | [srun_m_table_record_value_initializer_4d44](src/units/srun_m_table_record_value_initializer_4d44.asm) |
| main 68000 | SRUN_M.PRG +0x4DD6 | 96 | [srun_m_selection_record_state_handler_4dd6](src/units/srun_m_selection_record_state_handler_4dd6.asm) |
| main 68000 | SRUN_M.PRG +0x50F4 | 62 | [srun_m_table_record_status_initializer_50f4](src/units/srun_m_table_record_status_initializer_50f4.asm) |
| sub 68000 | SRUN_S.PRG +0x08A6 | 20 | [srun_s_matrix_word_scale_08a6](src/units/srun_s_matrix_word_scale_08a6.asm) |
| sub 68000 | SRUN_S.PRG +0x14D0 | 84 | [srun_s_alternate_bitmap_row_expand_14d0](src/units/srun_s_alternate_bitmap_row_expand_14d0.asm) |
| sub 68000 | SRUN_S.PRG +0x00EE | 54 | [srun_s_flag_handshake_00ee](src/units/srun_s_flag_handshake_00ee.asm) |
| sub 68000 | SRUN_S.PRG +0x0124 | 66 | [srun_s_command_buffer_dispatch_0124](src/units/srun_s_command_buffer_dispatch_0124.asm) |
| sub 68000 | SRUN_S.PRG +0x0166 | 38 | [srun_s_sr_init_0166](src/units/srun_s_sr_init_0166.asm) |
| sub 68000 | SRUN_S.PRG +0x0216 | 34 | [srun_s_vector_install_0216](src/units/srun_s_vector_install_0216.asm) |
| sub 68000 | SRUN_S.PRG +0x0274 | 28 | [srun_s_shared_counter_ack_0274](src/units/srun_s_shared_counter_ack_0274.asm) |
| sub 68000 | SRUN_S.PRG +0x0314 | 114 | [srun_s_table_init_0314](src/units/srun_s_table_init_0314.asm) |
| sub 68000 | SRUN_S.PRG +0x04C8 | 60 | [srun_s_buffer_descriptor_pair_append_04c8](src/units/srun_s_buffer_descriptor_pair_append_04c8.asm) |
| sub 68000 | SRUN_S.PRG +0x0504 | 54 | [srun_s_buffer_descriptor_append_0504](src/units/srun_s_buffer_descriptor_append_0504.asm) |
| sub 68000 | SRUN_S.PRG +0x0618 | 242 | [srun_s_display_mode_builder_0618](src/units/srun_s_display_mode_builder_0618.asm) |
| sub 68000 | SRUN_S.PRG +0x07CA | 140 | [srun_s_matrix_record_builder_07ca](src/units/srun_s_matrix_record_builder_07ca.asm) |
| sub 68000 | SRUN_S.PRG +0x0A5A | 24 | [srun_s_table_result_pair_handler_0a5a](src/units/srun_s_table_result_pair_handler_0a5a.asm) |
| sub 68000 | SRUN_S.PRG +0x0A96 | 38 | [srun_s_table_status_handler_0a96](src/units/srun_s_table_status_handler_0a96.asm) |
| sub 68000 | SRUN_S.PRG +0x0AD6 | 98 | [srun_s_table_status_sequence_0ad6](src/units/srun_s_table_status_sequence_0ad6.asm) |
| sub 68000 | SRUN_S.PRG +0x123C | 150 | [srun_s_startup_token_parser_123c](src/units/srun_s_startup_token_parser_123c.asm) |
| sub 68000 | SRUN_S.PRG +0x12D2 | 212 | [srun_s_record_expand_12d2](src/units/srun_s_record_expand_12d2.asm) |
| sub 68000 | SRUN_S.PRG +0x13A6 | 74 | [srun_s_tile_expand_13a6](src/units/srun_s_tile_expand_13a6.asm) |
| sub 68000 | SRUN_S.PRG +0x13F0 | 224 | [srun_s_alternate_record_expand_13f0](src/units/srun_s_alternate_record_expand_13f0.asm) |
| sub 68000 | SRUN_S.PRG +0x153C | 90 | [srun_s_status_record_handler_153c](src/units/srun_s_status_record_handler_153c.asm) |
| sub 68000 | SRUN_S.PRG +0x15FE | 128 | [srun_s_startup_data_process_15fe](src/units/srun_s_startup_data_process_15fe.asm) |
| sub 68000 | SRUN_S.PRG +0x167E | 232 | [srun_s_record_payload_expand_167e](src/units/srun_s_record_payload_expand_167e.asm) |
| main 68000 | SRUN_X.P +0x01A6 | 30 | [srun_x_startup_gate_01a6](src/units/srun_x_startup_gate_01a6.asm) |
| main 68000 | SRUN_X.P +0x01D8 | 186 | [srun_x_session_init_01d8](src/units/srun_x_session_init_01d8.asm) |
| main 68000 | SRUN_X.P +0x0298 | 106 | [srun_x_startup_command_setup_0298](src/units/srun_x_startup_command_setup_0298.asm) |
| main 68000 | SRUN_X.P +0x048E | 84 | [srun_x_vblank_vdp_state_update_048e](src/units/srun_x_vblank_vdp_state_update_048e.asm) |
| main 68000 | SRUN_X.P +0x1A8A | 62 | [srun_x_mailbox_script_command_1a8a](src/units/srun_x_mailbox_script_command_1a8a.asm) |
| main 68000 | SRUN_X.P +0x1F1E | 130 | [srun_x_script_record_handler_1f1e](src/units/srun_x_script_record_handler_1f1e.asm) |
| main 68000 | SRUN_X.P +0x3494 | 86 | [srun_x_state_stream_task_setup_3494](src/units/srun_x_state_stream_task_setup_3494.asm) |
| main 68000 | SRUN_X.P +0x34FA | 50 | [srun_x_state_callback_enqueue_34fa](src/units/srun_x_state_callback_enqueue_34fa.asm) |
| main 68000 | SRUN_X.P +0x3628 | 294 | [srun_x_state_stream_transfer_handler_3628](src/units/srun_x_state_stream_transfer_handler_3628.asm) |
| main 68000 | SRUN_X.P +0x376C | 32 | [srun_x_script_transition_dispatch_376c](src/units/srun_x_script_transition_dispatch_376c.asm) |
| main 68000 | SRUN_X.P +0x378C | 68 | [srun_x_script_queue_record_378c](src/units/srun_x_script_queue_record_378c.asm) |
| main 68000 | SRUN_X.P +0x3830 | 54 | [srun_x_state_table_record_load_3830](src/units/srun_x_state_table_record_load_3830.asm) |
| main 68000 | SRUN_X.P +0x3866 | 28 | [srun_x_selected_record_dispatch_3866](src/units/srun_x_selected_record_dispatch_3866.asm) |
| main 68000 | SRUN_X.P +0x38FE | 58 | [srun_x_state_random_callback_gate_38fe](src/units/srun_x_state_random_callback_gate_38fe.asm) |
| main 68000 | SRUN_X.P +0x39AA | 144 | [srun_x_scene_snapshot_dispatch_39aa](src/units/srun_x_scene_snapshot_dispatch_39aa.asm) |
| main 68000 | SRUN_X.P +0x3A6E | 94 | [srun_x_scene_record_transfer_modes_3a6e](src/units/srun_x_scene_record_transfer_modes_3a6e.asm) |
| main 68000 | SRUN_X.P +0x3BFA | 70 | [srun_x_scene_buffer_record_transfer_3bfa](src/units/srun_x_scene_buffer_record_transfer_3bfa.asm) |
| main 68000 | SRUN_X.P +0x3F76 | 126 | [srun_x_script_transfer_queue_setup_3f76](src/units/srun_x_script_transfer_queue_setup_3f76.asm) |
| main 68000 | SRUN_A.P +0x564A | 20 | [srun_a_word_ram_pair_mirror_564a](src/units/srun_a_word_ram_pair_mirror_564a.asm) |
| main 68000 | SRUN_A.P +0x5CAE | 26 | [srun_a_word_ram_glyph_stride_transfer_5cae](src/units/srun_a_word_ram_glyph_stride_transfer_5cae.asm) |

`SRUN_S.PRG` is the Sub-CPU 68000 program at Sub Program-RAM base `$010000` (headerless PRG), not `$000000`: a bounded GX trace observed the exact 16 KiB image at `$010000` after the core's 16-bit word swap and entered there at frame 892. The image accesses Sub-CPU gate-array registers `$FF8000-$FF81FF` and Program-RAM routines `$5F10/$5F22/$5F3A`, and has no main-CPU relocation header. The other enrolled modules are main 68000 at `$00FF0000`; they access `$A1200E` and carry the copy header. The same trace reached `$010314` at frame 1091 and `$0112D2` at frame 18895; the `$0113A6` cold-path tile expander was not reached and remains runtime-unobserved. Low-base `$000314`/`$0013A6` hits are bootstrap code, not SRUN_S.

The [2026-11-27 ledger](docs/pre-park-2026-11-27.md) records the attempts, the `$010000` mapping correction and the bounded trace. The [function inventory](reference/function_queue.json) lists additional discovered entries; ownership and coverage are reviewed separately.

## Project documents â€” all tracked Markdown files

| File | What it holds | Read when | Update when |
|---|---|---|---|
| [AGENTS.md](AGENTS.md) | Session entry point, hard rules, canonical/shared paths, startup order, queue loop, and supported commands. | At the start of every session and before any action whose path, gate, or preservation rule is unclear. | A hard rule, path, command, or required session procedure changes; keep this separate from the live checkpoint. |
| [agent.md](agent.md) | This central index, live match checkpoint, maintained-source list, and links to procedures and records. | Immediately after AGENTS.md and whenever resuming the project. | Every accepted match, document/procedure addition, or checkpoint; remove superseded live counts and next actions while preserving history in ledgers. |
| [README.md](README.md) | Human overview, setup and quickstart, verified project state, and command entry points. | First-time setup or when the project entry point changes. | Setup, supported launch commands, or high-level verified state changes; remove obsolete quickstart steps. |
| [docs/definitions.md](docs/definitions.md) | Authoritative match outcomes, worker authorization, budgets, park counts, queue ranking, dedup rules, checkpoint cadence, and decision history. | Before every new matching claim, retry, or interpretation of a queue result. | A user-directed rule, approved revision, or explicitly adopted assumption changes; retain dated decision history. |
| [docs/HANDOFF.md](docs/HANDOFF.md) | Current checkpoint, exact next three tasks, fixed paths, discovery state, and active constraints. | Before selecting the next function or handing work across sessions. | Every match, five substantive reviews, queue/candidate change, or material blocker/path change; replace superseded priorities and figures. |
| [docs/PROGRESS.md](docs/PROGRESS.md) | The current three-line State/Evidence/Next checkpoint. | When resuming or checking the most recent verified result. | After every match, five substantive reviews, or material correction; replace the three lines instead of accumulating stale checkpoint summaries. |
| [docs/STATUS.md](docs/STATUS.md) | Current VERIFIED versus OPEN/PLANNED counts, gates, ownership/vendor boundaries, and runtime status. | Before reporting a count, gate, provenance result, or project completion status. | On every match or gate/provenance change; remove superseded current claims and keep historical results in dated records. |
| [docs/WORKFLOW.md](docs/WORKFLOW.md) | Hard gates and the end-to-end source, build, reinsertion, receipt, backup, and runtime process. | Before authoring/building, running gates, committing, bundling, or making a runtime claim; always read section 0. | A verified workflow stage, command, or acceptance rule changes; keep byte proof separate from runtime proof. |
| [docs/DISCOVERY.md](docs/DISCOVERY.md) | Pointer-table scans, indexed JMP/JSR limits, code-gap heuristics, body-range enrollment exclusion, ranking and discovery limitations. | Before changing discovery/enrollment, reviewing indirect/gap candidates or interpreting candidate counts. | Algorithm, thresholds, corpus results or limitations change; update counts only from a passing discovery check. |
| [docs/FUNCTION_CENSUS.md](docs/FUNCTION_CENSUS.md) | Function-instance/body/authored-denominator definitions, staged plan, checked steps, exit criteria, and current machine evidence. | Whenever discussing total-function denominator, coverage percentage, Ghidra reports, or census tools. | Complete a checkbox only after its stated evidence passes; refresh counts after catalog/manifest changes and keep the authored denominator OPEN until exit criteria pass. |
| [docs/FLAG_EVIDENCE.md](docs/FLAG_EVIDENCE.md) | Verified assembler/compiler flags, fixtures, emitted-byte effects, and rejected options. | Before changing build flags or diagnosing a byte mismatch affected by encoding. | A bounded flag experiment changes the selected flags or their verified behavior. |
| [docs/LAYOUT.md](docs/LAYOUT.md) | Disc geometry, file offsets, load bases, component ranges, and runtime mapping evidence. | Before translating file offsets to addresses or changing extraction/reinsertion spans. | A new verified offset, extent, load map, or component boundary is established or corrected. |
| [docs/LINKER.md](docs/LINKER.md) | Linker selection/status, relocation constraints, and reinsertion layout. | Before introducing or changing a linker or link layout. | A linker, relocation behavior, or reinsertion constraint becomes verified; retain the current no-linker status until changed. |
| [docs/MATCHING.md](docs/MATCHING.md) | Comparison order, exact-match rules, and per-function boundary, ownership, uniqueness, source, and gate evidence. | Before changing matching behavior or reviewing a prior functionâ€™s evidence. | Append a durable entry for each accepted match or material comparison result; correct only with explicit dated evidence. |
| [docs/PERMUTER.md](docs/PERMUTER.md) | Permuter installation/configuration status and limits if permutation work is considered. | Before proposing or using a compiler/permuter search. | Only when a justified, pinned and bounded permuter experiment is introduced or its verified result changes. |
| [docs/PLAN.md](docs/PLAN.md) | Milestone scope, accepted decisions, and staged acceptance gates. | When prioritizing project-wide work or proposing a scope/gate change. | Scope or an accepted decision changes, or a milestone gate becomes verified; distinguish static and runtime gates. |
| [docs/PRAGMAS.md](docs/PRAGMAS.md) | Assembly/compiler exceptions and exact encoding rationale. | Before using an exceptional directive, pragma, or forced encoding. | A new exception is verified; record exact range, necessity, readable alternatives, and byte proof. |
| [docs/REFERENCE.md](docs/REFERENCE.md) | Canonical ISO/WAV/CUE and BIOS fingerprints plus authoritative address terminology. | Before baseline, identity, inventory, or byte-comparison work. | A reference input is verified/corrected or a primary source changes an interpretation. |
| [docs/STUCK.md](docs/STUCK.md) | Unresolved provenance, ownership, and other blockers with required evidence and next safe action. | Before revisiting a blocked item or investigating vendor/shared ownership. | Add or revise an issue when evidence changes; remove resolved issues from the live list while retaining the resolution in the ledger. |
| [docs/TOOLCHAIN.md](docs/TOOLCHAIN.md) | Pinned tools, versions, hashes, licenses, invocations, and runtime setup. | Before installing/updating tools or reproducing a build/runtime qualification. | Tool/package/config/version/hash/license or qualified invocation changes; retain verification evidence. |
| [docs/pre-park-2026-11-26.md](docs/pre-park-2026-11-26.md) | Initial matching ledger, baseline, decisions, and attempts for 2026-11-26. | Before any retry or park-count reconstruction that includes this date. | Append a dated correction only if historical evidence requires it; never delete attempts. |
| [docs/pre-park-2026-11-27.md](docs/pre-park-2026-11-27.md) | 2026-11-27 attempts, recovery, outcomes, and Sub-CPU mapping correction. | Before reviewing a function/park from this date or relying on its mapping evidence. | Append a correction only when new evidence changes the historical interpretation; never delete attempts. |
| [docs/pre-park-2026-11-28.md](docs/pre-park-2026-11-28.md) | 2026-11-28 attempts, model-ladder decisions, and retry evidence. | Before retrying a function or calculating parks involving this date. | Append authorized corrections or missing attempt events; preserve original records. |
| [docs/pre-park-2026-11-29.md](docs/pre-park-2026-11-29.md) | 2026-11-29 attempts, escalation transitions, dedup batches, and outcomes. | Before retrying a function or reconstructing its park/dedup history. | Append authorized corrections or omitted events; do not rewrite the historical sequence. |
| [docs/pre-park-2026-11-30.md](docs/pre-park-2026-11-30.md) | 2026-11-30 attempts, candidate evidence, outcomes, checkpoints, and retry hypotheses. | Before retry/park reconstruction involving that date; also read prior ledgers. | Append START/CLOSE/correction evidence after each attempt; never overwrite prior lines. |
| [docs/pre-park-2026-12-01.md](docs/pre-park-2026-12-01.md) | 2026-12-01 attempts, candidate evidence, outcomes, and retry hypotheses. | Before every selection or retry; read the entire current-day ledger plus prior dates. | Append START/CLOSE/correction evidence after each attempt; never overwrite prior lines. |

## Dated attempt logs

Read all existing ledgers before selecting a function or retrying a parked identity so prior hypotheses and parks are reconstructed. Append each substantive START and outcome to the current dateâ€™s ledger. If correcting a record, append a correction that cites the original; preserve the original text. Add a dated-ledger row above whenever a new daily file is created.

## Shared matching records, procedures, and generated evidence

| Record or procedure | What it holds | Read when | Update when |
|---|---|---|---|
| [reference/manifest.json](reference/manifest.json) | Canonical input metadata and enrolled exact byte ranges/source units. | Before building, gating, or checking a function identity/range. | Enroll only after source reproduces exact canonical bytes and the static whole-disc gate passes; never change canonical input hashes casually. |
| [reference/inventory.json](reference/inventory.json) | Hash-bound executable-bearing comparison corpus and file identities. | Before uniqueness, table discovery, or corpus-wide claims. | Regenerate only after an inventory change and verify all 46 executable-bearing inputs. |
| [reference/function_queue.json](reference/function_queue.json) | Generated direct-call, indirect-table, and code-gap candidates plus discovery metadata; it is not a denominator. | Before `queue next`, candidate review, or investigating root evidence. | Regenerate after enrollment/discovery inputs change; run `build_function_queue --check` and `queue_discovery --check`. |
| [reference/function_census.json](reference/function_census.json) | Reproducible machine-census counts, exact-body groups, and explicit unresolved denominator status. | For census totals and before discussing coverage denominators. | Regenerate/check after Ghidra catalog or manifest changes; never promote its Ghidra count to a game-function total without reconciliation. |
| [2026-12-01 census reconciliation audit](reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.json) and [recipe](reference/static-checkpoints/function-census-reconciliation-2026-12-01/audit.py) | Hash-bound body grouping, actual byte coverage, call/pointer evidence and source-entry differences at 176 authored matches. | Before interpreting a total-function estimate or reviewing the census worklist. | Preserve this snapshot; create a new dated audit when its inputs change. No ownership or denominator is inferred automatically. |
| [reference/ghidra_function_discovery.json](reference/ghidra_function_discovery.json) | Hash-bound per-file Ghidra function spans, exact body ranges, XREF/caller data, and dispatch metadata. | When checking function boundaries, caller roots, or XREFs. | Re-import only after a new bounded headless run; preserve source hashes and schema. |
| [reference/ghidra_vendor_comparison.json](reference/ghidra_vendor_comparison.json) | Comparison-only Ghidra maps for suspected vendor modules against game functions. | When evaluating possible vendor/shared provenance. | Add only new comparative evidence; keep vendor modules out of candidate generation and preserve their bytes. |
| [reference/static-checkpoints/](reference/static-checkpoints/) and [reference/receipts/](reference/receipts/) | Immutable revision-bound gate, component, and runtime evidence. | Before citing a prior gate or runtime result. | Follow WORKFLOW.md after a verified checkpoint; create a new dated/revision-bound set and preserve old evidence. |
| [tools/baseline.py](tools/baseline.py) | Reference verification, extraction, source build, reinsertion, and static/runtime gates. | Before any baseline, build, or gate command. | Change only with workflow changes; preserve canonical dump protection and gate semantics. |
| [tools/build_function_queue.py](tools/build_function_queue.py) | Direct-CFG/discovery inventory plus ignored mtime/SHA-256 cache for 46 executable inputs and additive manifest coverage. | Before queue regeneration, incremental reuse, or debugging count changes. | Change indexing/cache rules deliberately; run a full rebuild, incremental no-op timing check, `--check`, and queue tests. |
| [tools/queue.py](tools/queue.py) | Tier-ranked selection and claim/release/close transitions in the authoritative queue. | Before every queue transition and to inspect the top candidate. | Change when claim, recovery, ranking, dedup, or park-count behavior changes; run the focused queue tests. |
| [tools/queue_priority.py](tools/queue_priority.py) | Complete-CFG exact-byte/signature uniqueness tiers across the verified corpus. | When reviewing why a candidate ranks Tier 1/2/3. | Change only with approved ranking semantics; rerun the queue checks and tests. |
| [tools/queue_dedupe.py](tools/queue_dedupe.py) | Reconciliation and exact CFG-bounded aliases using direct PARTIAL/BLOCKED anchors. | Before any dedup preview/apply and when validating closed alias evidence. | Change when anchor, extent, or journal rules change; never seed batch skips from MATCH or DEDUP_SKIPPED. |
| [tools/queue_discovery.py](tools/queue_discovery.py) and [tests/test_queue_discovery.py](tests/test_queue_discovery.py) | Pointer-table and indexed-dispatch discovery; Discovery v6 gaps require 3+ clean instructions ending RTS/RTE/JMP, explicit XREF/table-root support, and no Ghidra-body overlap. | Before scanning or interpreting indirect/code-gap candidates. | Change discovery rules/limits; regenerate, pass `queue_discovery --check`, and run focused tests. |
| [tools/sync_workspaces.py](tools/sync_workspaces.py) and [tests/test_sync_workspaces.py](tests/test_sync_workspaces.py) | Atomic allowlisted sync for `src/`, `docs/`, the root project index, and three reference inventories; excludes queue state/journal and Git metadata. | Before copying canonical source, inventories, and docs to the shared workspace. | Change managed paths or copy rules; run focused tests, sync, and `--check` without pruning unrelated files. |
| [tests/test_build_function_queue_incremental.py](tests/test_build_function_queue_incremental.py) | Incremental cache hits, additive manifest coverage, and invalidation behavior. | Before changing queue-cache behavior or investigating timing. | Extend for each cache transition; run under `doctor --full`. |
| [tools/ghidra_discover.py](tools/ghidra_discover.py) and [tools/ghidra/ExportFunctionMetadata.java](tools/ghidra/ExportFunctionMetadata.java) | Bounded headless Ghidra analysis and schema-versioned function/XREF/body-range exports. | Before refreshing function metadata or checking an exported body/root. | Change when schemas, address mapping, analysis bounds, or export fields change; regenerate reports and verify hashes. |
| [tools/function_census.py](tools/function_census.py) | Strict M68000 validation, exact-body grouping, and census report generation/checking. | Before regenerating or interpreting census totals. | Change with census definitions/logic; run `function_census --check` and focused tests. |
| [tools/verify_receipts.py](tools/verify_receipts.py) | Checks committed receipt claims against Git history, manifest, and source. | Before publishing or reviewing a historical evidence bundle. | Change only for a receipt schema/verification change while retaining historical compatibility. |
| [tests/test_queue_pipeline.py](tests/test_queue_pipeline.py), [tests/test_queue.py](tests/test_queue.py), [tests/test_ghidra_discover.py](tests/test_ghidra_discover.py), and [tests/test_verify_receipts.py](tests/test_verify_receipts.py) | Focused coverage for queue ranking/claims, Ghidra imports, and receipt validation. | Before changing the tested behavior and when diagnosing a failure. | Extend with each relevant behavior/schema change; run `doctor --full` before a verified checkpoint. |
| [config/function_queue_attempts.jsonl](config/function_queue_attempts.jsonl) and [config/function_queue_state.json](config/function_queue_state.json) | Shared authoritative attempt events and current claim/closure state. | Before selecting, retrying, closing, or reconciling any function. | Use queue commands in the shared checkout; preserve append-only events and synchronize verified state to the canonical checkout. |
| Parent workspace [`_backups/`](../_backups/) | Append-only verified full-history Git bundles. | Before transfer/recovery or confirming a checkpoint is backed up. | After a coherent verified commit, create a new unique bundle and verify it contains the commit; never delete or overwrite a bundle. |
