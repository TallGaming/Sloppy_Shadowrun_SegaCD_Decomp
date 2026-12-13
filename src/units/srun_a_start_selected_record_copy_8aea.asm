; Pause script execution until the selected record copy task resumes it.
; SRUN_A.P +$8AEA. Indexed pointer at +$4FB6.

        org     $00ff8aea

task_callback              equ     $00ff8b0a
allocate_task              equ     $00ff314e
stop_fetch                 equ     $00ffc415
pause_script               equ     $00ffc414

srun_a_start_selected_record_copy_8aea:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_task
        rts

initialize_task:
        move.b    #$ff,stop_fetch.l
        move.b    #$ff,pause_script.l
        rts
