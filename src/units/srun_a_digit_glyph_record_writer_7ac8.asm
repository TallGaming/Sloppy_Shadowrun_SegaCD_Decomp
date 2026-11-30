; Shadowrun Sega CD -- SRUN_A.P digit glyph record writer at +0x7AC8
;
; Canonical range [0x7AC8,0x7AD8), runtime $00FF7AC8-$00FF7AD8.
; The matched +0x7A2E decimal stager calls this twice per digit. It provides
; the digit selector in D1, the glyph table in A3, and the output record in
; A2. This routine scales D1 by four, copies the selected table record's two
; words to (A2) and $30(A2), backs A2 up by two bytes, and returns. The table
; record and output field meanings remain unnamed.
;
; Ghidra reports both incoming direct calls from +0x7A2E. The exact body and
; complete aligned instruction signature each occur once in the 46-file
; corpus, including comparison-only vendor modules. This supports inferred
; game-specific ownership through the matched local caller; runtime behavior
; remains unobserved.

        org     $00ff7ac8

srun_a_digit_glyph_record_writer_7ac8:
        lsl.w   #$02,d1
        move.w  (a3,d1.w),(a2)
        move.w  $0002(a3,d1.w),$0030(a2)
        subq.l  #$02,a2
        rts

srun_a_digit_glyph_record_writer_7ac8_end:
        ifne    srun_a_digit_glyph_record_writer_7ac8_end-$00ff7ad8
        fail    "SRUN_A digit glyph record writer size/layout changed"
        endif
