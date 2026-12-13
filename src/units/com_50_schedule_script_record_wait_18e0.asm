; Rewind the unused argument. Pause the script only if the record wait task starts.
; COM_50.P +$18E0. Opcode $03 uses the pointer at +$15EA.

        org     $00ff18e0

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
wait_callback              equ     $00ff1906
allocate_task              equ     $00ff3c38
pause_script               equ     $00ffc414

com_50_schedule_script_record_wait_18e0:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcs.w     finish
        move.b    #$ff,pause_script.l

finish:
        rts
