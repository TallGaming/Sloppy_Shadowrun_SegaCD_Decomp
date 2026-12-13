; Rewind the argument and resume scene mode two without replacing the saved cursor.
; COM_50.P +$22F0. Opcode $6B uses the pointer at +$178A.

        org     $00ff22f0

script_cursor              equ     $00ffc40c
scene_mode                 equ     $00ffc448
reset_tasks                equ     $00ff3b90
pause_script               equ     $00ffc414
scene_result               equ     $00ffce70

com_50_resume_scene_mode_two_22f0:
        subq.l    #$2,script_cursor.l
        move.w    #$2,scene_mode.l
        bsr.w     reset_tasks
        move.w    #$ffff,pause_script.l
        clr.w     scene_result.l
        rts
