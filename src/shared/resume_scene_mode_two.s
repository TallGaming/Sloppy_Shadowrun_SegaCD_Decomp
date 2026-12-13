; Resume mode two on the argument word and clear the previous script result.
; COM_10.P +$22F0

        org     $00ff22f0

script_cursor           equ     $ffc40c
scene_mode              equ     $ffc448
reset_scene_tasks       equ     $ff3b40
script_wait             equ     $ffc414
script_result           equ     $ffce70

resume_scene_mode_two:
        subq.l  #2,script_cursor.l
        move.w  #2,scene_mode.l
        bsr.w   reset_scene_tasks
        move.w  #$ffff,script_wait.l
        clr.w   script_result.l
        rts
