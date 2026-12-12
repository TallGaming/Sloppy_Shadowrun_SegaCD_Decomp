; COM_42.P +$1AB2 | 6 mapped registration(s).
; The script handler stores its delay at +$24 in the task record.
; Resume script execution when the countdown continuation returns.

        org     $00ff1ab2

finish_task              equ     $00ff36ac
wait_record_delay        equ     $00ff36ee
script_wait              equ     $00ffba14

resume_script_after_delay:
        bsr.w   wait_record_delay
        clr.b   script_wait.l
        bra.w   finish_task
