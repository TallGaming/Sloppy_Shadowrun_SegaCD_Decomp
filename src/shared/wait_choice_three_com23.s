; Select choice type three and suspend dispatch at the argument word.
; COM_23.P +$2A02

        org     $00ff2a02

script_cursor           equ     $ffb90c
stop_script             equ     $ffb915
script_wait             equ     $ffb914
choice_type             equ     $ffc3a4

wait_choice_three_com23:
        subq.l  #2,script_cursor.l
        move.w  #3,choice_type.l
        move.b  #$ff,script_wait.l
        move.b  #$ff,stop_script.l
        rts
