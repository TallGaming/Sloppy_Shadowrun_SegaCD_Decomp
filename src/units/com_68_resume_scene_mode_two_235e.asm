; Rewind the argument and resume scene mode two without replacing the saved cursor.
; COM_68.P +$235E. Opcode $6B uses the pointer at +$17CA.

        org     $00ff235e

script_cursor              equ     $00ffc40c
scene_mode                 equ     $00ffc448
reset_tasks                equ     $00ff3d74
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414
scene_result               equ     $00ffce70
secondary_result           equ     $00ffcebe

com_68_resume_scene_mode_two_235e:
        subq.l    #$2,script_cursor.l
        move.w    #$2,scene_mode.l
        bsr.w     reset_tasks
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        clr.w     scene_result.l
        clr.w     secondary_result.l
        rts
