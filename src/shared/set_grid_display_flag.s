; Set the grid display bit and leave the argument for the next script fetch.
; COM_10.P +$2128

        org     $00ff2128

script_cursor           equ     $ffc40c
display_flags           equ     $ffc3ec

set_grid_display_flag:
        subq.l  #2,script_cursor.l
        ori.b   #8,display_flags.l
        rts
