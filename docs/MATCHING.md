# Matching notes

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

1. The canonical target is the supplied file set, not a hypothetical normalized disc. Preserve the 450 zero sectors after the ISO9660-declared volume.
2. Compare the rebuilt pilot component first, then its exact reinserted location, then the entire 190,429,184-byte ISO.
3. The pilot contains interleaved code and tables. Preserve the reviewed span map in `reference/manifest.json`; never linear-disassemble its data tables as code.

For enrollment decisions, compare complete instruction sequences from reviewed function boundaries and record exact-byte and mnemonic/size evidence separately. The queue-ranking discovery scan is broader: it checks every even byte offset across all 46 inventory-verified executable-bearing files and records only Capstone mnemonics and instruction sizes, without operands or reconstructed assembly. That scan can count data as a false template occurrence, so it is a conservative priority screen, not proof of code ownership. Boundary review remains required.

## 2026-11-29 uniqueness sweep

All 16 post-pilot authored ranges were rechecked against the 46 hash-verified executable-bearing files, including the two suspected-vendor modules in comparison-only mode. Each complete exact byte slice occurred once, and each complete aligned mnemonic/size sequence occurred once in the conservative even-offset index. This supports the uniqueness criterion used for those 16 enrollments; it does not establish that every unclassified range is game-authored or identify a vendor boundary. Suspected vendor and shared-template bytes remain preserved and are not reconstructed.

The maintained source at `src/pilot/srun_a_controller.asm` produces exactly 734 bytes: 620 wholly decoded instruction bytes and 114 labeled data bytes. `python -m tools.baseline build-pilot` checks the pinned assembler and layout first, then separately compares the output with the canonical ISO slice and reports the first differing file offset and bytes on failure.

`python -m tools.baseline gate --static` fresh-builds that source and every enrolled `assembly_units` range, replaces only those disc bytes, copies the three companion files unchanged, and verifies the complete inventory/layout plus every non-target ISO byte. With pilot plus sixteen units the authored coverage is 2,382 bytes, 190,426,802 non-target ISO bytes remain verified, and the resulting ISO SHA-256 is still the canonical `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2` (receipt `757e4445ca919f3c714801e48fb94e0dfb11794d1b09d27bde53609391fd6e16`). This is static proof; the separate bounded Sub-CPU trace below covers the SRUN_S entry and two hot routines, not every later unit.

`SRUN_M.PRG +0x0310` [0x310,0x348) was accepted because both its 56 exact bytes and its complete 16-instruction mnemonic/size sequence occur only there among the 44 game-candidate files. It zeroes `$00FFBD00` (0x300 words), `$00FFC300` (0x680 words), and `$00200000` (0x20 longwords), then returns; the matched startup initializer calls it at `+0x23C`. Exact bytes alone are not sufficient for enrollment: several SRUN_A.P table handlers are exact-unique but their instruction sequences recur in the COM overlays and are parked.

`SRUN_M.PRG +0x0436` [0x436,0x458) was accepted on the same test: 34 exact bytes and a complete five-instruction mnemonic/size sequence unique among the 44 game-candidate files. It writes a long 10000 and word values 3 and 1 at `$00FFBD28`, `$00FFBD2C`, and `$00FFBD2E`, clears `$00FFBD22`, and returns. The adjacent call sites at `+0x52` and `+0x56` establish the entry and the next boundary at `+0x458`; the values' meanings remain unverified.

`SRUN_M.PRG +0x0220` [0x220,0x2D8) was accepted after a boundary correction: the queue's linear extent stopped at the first `rts` at `+0x276`, but the `beq.w` at `+0x228` reaches a second path at `+0x278` ending at `+0x2D6`. The reviewed 184-byte extent has 38 instructions, exact bytes unique among the 44 game-candidate files, and a complete sequence unique on the same test. The `$00FFCE6C` guard selects the normal or already-initialized path; both store `$0673` before returning.

`SRUN_M.PRG +0x0458` [0x458,0x4F2) was accepted after a second boundary correction: the queue's 208-byte linear extent ran past the `bra.w` at `+0x4EE` into a separate routine at `+0x4F2`. The reviewed 154-byte extent has 21 instructions, exact bytes unique among the 44 game-candidate files, and a complete sequence unique on the same test. It initializes display/flag fields, clears two long counters, sets timing fields, and tail-jumps to `$FF1C7E`.

