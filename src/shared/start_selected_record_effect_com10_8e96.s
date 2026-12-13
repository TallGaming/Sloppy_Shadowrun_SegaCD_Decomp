; Stop script execution on successful allocation. Continue in the field selector.
; COM_10.P +$8E96. 30 copies.

        org     $00ff8e96

task_callback              equ     $00ff8edc
allocate_task              equ     $00ff3be8
pause_script               equ     $00ffc414

start_selected_record_effect_com10_8e96:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        bcc.b     pause_for_task
        rts

pause_for_task:
        move.w    #$ffff,pause_script.l
