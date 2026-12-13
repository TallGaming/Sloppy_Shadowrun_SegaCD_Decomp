; Rewind the unused argument. Pause the script only if the record wait task starts.
; COM_68.P +$1932. Opcode $03 uses the pointer at +$162A.

        org     $00ff1932

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
wait_callback              equ     $00ff1958
allocate_task              equ     $00ff3e1c
pause_script               equ     $00ffc414

com_68_schedule_script_record_wait_1932:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcs.w     finish
        move.b    #$ff,pause_script.l

finish:
        rts
