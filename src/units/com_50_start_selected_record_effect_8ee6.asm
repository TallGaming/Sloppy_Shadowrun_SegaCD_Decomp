; Stop script execution on successful allocation. Continue in the field selector.
; COM_50.P +$8EE6. 1 copies.

        org     $00ff8ee6

task_callback              equ     $00ff8f2c
allocate_task              equ     $00ff3c38
pause_script               equ     $00ffc414

com_50_start_selected_record_effect_8ee6:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        bcc.b     pause_for_task
        rts

pause_for_task:
        move.w    #$ffff,pause_script.l
