; Give the wait task the button mask before pausing the script.
; SRUN_A.P +$1B96. Opcode $30 uses the pointer at +$1A32.

        org     $00ff1b96

wait_callback              equ     $00ff1bb4
allocate_task              equ     $00ff314e
pause_script               equ     $00ffc414

srun_a_schedule_script_masked_input_1b96:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_mask
        rts

initialize_mask:
        move.w    d0,$2c(a1)
        move.w    #$ffff,pause_script.l
        rts
