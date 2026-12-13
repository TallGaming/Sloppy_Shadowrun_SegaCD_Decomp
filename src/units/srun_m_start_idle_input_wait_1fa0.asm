; Rewind the argument and set the idle flag when the release task starts.
; SRUN_M.PRG +$1FA0. Opcode $70 uses the pointer at +$1EA0.

        org     $00ff1fa0

script_cursor              equ     $00ffc40c
wait_callback              equ     $00ff1fc8
allocate_task              equ     $00ff5232
pause_script               equ     $00ffc414
idle_wait                  equ     $00ffce74

srun_m_start_idle_input_wait_1fa0:
        subq.l    #$2,script_cursor.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     pause_for_release
        rts

pause_for_release:
        move.w    #$ffff,pause_script.l
        move.w    #$1,idle_wait.l
        rts
