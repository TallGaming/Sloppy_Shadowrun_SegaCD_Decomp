; Set the bit selected by the script argument in the scene flag word.
; COM_42.P +$2240

        org     $00ff2240

scene_flags             equ     $ffb26c

set_scene_bit_b26c_com42:
        move.w  scene_flags.l,d1
        bset    d0,d1
        move.w  d1,scene_flags.l
        rts
