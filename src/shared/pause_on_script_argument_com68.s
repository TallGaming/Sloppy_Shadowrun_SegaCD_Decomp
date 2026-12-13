; Point the cursor back to the argument and pause the scene script.
; COM_68.P +$17EE. Opcode $00 uses the pointer at +$161E.

        org     $00ff17ee

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

pause_on_script_argument_com68:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