`SRUN_S.PRG +0x18C` [0x18C,0x19E) was not enrolled. Its 18 exact bytes are unique, but its entire five-instruction clear-loop sequence recurs at `SRUN_M.PRG +0x27E`, `+0x310` and `+0x322`; exact bytes alone do not establish ownership of that shared template. `SRUN_S.PRG +0x0216` [0x216,0x238) was accepted on the same test: 34 exact bytes and a complete five-instruction sequence unique among the 44 game-candidate files. It saves two vector slots and installs the handlers at `$00010238` and `$00010248`.

`SRUN_S.PRG +0x0166` [0x166,0x18C) was accepted on the same test: 38 exact bytes and a complete ten-instruction sequence unique among the 44 game-candidate files. It runs the vector install and clear routine under SR `$2200`, drops to SR `$2000`, calls `+0x314` and `+0x29C`, then calls absolute-short `$005F3A` with D0=5 and A0=`$00200004`.

`SRUN_S.PRG +0x0314` [0x314,0x386) was accepted on the same test: 114 exact bytes and a complete 23-instruction sequence unique among the 44 game-candidate files. It patches a JMP opcode and the caller-supplied A1 at `$00005F82`/`$00005F84`, sets bits 1 and 3 of `$00FF8033`, calls `$0005D00C` and `$0005D000`, then writes four 16-byte records to `$00014106`.

`SRUN_S.PRG +0x12D2` [0x12D2,0x13A6) was accepted after the boundary review: the queue's 184-byte extent ended at the cold-path branch target `+0x138A`, but that path returns at `+0x13A4` before the separate `+0x13A6` expander. The reviewed 212-byte extent has 55 instructions, exact bytes unique among the 44 game-candidate files, and a complete sequence unique on the same test. It indexes 28-byte records at `$00054000` for D0 in `[$8000,$9A00)` and expands them into two 16-longword planes; the out-of-range path calls `+0x13A6` twice.

`SRUN_S.PRG +0x13A6` [0x13A6,0x13F0) was accepted on the same test: 74 exact bytes and a complete 21-instruction sequence unique among the 44 game-candidate files. It indexes 16-byte records at `$0005C000` and expands each source byte into eight four-bit pixels, writing 16 longwords at A3; the nibble sources are `$000111A0`, `$0001119E` and `$000111A2`.

`SRUN_X.P +0x1A6` [0x1A6,0x1C4) was accepted on the same test: 30 exact bytes and a complete seven-instruction sequence unique among the 44 game-candidate files. The startup path calls it at `$FF0030`; it raises the interrupt mask, publishes `$FF` at `$FFC3D2`, calls `$FF290E` and `$FF4406`, then restores the incoming mask. The adjacent `+0x1C4` is not enrolled: its 20-byte Word-RAM clear and complete six-instruction sequence recur in COM_10..COM_74, `SRUN_A.P+0x4A7C`, `SRUN_M.PRG+0x334/+0x608A` and `SRUN_X.P+0x31EE`.

`SRUN_X.P +0x1D8` [0x1D8,0x292) was accepted on the same test: 186 exact bytes and a complete 33-instruction sequence unique among the 44 game-candidate files. The startup path calls it at `$FF003C`; it clears state fields, calls the shared Word-RAM clear, programs the Word-RAM window twice from `$FF0292`, copies eight longwords to `$FFCE82`, updates the script cursor, calls `$FF22EE` and `$FF0298`, and adjusts two status bytes.

