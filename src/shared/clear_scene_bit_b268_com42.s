; Clear the bit selected by the script argument in the scene flag word.
; COM_42.P +$2230

        org     $00ff2230

scene_flags             equ     $ffb268

clear_scene_bit_b268_com42:
        move.w  scene_flags.l,d1
        bclr    d0,d1
        move.w  d1,scene_flags.l
        rts
