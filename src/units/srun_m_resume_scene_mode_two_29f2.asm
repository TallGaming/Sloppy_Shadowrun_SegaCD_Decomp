; Rewind the argument and resume scene mode two without replacing the saved cursor.
; SRUN_M.PRG +$29F2. Opcode $6B uses the pointer at +$1E8C.

        org     $00ff29f2

script_cursor              equ     $00ffc40c
scene_mode                 equ     $00ffc448
reset_tasks                equ     $00ff518a
pause_script               equ     $00ffc414
scene_result               equ     $00ffce70

srun_m_resume_scene_mode_two_29f2:
        subq.l    #$2,script_cursor.l
        move.w    #$2,scene_mode.l
        bsr.w     reset_tasks
        move.w    #$ffff,pause_script.l
        clr.w     scene_result.l
        rts
