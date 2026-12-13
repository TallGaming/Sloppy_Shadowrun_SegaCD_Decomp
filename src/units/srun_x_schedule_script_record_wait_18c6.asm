; Rewind the unused argument. Pause the script only if the record wait task starts.
; SRUN_X.P +$18C6. Opcode $03 uses the pointer at +$16CE.

        org     $00ff18c6

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
wait_callback              equ     $00ff18ec
allocate_task              equ     $00ff2396
pause_script               equ     $00ffc414

srun_x_schedule_script_record_wait_18c6:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcs.w     finish
        move.b    #$ff,pause_script.l

finish:
        rts
