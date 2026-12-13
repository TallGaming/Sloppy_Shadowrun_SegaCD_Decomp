; The argument supplies the high word of the first of six scene settings.
; COM_23.P +$29CC

        org     $00ff29cc

script_cursor           equ     $ffb90c
settings                equ     $ffc390

read_scene_settings_com23:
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
