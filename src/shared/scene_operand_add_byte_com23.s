; Add the low argument byte to the addressed scene byte.
; COM_23.P +$25D6. Opcode $6F uses the pointer at +$1A14.

        org     $00ff25d6

script_cursor              equ     $00ffb90c

scene_operand_add_byte_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        add.b     d0,(a1)
        rts
