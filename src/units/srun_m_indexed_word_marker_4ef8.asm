; Shadowrun Sega CD -- SRUN_M.PRG indexed word marker at +0x4EF8
;
; Canonical [0x4EF8,0x4F0A), 18 bytes / four M68000 instructions.
; Use the word at A0+$0A as an indexed offset into $FFC8D0 and write $0EEE.
; No buffer, color or resource semantics are assumed from that constant.
;
; Direct BSRs +0x4E7A/+0x4EB2 occur in the two local input-bit paths.
; After this helper, both update selector $FFCF4C (with record byte A0+$2C
; choosing a bounded step or a toggle), then +0x4EE6 computes twice
; (15 - selector) and stores the next offset at A0+$0A. This local input,
; selector and record flow supports inferred game-specific ownership.
; Ghidra does not assign the callers an enclosing body; their broader root,
; buffer/value meanings and runtime remain unknown. Adjacent helpers remain
; preserved. Bytes and complete aligned signature each occur once across
; 46 inventory-hash-verified executables. Absolute long and zero-displacement
; indexed operands keep the canonical encodings explicit.

        org     $00ff4ef8

indexed_word_buffer     equ     $00ffc8d0
record_offset_word      equ     $000a
marker_word             equ     $0eee

srun_m_indexed_word_marker_4ef8:
        lea.l   indexed_word_buffer.l,a1
        move.w  record_offset_word(a0),d0
        move.w  #marker_word,$00(a1,d0.w)
        rts

srun_m_indexed_word_marker_4ef8_end:
        ifne    srun_m_indexed_word_marker_4ef8_end-$00ff4f0a
        fail    "SRUN_M indexed word marker size/layout changed"
        endif
