; Clear the requested bit in the scene visit word.
; COM_10.P +$1D46

        org     $00ff1d46

visit_flags                equ     $00ffbd9e

clear_group_visit_bit_com10:
        move.w    visit_flags.l,d1
        bclr      d0,d1
        move.w    d1,visit_flags.l
        rts
