; Suspend the interpreter only after scheduling the ten-tick callback.
; SRUN_A.P +$6156. Indexed pointer at +$4FA6.

        org     $00ff6156

task_callback              equ     $00ff6176
allocate_task              equ     $00ff314e
pause_script               equ     $00ffc414
stop_fetch                 equ     $00ffc415

srun_a_start_ten_tick_script_pause_6156:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_task
        rts

initialize_task:
        move.b    #$ff,pause_script.l
        move.b    #$ff,stop_fetch.l
        rts
