; Save the input argument and the next script word in the timed input task.
; COM_68.P +$188A. Opcode $56 uses the pointer at +$1776.

        org     $00ff188a

wait_callback              equ     $00ff18c0
allocate_task              equ     $00ff3e1c
script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

com_68_schedule_script_timed_input_188a:
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     initialize_input
        rts

initialize_input:
        move.w    d0,$2c(a1)
        movea.l   script_cursor.l,a2
        move.w    (a2)+,$26(a1)
        move.l    a2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
