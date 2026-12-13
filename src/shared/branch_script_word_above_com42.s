; Take the alternate scene cursor only if D0 exceeds the addressed unsigned word.
; COM_42.P +$286E

        org     $00ff286e

script_cursor           equ     $ffba0c

branch_script_word_above_com42:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        movea.l (a0)+,a2
        move.l  a0,script_cursor.l
        cmp.w   (a1),d0
        beq.b   .next
        bcc.b   .take
.next:
        rts
.take:
        move.l  a2,script_cursor.l
        rts
