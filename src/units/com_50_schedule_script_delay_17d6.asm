; Set the record timer from D0 and pause the script until its callback finishes.
; COM_50.P +$17D6. Opcode $02 uses the pointer at +$15E6.

        org     $00ff17d6

wait_callback              equ     $00ff17f4
allocate_task              equ     $00ff3c38
pause_script               equ     $00ffc414

com_50_schedule_script_delay_17d6:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_timer
        rts

initialize_timer:
        move.w    d0,$24(a1)
        move.w    #$ffff,pause_script.l
        rts
