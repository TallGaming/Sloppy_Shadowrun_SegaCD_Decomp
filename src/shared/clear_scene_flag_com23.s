; Script slot $65 selects the scene flag word. Two branches supply their own A2.
; COM_23.P +$2306

        org     $00ff2306

scene_flags             equ     $ffb298

clear_scene_flag_com23:
        lea     scene_flags.l,a2
.clear_bit:
        move.w  (a2),d1
        bclr    d0,d1
        move.w  d1,(a2)
        rts
