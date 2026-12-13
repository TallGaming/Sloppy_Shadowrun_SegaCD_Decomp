; The argument supplies the high word of the first of six scene settings.
; COM_42.P +$276E

        org     $00ff276e

script_cursor           equ     $ffba0c
settings                equ     $ffc490

read_scene_settings_com42:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        lea     settings.l,a1
        move.l  d0,(a1)+
        move.l  (a0)+,(a1)+
        move.l  (a0)+,(a1)+
        move.l  (a0)+,(a1)+
        move.l  (a0)+,(a1)+
        move.l  (a0)+,(a1)+
        move.l  a0,script_cursor.l
        rts
