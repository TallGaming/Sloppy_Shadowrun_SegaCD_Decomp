; SRUN_A.P +$6176 | 1 mapped copy.
; The script command at +$6156 sets both wait bytes.
; After ten ticks, release the primary wait and retire the task.

        org     $00ff6176

finish_task              equ     $00ff320e
set_delay                equ     $00ff3238
wait_tick                equ     $00ff3250
script_wait              equ     $00ffc414

resume_script_after_ten_ticks:
        move.w  #$a,d0
        bsr.w   set_delay
        bsr.w   wait_tick
        clr.b   script_wait.l
        bra.w   finish_task
