; Write four words from the script to the split destination address.
; COM_42.P +$2662

        org     $00ff2662

script_cursor           equ     $ffba0c

write_scene_four_words:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.w  (a0)+,(a1)+
        move.w  (a0)+,(a1)+
        move.w  (a0)+,(a1)+
        move.w  (a0)+,(a1)+
        move.l  a0,script_cursor.l
        rts
