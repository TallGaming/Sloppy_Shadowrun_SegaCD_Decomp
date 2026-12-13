; Select choice type three and suspend dispatch at the argument word.
; COM_42.P +$27A4

        org     $00ff27a4

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
script_wait             equ     $ffba14
choice_type             equ     $ffc4a4

wait_choice_three_com42:
        subq.l  #2,script_cursor.l
        move.w  #3,choice_type.l
        move.b  #$ff,script_wait.l
        move.b  #$ff,stop_script.l
        rts
