; Write three bytes from the script to the split destination address.
; COM_42.P +$2648

        org     $00ff2648

script_cursor           equ     $ffba0c

write_scene_three_bytes:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a1
        move.b  (a0)+,(a1)+
        move.b  (a0)+,(a1)+
        move.b  (a0)+,(a1)+
        move.l  a0,script_cursor.l
        rts
