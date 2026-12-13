; Save the input argument and the next script word in the timed input task.
; COM_50.P +$183A. Opcode $56 uses the pointer at +$1736.

        org     $00ff183a

wait_callback              equ     $00ff1868
allocate_task              equ     $00ff3c38
script_cursor              equ     $00ffc40c
pause_script               equ     $00ffc414

com_50_schedule_script_timed_input_183a:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_input
        rts

initialize_input:
        move.w    d0,$2c(a1)
        movea.l   script_cursor.l,a2
        move.w    (a2)+,$26(a1)
        move.l    a2,script_cursor.l
        move.w    #$ffff,pause_script.l
        rts
