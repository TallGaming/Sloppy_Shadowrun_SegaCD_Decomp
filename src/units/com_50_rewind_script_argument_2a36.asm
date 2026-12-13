; Script slot $55 leaves the cursor on the argument word and stops dispatch.
; COM_50.P +$2A36

        org     $00ff2a36

script_cursor           equ     $ffc40c
stop_script             equ     $ffc415

com_50_rewind_script_argument_2a36:
        subq.l  #2,script_cursor.l
        move.b  #$ff,stop_script.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22390
.done:
        rts
