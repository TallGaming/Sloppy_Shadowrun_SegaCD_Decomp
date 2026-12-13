; Give the wait task the button mask before pausing the script.
; COM_68.P +$184A. Opcode $30 uses the pointer at +$16DE.

        org     $00ff184a

wait_callback              equ     $00ff1870
allocate_task              equ     $00ff3e1c
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

com_68_schedule_script_masked_input_184a:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_mask
        rts

initialize_mask:
        move.w    d0,$2c(a1)
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
