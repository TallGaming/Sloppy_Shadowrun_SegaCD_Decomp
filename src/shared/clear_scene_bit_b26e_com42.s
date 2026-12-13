; Clear the bit selected by the script argument in the scene flag word.
; COM_42.P +$1FBE

        org     $00ff1fbe

scene_flags             equ     $ffb26e

clear_scene_bit_b26e_com42:
        move.w  scene_flags.l,d1
        bclr    d0,d1
        move.w  d1,scene_flags.l
        rts
