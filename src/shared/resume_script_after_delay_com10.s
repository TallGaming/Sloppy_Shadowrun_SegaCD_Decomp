; COM_10.P +$17F4 | 30 mapped registration(s).
; The script handler stores its delay at +$24 in the task record.
; Resume script execution when the countdown continuation returns.

        org     $00ff17f4

finish_task              equ     $00ff3ca8
wait_record_delay        equ     $00ff3cea
script_wait              equ     $00ffc414

resume_script_after_delay:
        bsr.w   wait_record_delay
        clr.b   script_wait.l
        bra.w   finish_task
