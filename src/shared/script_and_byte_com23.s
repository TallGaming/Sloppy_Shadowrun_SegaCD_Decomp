; Read a mask word and apply its low byte to the addressed scene byte.
; COM_23.P +$2978. Opcode $3E uses the pointer at +$1950.

        org     $00ff2978

script_cursor              equ     $00ffb90c

script_and_byte_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a1
        move.w    (a0)+,d0
        and.b     d0,(a1)+
        move.l    a0,script_cursor.l
        rts
