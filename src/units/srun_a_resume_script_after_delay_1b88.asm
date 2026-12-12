; SRUN_A.P +$1B88 | 1 mapped registration(s).
; The script handler stores its delay at +$24 in the task record.
; Resume script execution when the countdown continuation returns.

        org     $00ff1b88

finish_task              equ     $00ff320e
wait_record_delay        equ     $00ff3250
script_wait              equ     $00ffc414

resume_script_after_delay:
        bsr.w   wait_record_delay
        clr.b   script_wait.l
        bra.w   finish_task
