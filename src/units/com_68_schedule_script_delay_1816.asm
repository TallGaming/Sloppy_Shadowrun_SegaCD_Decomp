; Set the record timer from D0 and pause the script until its callback finishes.
; COM_68.P +$1816. Opcode $02 uses the pointer at +$1626.

        org     $00ff1816

wait_callback              equ     $00ff183c
allocate_task              equ     $00ff3e1c
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

com_68_schedule_script_delay_1816:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_timer
        rts

initialize_timer:
        move.w    d0,$24(a1)
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
