; Save the scene cursor and request mode two with both selection words cleared.
; COM_42.P +$256C

        org     $00ff256c

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
script_wait             equ     $ffba14
scene_mode              equ     $ffba48
saved_cursor            equ     $ffc76e
reset_tasks             equ     $ff3592
argument                equ     $ffc424
first_word              equ     $ffc56e
second_word             equ     $ffc702

enter_scene_mode_two_com42:
        move.w  d0,argument.l
        move.l  script_cursor.l,d0
        move.l  d0,saved_cursor.l
        move.w  #2,scene_mode.l
        bsr.w   reset_tasks
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        clr.w   first_word.l
        clr.w   second_word.l
        rts
