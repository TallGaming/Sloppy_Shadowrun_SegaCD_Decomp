; Select the scene flag bank before clearing the requested bit.
; COM_10.P +$1E4A

        org     $00ff1e4a

scene_flags             equ     $ffbd98
clear_bit               equ     $ff1e58

clear_secondary_scene_flag:
        lea     scene_flags.l,a2
        bra.b   clear_bit
