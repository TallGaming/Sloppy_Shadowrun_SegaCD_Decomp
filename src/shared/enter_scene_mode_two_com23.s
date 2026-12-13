; Save the next scene command and clear both state words for mode two.
; COM_23.P +$2782

        org     $00ff2782

script_cursor           equ     $ffb90c
stop_script             equ     $ffb915
script_wait             equ     $ffb914
argument                equ     $ffc324
saved_cursor            equ     $ffc6d4
scene_mode              equ     $ffb948
reset_tasks             equ     $ff2fe6
first_word              equ     $ffc46e
second_word             equ     $ffc602

enter_scene_mode_two_com23:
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
