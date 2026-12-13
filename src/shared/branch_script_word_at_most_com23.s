; Compare the argument with an unsigned scene word and choose the next script pointer.
; COM_23.P +$2AEC

        org     $00ff2aec

script_cursor           equ     $ffb90c

branch_script_word_at_most_com23:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        movea.l (a0)+,a2
        move.l  a0,script_cursor.l
        cmp.w   (a1),d0
        beq.b   .take
        bcs.b   .take
        rts
.take:
        move.l  a2,script_cursor.l
        rts
