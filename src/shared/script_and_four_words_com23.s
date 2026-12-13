; Read the split state address and apply four script words in sequence.
; COM_23.P +$2990

        org     $00ff2990

script_cursor           equ     $ffb90c

script_and_four_words_com23:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.w  (a0)+,d0
        and.w   d0,(a1)+
        move.w  (a0)+,d0
        and.w   d0,(a1)+
        move.w  (a0)+,d0
        and.w   d0,(a1)+
        move.w  (a0)+,d0
        and.w   d0,(a1)+
        move.l  a0,script_cursor.l
        rts
