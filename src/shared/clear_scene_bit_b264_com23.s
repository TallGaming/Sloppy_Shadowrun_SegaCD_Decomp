; Clear the requested bit in the current scene group byte.
; COM_23.P +$237E. Opcode $81 uses the pointer at +$1A5C.

        org     $00ff237e

scene_flags                equ     $00ffb264
group_id                   equ     $00ffb232

clear_scene_bit_b264_com23:
        lea.l     scene_flags.l,a1
        move.w    group_id.l,d1
        bclr.b    d0,(a1,d1.w)
        rts
