; Stop script execution on successful allocation. The new task marks eligible records.
; COM_22.P +$A4E8. 1 copies.

        org     $00ffa4e8

task_callback              equ     $00ffa510
allocate_task              equ     $00ff3be8
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

com_22_start_record_mark_task_a4e8:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        bcc.b     pause_for_task
        rts

pause_for_task:
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
