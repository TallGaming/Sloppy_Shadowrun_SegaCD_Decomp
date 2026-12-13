; Save the next command for mode one and clear the script result for mode two.
; COM_10.P +$229E

        org     $00ff229e

script_cursor           equ     $ffc40c
scene_mode              equ     $ffc448
scene_phase             equ     $ffc44a
saved_cursor            equ     $ffbd04
script_wait             equ     $ffc414
reset_scene_tasks       equ     $ff3b40
scene_argument          equ     $ffbd08
save_mode_data          equ     $ff22d0
script_result           equ     $ffce70

enter_scene_mode_two:
        move.w  d0,scene_argument.l
        move.l  script_cursor.l,d0
        move.l  d0,saved_cursor.l
        bsr.w   save_mode_data
        move.w  #2,scene_mode.l
        bsr.w   reset_scene_tasks
        move.w  #$ffff,script_wait.l
        clr.w   script_result.l
        rts
