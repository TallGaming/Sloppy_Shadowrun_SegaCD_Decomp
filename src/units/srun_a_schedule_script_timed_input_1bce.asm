; Save the input argument and the next script word in the timed input task.
; SRUN_A.P +$1BCE. Opcode $56 uses the pointer at +$1ACA.

        org     $00ff1bce

wait_callback              equ     $00ff1bfc
allocate_task              equ     $00ff314e
script_cursor              equ     $00ffc40c
pause_script               equ     $00ffc414

srun_a_schedule_script_timed_input_1bce:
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
