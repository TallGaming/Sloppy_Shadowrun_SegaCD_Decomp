; Clear the grid display bit and leave the argument for the next script fetch.
; COM_10.P +$2138

        org     $00ff2138

script_cursor           equ     $ffc40c
display_flags           equ     $ffc3ec

clear_grid_display_flag:
        subq.l  #2,script_cursor.l
        andi.b  #$f7,display_flags.l
        rts
