; Read a full script mask word and apply it to the addressed word.
; COM_42.P +$2756

        org     $00ff2756

script_cursor           equ     $ffba0c

script_and_word_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.w  (a0)+,d0
        and.w   d0,(a1)+
        move.l  a0,script_cursor.l
        rts
