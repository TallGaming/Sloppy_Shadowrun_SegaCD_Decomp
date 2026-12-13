; Set bit 6 after copying the byte at address $00FF to the script stop flag.
; COM_42.P +$1E8C

        org     $00ff1e8c

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
display_flags           equ     $ffb9e1

set_script_display_bit_com42:
        subq.l  #2,script_cursor.l
        move.b  $ff.w,stop_script.l
        ori.b   #$40,display_flags.l
        rts
