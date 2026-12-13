; Select the scene flag bank before clearing the requested bit.
; COM_10.P +$1E9E

        org     $00ff1e9e

scene_flags             equ     $ffbd76
clear_bit               equ     $ff1eac

clear_indexed_scene_flag:
        lea     scene_flags.l,a2
        bra.b   clear_bit
