; Subtract the argument from the word at the inline scene address.
; COM_23.P +$25C4. Opcode $22 uses the pointer at +$18E0.

        org     $00ff25c4

script_cursor              equ     $00ffb90c

script_subtract_word_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        sub.w     d0,(a1)
        rts
