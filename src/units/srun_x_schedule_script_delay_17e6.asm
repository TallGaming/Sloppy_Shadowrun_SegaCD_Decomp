; Set the record timer from D0 and pause the script until its callback finishes.
; SRUN_X.P +$17E6. Opcode $02 uses the pointer at +$16CA.

        org     $00ff17e6

wait_callback              equ     $00ff180c
allocate_task              equ     $00ff2396
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

srun_x_schedule_script_delay_17e6:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_timer
        rts

initialize_timer:
        move.w    d0,$24(a1)
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
