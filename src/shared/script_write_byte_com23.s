; Store only the low argument byte at the inline scene destination.
; COM_23.P +$1BD2. Opcode $14 uses the pointer at +$18A8.

        org     $00ff1bd2

script_cursor              equ     $00ffb90c

script_write_byte_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        move.l    a0,script_cursor.l
        move.b    d0,(a1)
        rts
