; Store the input mask at task offset $2C and suspend the script.
; SRUN_X.P +$181A. Opcode $28 uses the pointer at +$1762.

        org     $00ff181a

wait_callback              equ     $00ff1840
allocate_task              equ     $00ff2396
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

srun_x_schedule_script_masked_input_181a:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_mask
        rts

initialize_mask:
        move.w    d0,$2c(a1)
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
