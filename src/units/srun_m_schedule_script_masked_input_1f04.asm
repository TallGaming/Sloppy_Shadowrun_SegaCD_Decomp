; Give the wait task the button mask before pausing the script.
; SRUN_M.PRG +$1F04. Opcode $30 uses the pointer at +$1DA0.

        org     $00ff1f04

wait_callback              equ     $00ff1f22
allocate_task              equ     $00ff5232
pause_script               equ     $00ffc414

srun_m_schedule_script_masked_input_1f04:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_mask
        rts

initialize_mask:
        move.w    d0,$2c(a1)
        move.w    #$ffff,pause_script.l
        rts
