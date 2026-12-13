; Write the units digit first. Use glyph ten to suppress leading zeroes.
; SRUN_A.P +$7DE2

        org     $00ff7de2

digit_table                equ     $00ff7e9c
write_digit                equ     $00ff7e1e

srun_a_format_record_decimal_7de2:
        lea.l     digit_table.l,a3
        divu.w    #$a,d0
        move.l    d0,d1
        swap      d1
        bsr.w     write_digit
        subq.w    #$1,d4
        beq.b     finish
        subq.w    #$1,d4

next_digit:
        andi.l    #$ffff,d0
        divu.w    #$a,d0
        move.l    d0,d1
        swap      d1
        tst.w     d1
        bne.b     emit_digit
        tst.w     d0
        bne.b     emit_digit
        move.w    #$a,d1

emit_digit:
        bsr.w     write_digit
        dbra      d4,next_digit

finish:
        rts
