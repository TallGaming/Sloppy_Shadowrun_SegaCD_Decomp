; Set the record timer from D0 and pause the script until its callback finishes.
; SRUN_M.PRG +$1ED8. Opcode $02 uses the pointer at +$1CE8.

        org     $00ff1ed8

wait_callback              equ     $00ff1ef6
allocate_task              equ     $00ff5232
pause_script               equ     $00ffc414

srun_m_schedule_script_delay_1ed8:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_timer
        rts

initialize_timer:
        move.w    d0,$24(a1)
        move.w    #$ffff,pause_script.l
        rts
