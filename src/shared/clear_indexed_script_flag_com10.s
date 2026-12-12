; COM_10.P +$1EA6 | 34 mapped copies.
; Clear the selected bit for the current script group.
; The branch entry keeps the flag table supplied in A2.

        org     $00ff1ea6

group_index              equ     $00ffbd34
group_flags              equ     $00ffbd86

clear_indexed_script_flag:
        lea.l   group_flags.l,a2

clear_in_table:
        move.w  group_index.l,d2
        bclr.b  d0,0(a2,d2.w)
        rts
