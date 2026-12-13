; Save the scene ID and the script continuation before switching to mode two.
; SRUN_X.P +$1CEC. Opcode $20 uses the pointer at +$1742.

        org     $00ff1cec

scene_id                   equ     $00ffbd08
script_cursor              equ     $00ffc40c
saved_cursor               equ     $00ffbd04
scene_mode                 equ     $00ffc448
reset_tasks                equ     $00ff22ee
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414
scene_result               equ     $00ffce70
secondary_result           equ     $00ffcebe

srun_x_enter_scene_mode_two_1cec:
        move.w    d0,scene_id.l
        move.l    script_cursor.l,d0
        move.l    d0,saved_cursor.l
        move.w    #$2,scene_mode.l
        bsr.w     reset_tasks
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        clr.w     scene_result.l
        clr.w     secondary_result.l
        rts
