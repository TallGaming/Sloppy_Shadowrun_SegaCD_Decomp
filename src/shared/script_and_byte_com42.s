; Read a full script mask word and apply it to the addressed byte.
; COM_42.P +$271A

        org     $00ff271a

script_cursor           equ     $ffba0c

script_and_byte_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.w  (a0)+,d0
        and.b   d0,(a1)+
        move.l  a0,script_cursor.l
        rts
