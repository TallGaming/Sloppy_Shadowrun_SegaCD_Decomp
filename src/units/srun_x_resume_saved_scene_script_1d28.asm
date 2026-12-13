; Restore the saved cursor and pause the interpreter in scene mode one.
; SRUN_X.P +$1D28

        org     $00ff1d28

saved_cursor               equ     $00ffbd04
script_cursor              equ     $00ffc40c
scene_phase                equ     $00ffc44a
scene_mode                 equ     $00ffc448
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

srun_x_resume_saved_scene_script_1d28:
        move.l    saved_cursor.l,d0
        move.l    d0,script_cursor.l
        clr.w     scene_phase.l
        move.w    #$1,scene_mode.l
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
