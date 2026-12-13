; Clear a bit in the visit flags of the current scene.
; COM_23.P +$2032

        org     $00ff2032

visit_flags                equ     $00ffb29c

clear_group_visit_bit_com23:
        move.w    visit_flags.l,d1
        bclr      d0,d1
        move.w    d1,visit_flags.l
        rts
