; Read the split state address and apply four script words in sequence.
; COM_42.P +$2732

        org     $00ff2732

script_cursor           equ     $ffba0c

script_and_four_words_com42:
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
