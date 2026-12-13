; Rewind the unused argument. Pause the script only if the record wait task starts.
; COM_23.P +$1B70. Opcode $03 uses the pointer at +$1864.

        org     $00ff1b70

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
wait_callback              equ     $00ff1b96
allocate_task              equ     $00ff3064
pause_script               equ     $00ffb914

schedule_script_record_wait_com23:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcs.w     finish
        move.b    #$ff,pause_script.l

finish:
        rts
