; SRUN_M.PRG +$1EF6 | 1 mapped registration(s).
; The script handler stores its delay at +$24 in the task record.
; Resume script execution when the countdown continuation returns.

        org     $00ff1ef6

finish_task              equ     $00ff52f2
wait_record_delay        equ     $00ff5334
script_wait              equ     $00ffc414

resume_script_after_delay:
        bsr.w   wait_record_delay
        clr.b   script_wait.l
        bra.w   finish_task
