; Read the split state address and apply four script bytes in sequence.
; COM_23.P +$28DC

        org     $00ff28dc

script_cursor           equ     $ffb90c

script_or_four_bytes_com23:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.b  (a0)+,d0
        or.b    d0,(a1)+
        move.b  (a0)+,d0
        or.b    d0,(a1)+
        move.b  (a0)+,d0
        or.b    d0,(a1)+
        move.b  (a0)+,d0
        or.b    d0,(a1)+
        move.l  a0,script_cursor.l
        rts
