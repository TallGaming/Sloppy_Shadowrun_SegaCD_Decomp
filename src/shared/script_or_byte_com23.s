; Read a mask word and merge its low byte into the addressed scene byte.
; COM_23.P +$2900. Opcode $3C uses the pointer at +$1948.

        org     $00ff2900

script_cursor              equ     $00ffb90c

script_or_byte_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a1
        move.w    (a0)+,d0
        or.b      d0,(a1)+
        move.l    a0,script_cursor.l
        rts
