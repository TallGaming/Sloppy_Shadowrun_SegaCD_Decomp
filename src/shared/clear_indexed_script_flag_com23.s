; COM_23.P +$235A | 2 mapped copies.
; Clear the chosen bit for the current group. The alternate entry
; keeps the flag table supplied by the previous script handler.

        org     $00ff235a

group_index              equ     $00ffb232
group_flags              equ     $00ffb284

clear_indexed_script_flag:
        lea.l   group_flags.l,a2

clear_in_table:
        move.w  group_index.l,d2
        bclr.b  d0,0(a2,d2.w)
        rts
