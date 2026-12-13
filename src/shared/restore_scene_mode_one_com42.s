; Restore the saved command position and restart mode one at phase zero.
; COM_42.P +$25A8

        org     $00ff25a8

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
script_wait             equ     $ffba14
scene_mode              equ     $ffba48
saved_cursor            equ     $ffc76e
reset_tasks             equ     $ff3592
phase                   equ     $ffba4a

restore_scene_mode_one_com42:
        move.l  saved_cursor.l,d0
        move.l  d0,script_cursor.l
        clr.w   phase.l
        move.w  #1,scene_mode.l
        bsr.w   reset_tasks
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
