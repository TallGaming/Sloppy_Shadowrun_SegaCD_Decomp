; Save the input argument and the next script word in the timed input task.
; SRUN_M.PRG +$1F3C. Opcode $56 uses the pointer at +$1E38.

        org     $00ff1f3c

wait_callback              equ     $00ff1f6a
allocate_task              equ     $00ff5232
script_cursor              equ     $00ffc40c
pause_script               equ     $00ffc414

srun_m_schedule_script_timed_input_1f3c:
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
