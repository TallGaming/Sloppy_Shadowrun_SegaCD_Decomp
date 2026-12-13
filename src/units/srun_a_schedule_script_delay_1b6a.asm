; Set the record timer from D0 and pause the script until its callback finishes.
; SRUN_A.P +$1B6A. Opcode $02 uses the pointer at +$197A.

        org     $00ff1b6a

wait_callback              equ     $00ff1b88
allocate_task              equ     $00ff314e
pause_script               equ     $00ffc414

srun_a_schedule_script_delay_1b6a:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_timer
        rts

initialize_timer:
        move.w    d0,$24(a1)
        move.w    #$ffff,pause_script.l
        rts
