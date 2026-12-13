; Subtract the low argument byte from the addressed scene byte.
; COM_23.P +$25E8. Opcode $70 uses the pointer at +$1A18.

        org     $00ff25e8

script_cursor              equ     $00ffb90c

scene_operand_subtract_byte_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        sub.b     d0,(a1)
        rts
