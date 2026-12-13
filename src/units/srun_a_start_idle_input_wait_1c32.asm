; Rewind the argument and set the idle flag when the release task starts.
; SRUN_A.P +$1C32. Opcode $70 uses the pointer at +$1B32.

        org     $00ff1c32

script_cursor              equ     $00ffc40c
wait_callback              equ     $00ff1c5a
allocate_task              equ     $00ff314e
pause_script               equ     $00ffc414
idle_wait                  equ     $00ffce74

srun_a_start_idle_input_wait_1c32:
        subq.l    #$2,script_cursor.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     pause_for_release
        rts

pause_for_release:
        move.w    #$ffff,pause_script.l
        move.w    #$1,idle_wait.l
        rts
