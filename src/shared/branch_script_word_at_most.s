; Take the script pointer if the unsigned argument word is at most the addressed word.
; COM_10.P +$2514

        org     $00ff2514

script_cursor           equ     $ffc40c

branch_script_word_at_most:
; The script holds the test address followed by the alternate cursor.
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        movea.l (a0)+,a2
        move.l  a0,script_cursor.l
        cmp.w   (a1),d0
        beq.b   .take
        bcs.b   .take
.next:
        rts
.take:
        move.l  a2,script_cursor.l
        rts
