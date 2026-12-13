; Rewind the unused argument. Pause the script only if the record wait task starts.
; COM_42.P +$1B6C. Opcode $03 uses the pointer at +$1890.

        org     $00ff1b6c

script_cursor              equ     $00ffba0c
stop_fetch                 equ     $00ffba15
wait_callback              equ     $00ff1b92
allocate_task              equ     $00ff3608
pause_script               equ     $00ffba14

schedule_script_record_wait_com42:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcs.w     finish
        move.b    #$ff,pause_script.l

finish:
        rts
