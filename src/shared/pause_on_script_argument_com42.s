; Back up the scene cursor by one word and set both script wait bytes.
; COM_42.P +$1A64

        org     $00ff1a64

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
script_wait             equ     $ffba14

pause_on_script_argument_com42:
        subq.l  #2,script_cursor.l
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
