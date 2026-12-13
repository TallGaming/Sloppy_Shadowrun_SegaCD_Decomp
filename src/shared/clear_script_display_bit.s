; Clear display bit 6 after moving the cursor back to the argument.
; COM_10.P +$1C3A

        org     $00ff1c3a

script_cursor           equ     $ffc40c
stop_script             equ     $ffc415
display_flags           equ     $ffc3e1

clear_script_display_bit:
        subq.l  #2,script_cursor.l
; The stop byte comes from absolute address $00FF.
        move.b  $ff.w,stop_script.l
        andi.b  #$bf,display_flags.l
        rts
