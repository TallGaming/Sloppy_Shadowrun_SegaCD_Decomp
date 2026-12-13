; Merge the argument byte into the scene byte at the inline address.
; COM_23.P +$285E. Opcode $2C uses the pointer at +$1908.

        org     $00ff285e

script_cursor              equ     $00ffb90c

scene_operand_merge_byte_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        or.b      d0,(a1)
        rts
