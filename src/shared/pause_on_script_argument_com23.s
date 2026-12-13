; Point the cursor back to the argument and pause the scene script.
; COM_23.P +$1A68. Opcode $00 uses the pointer at +$1858.

        org     $00ff1a68

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
pause_script               equ     $00ffb914

pause_on_script_argument_com23:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
