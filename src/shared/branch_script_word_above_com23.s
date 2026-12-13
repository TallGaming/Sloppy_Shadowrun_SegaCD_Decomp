; Take the alternate scene cursor only if D0 exceeds the addressed unsigned word.
; COM_23.P +$2ACC

        org     $00ff2acc

script_cursor           equ     $ffb90c

branch_script_word_above_com23:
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
