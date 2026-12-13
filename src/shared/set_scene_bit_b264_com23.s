; Set the requested bit in the current scene group byte.
; COM_23.P +$236C. Opcode $80 uses the pointer at +$1A58.

        org     $00ff236c

scene_flags                equ     $00ffb264
group_id                   equ     $00ffb232

set_scene_bit_b264_com23:
        lea.l     scene_flags.l,a1
        move.w    group_id.l,d1
        bset.b    d0,(a1,d1.w)
        rts
