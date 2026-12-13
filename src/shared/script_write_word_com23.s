; Write the argument word through the inline script destination.
; COM_23.P +$1BC0. Opcode $04 uses the pointer at +$1868.

        org     $00ff1bc0

script_cursor              equ     $00ffb90c

script_write_word_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        move.w    d0,(a1)
        rts
