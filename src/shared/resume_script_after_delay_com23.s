; COM_23.P +$1AB6 | 2 mapped registration(s).
; The script handler stores its delay at +$24 in the task record.
; Resume script execution when the countdown continuation returns.

        org     $00ff1ab6

finish_task              equ     $00ff3108
wait_record_delay        equ     $00ff314a
script_wait              equ     $00ffb914

resume_script_after_delay:
        bsr.w   wait_record_delay
        clr.b   script_wait.l
        bra.w   finish_task
