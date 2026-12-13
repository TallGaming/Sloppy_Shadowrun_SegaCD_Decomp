; Three command slots restore the same scene cursor before the common wait.
; COM_42.P +$2364

        org     $00ff2364

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
wait_handler            equ     $ff1f0a
saved_cursor            equ     $ffc452
scene_service           equ     $ff1028

restore_script_and_wait_com42:
        move.l  saved_cursor.l,script_cursor.l
        move.b  #$ff,stop_script.l
        bsr.w   scene_service
        bra.w   wait_handler
