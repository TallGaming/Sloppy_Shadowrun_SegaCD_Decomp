; Shadowrun Sega CD -- SRUN_M.PRG opposed-word pattern fill at +0x4D24
;
; Canonical [0x4D24,0x4D44), 32 bytes / eleven M68000 instructions.
; Fill 112 four-word records at $FFC49E with (value, 0, -value, 0),
; using the word at A0+$26. Negation is the original 16-bit operation.
; The output ends at $FFC81E; buffer/display meanings remain unnamed.
;
; BSR callers are +0x4CBA and callback entry +0x4CE6. Setup +0x4C90
; registers that callback through preserved +0x5232, sets its record word
; to $0140 and invokes this helper with the new record in A0. The callback
; fills again, subtracts four from the word, and exits through the local
; cleanup path when it becomes negative. The local callback/record/display
; state flow supports inferred game-specific ownership; wider entry/root,
; field/helper meanings and runtime remain unknown. Adjacent helpers remain
; preserved. Complete bytes and aligned signature each occur once across
; 46 inventory-hash-verified executable-bearing files.

        org     $00ff4d24

pattern_buffer          equ     $00ffc49e
pattern_records_minus_one equ   $006f
record_value_offset     equ     $0026

srun_m_opposed_word_pattern_fill_4d24:
        lea.l   pattern_buffer.l,a1
        move.w  #pattern_records_minus_one,d4
        move.w  record_value_offset(a0),d0
        move.w  d0,d1
        neg.w   d1

srun_m_opposed_word_pattern_fill_loop:
        move.w  d0,(a1)+
        clr.w   (a1)+
        move.w  d1,(a1)+
        clr.w   (a1)+
        dbra    d4,srun_m_opposed_word_pattern_fill_loop
        rts

srun_m_opposed_word_pattern_fill_4d24_end:
        ifne    srun_m_opposed_word_pattern_fill_4d24_end-$00ff4d44
        fail    "SRUN_M opposed-word pattern fill size/layout changed"
        endif
