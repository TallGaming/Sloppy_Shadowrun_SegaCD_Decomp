; Form the destination from two words and copy exactly three script bytes.
; COM_23.P +$28A6. Opcode $34 uses the pointer at +$1928.

        org     $00ff28a6

script_cursor              equ     $00ffb90c

write_scene_three_bytes_com23:
        movea.l   script_cursor.l,a0
        swap      d0
        move.w    (a0)+,d0
        movea.l   d0,a1
        move.b    (a0)+,(a1)+
        move.b    (a0)+,(a1)+
        move.b    (a0)+,(a1)+
        move.l    a0,script_cursor.l
        rts
