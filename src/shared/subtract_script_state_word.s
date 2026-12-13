; Subtract the script argument and clear the word if the result has its sign bit set.
; COM_10.P +$20A6

        org     $00ff20a6

script_cursor           equ     $ffc40c

subtract_script_state_word:
        movea.l script_cursor.l,a0
        movea.l (a0)+,a1
        move.l  a0,script_cursor.l
        sub.w   d0,(a1)
        bpl.b   .done
        clr.w   (a1)
.done:
        rts
