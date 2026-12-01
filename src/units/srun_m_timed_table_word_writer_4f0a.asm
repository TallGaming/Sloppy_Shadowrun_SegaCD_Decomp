; Shadowrun Sega CD -- SRUN_M.PRG timed table-word writer at +0x4F0A
;
; Canonical [0x4F0A,0x4F48), 62 bytes / seventeen M68000 instructions.
; Decrement byte A0+$22; return unless it becomes zero. Reload it from
; A0+$2A and advance the byte-held word-table offset at A0+$23 by two.
; A $FFFE table word wraps the offset to zero. Store the selected word
; at $FFC8D0 indexed by the word at A0+$0A. The adjacent table is preserved.
;
; Sole BSR +0x4E36 is the entry of a callback registered at +0x4DD6 through
; preserved +0x5232. That setup initializes the two bytes at +$22 to $0100,
; reload byte +$2A to four, and word +$0A to twice (15 - $FFCF4C). The
; callback's input paths call matched +0x4EF8 before changing that selector
; and its derived record offset. This local callback/selector/table path
; supports inferred game-specific ownership. Wider entry/root, field,
; buffer/value/helper meanings and runtime remain unknown; no frame period
; is inferred from callback counts. Existing helpers remain preserved.
;
; Exact bytes and complete aligned signature each occur once across all
; 46 inventory-hash-verified executables. Absolute long addresses and explicit
; zero index displacements retain the canonical instruction encodings.

        org     $00ff4f0a

countdown_offset        equ     $0022
table_offset_byte       equ     $0023
countdown_reload_offset equ     $002a
output_offset_word      equ     $000a
existing_word_table     equ     $00ff4f48
table_end_marker        equ     $fffe
indexed_word_buffer     equ     $00ffc8d0

srun_m_timed_table_word_writer_4f0a:
        subq.b  #1,countdown_offset(a0)
        beq.b   srun_m_timed_table_word_writer_due
        rts

srun_m_timed_table_word_writer_due:
        move.b  countdown_reload_offset(a0),countdown_offset(a0)
        clr.w   d0
        move.b  table_offset_byte(a0),d0
        addq.w  #2,d0
        lea.l   existing_word_table.l,a1
        cmpi.w  #table_end_marker,$00(a1,d0.w)
        bne.b   srun_m_timed_table_word_writer_store
        clr.w   d0

srun_m_timed_table_word_writer_store:
        move.b  d0,table_offset_byte(a0)
        lea.l   indexed_word_buffer.l,a2
        move.w  output_offset_word(a0),d1
        move.w  $00(a1,d0.w),d2
        move.w  d2,$00(a2,d1.w)
        rts

srun_m_timed_table_word_writer_4f0a_end:
        ifne    srun_m_timed_table_word_writer_4f0a_end-$00ff4f48
        fail    "SRUN_M timed table-word writer size/layout changed"
        endif
