; Read the split state address and apply four script bytes in sequence.
; COM_42.P +$267E

        org     $00ff267e

script_cursor           equ     $ffba0c

script_or_four_bytes_com42:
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
