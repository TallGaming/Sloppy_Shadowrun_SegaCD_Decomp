; Give the wait task the button mask before pausing the script.
; COM_50.P +$1802. Opcode $30 uses the pointer at +$169E.

        org     $00ff1802

wait_callback              equ     $00ff1820
allocate_task              equ     $00ff3c38
pause_script               equ     $00ffc414

com_50_schedule_script_masked_input_1802:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_mask
        rts

initialize_mask:
        move.w    d0,$2c(a1)
        move.w    #$ffff,pause_script.l
        rts
