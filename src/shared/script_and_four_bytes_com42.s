; Read the split state address and apply four script bytes in sequence.
; COM_42.P +$26F6

        org     $00ff26f6

script_cursor           equ     $ffba0c

script_and_four_bytes_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.b  (a0)+,d0
        and.b   d0,(a1)+
        move.b  (a0)+,d0
        and.b   d0,(a1)+
        move.b  (a0)+,d0
        and.b   d0,(a1)+
        move.b  (a0)+,d0
        and.b   d0,(a1)+
        move.l  a0,script_cursor.l
        rts