The bounded Sub-CPU trace corrects the SRUN_S mapping to Program-RAM `$010000`: Genesis Plus GX word-swaps the 16 KiB image, and swapping the captured bytes reproduces canonical SHA-256 `7945b536b80cb567edea9199962069703a3791449385c2d610cf5b51745f86fc`. The normal run entered `$010000` at frame 892, `$010314` at 1091 and `$0112D2` at 18895; it did not reach `$0113A6`. The low-base `$000000/$000314/$0013A6` hits are bootstrap code, not SRUN_S. `python -m tools.trace_subcpu_gx --max-frames 40000` reproduces this partial result; `--require-all` fails when the cold path is absent.
4. Vendor modules and embedded vendor ranges remain original bytes. Exactness does not authorize recreating them.
5. `DUM_00.D` and `NOT_01.D`–`NOT_07.D` carry level-1 LHA `-lh5-` signatures. Preserve them without asset decoding; a prior bounded walk of `DUM_00.D` found 925 members through byte 7,451,234 and a zero marker, but trailing bytes remain uninterpreted.

The local full gate fresh-builds the pinned Genesis Plus GX source, runs a bounded natural input schedule, and compares the captured 48,384-byte loaded overlay against the current rebuilt ISO and the pilot against freshly assembled bytes. Its filtered execution-hook records must include the pilot entry, and every captured opcode word must match the authored pilot. The full gate was verified for the checkpoint.

Bounded comparison `python -m tools.audit_pilot_boundary` checks the 46 inventoried executable candidates directly against canonical ISO extents, tests 241 32-byte windows within the mapped pilot code, and reports exact matches for the excluded 36-byte helper. It requires the ignored targeted runtime artifacts in `build/scratch/vendor-audit/`; its receipt binds that filtered capture, it is diagnostic evidence and does not replace the full static or runtime gate.

`python -m tools.compare_vendor_bios` compares all byte-aligned 24-byte windows of the shared helper and the two suspected modules against the locally validated Japanese BIOS. It records maximal exact runs, counts any excluded low-complexity seeds, and does not infer supplier identity from short numerical coincidences.

The cross-title note-value check `python -m tools.compare_afterburner_table` compares a hash-validated transcription from an independently reported After Burner table with all canonical executable-candidate extents. It tests both byte orders of the 72 nonzero values and selected complete table forms; it requires a previously captured ignored page or `--fetch`. A word-value match is not a byte-identical code or supplier match.

The bounded `python -m tools.compare_robo_aleste --track <user-owned-raw-track-1>` comparison validates the known raw track, strips Mode 1 sector framing, and searches all offsets for 24-byte seeds in the two suspected modules and the adjacent helper. It records exact maximal runs and separately verifies two fully decoded 68000 samples; this cross-title result does not authorize reconstructing those modules or assigning their supplier.

`python -m tools.compare_shining_force_cd --track <user-owned-raw-track-1>` applies the same 24-byte sound-module and helper scan to a hash-identified Shining Force CD data track. Its negative result covers that track and threshold only; it does not establish code exclusivity, absence in other tracks, or supplier identity.

`python -m tools.compare_final_fight_cd --track <user-owned-raw-track-1>` applies the bounded 24-byte scan to a hash-identified Final Fight CD data track. The only match is a short descending numeric sequence in `MSCDM.BIN`; it does not establish code reuse or supplier identity.

`python -m tools.compare_afterburner3 --track <user-owned-raw-track-1>` uses the same bounded 24-byte scanner on an independently hash-identified After Burner III data track. No exact match was found; this does not establish exclusivity or code supplier. The target is distinct from the separate After Burner note-table transcription.

`python -m tools.map_shared_sound_interface --track <user-owned-raw-track-1>` verifies an exact 168-byte MSCDM/Robo routine and its corresponding static BSR call sites, then checks all decoded branch destinations and bounded operand forms. It does not claim runtime execution, whole-driver identity, or supplier provenance.

New units enter through `assembly_units` in the reference manifest. Each entry binds the source file, canonical file/LBA and range, and expected byte digest. The full gate assembles the pilot and enrolled units and inserts all of them before comparison. Review other executables for relocated copies before making an ownership claim.

A bounded identity scan is part of each enrollment review. `SRUN_A.P+0x034A` was accepted because both its 198 exact bytes and its complete 34-instruction mnemonic/size sequence occur nowhere else among the 44 game-candidate files. `SRUN_A.P+0x1E78` was withheld despite a locally exact 94-byte copy: the same 16-instruction transition template recurs in 32 COM overlays and `SRUN_M.PRG`, differing only in branch and call displacements. Its draft source and withheld proposal are preserved under ignored `build/scratch/preserved/`.
