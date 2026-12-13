; Add the argument to the scene word addressed by the next longword.
; COM_23.P +$25B2. Opcode $21 uses the pointer at +$18DC.

        org     $00ff25b2

script_cursor              equ     $00ffb90c

script_add_word_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        add.w     d0,(a1)
        rts
