; Compare the argument with an unsigned scene word and choose the next script pointer.
; COM_42.P +$288E

        org     $00ff288e

script_cursor           equ     $ffba0c

branch_script_word_at_most_com42:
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
