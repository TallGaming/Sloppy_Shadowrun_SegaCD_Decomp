; COM_50.P +$17F4 | 1 mapped registration(s).
; The script handler stores its delay at +$24 in the task record.
; Resume script execution when the countdown continuation returns.

        org     $00ff17f4

finish_task              equ     $00ff3cf8
wait_record_delay        equ     $00ff3d3a
script_wait              equ     $00ffc414

resume_script_after_delay:
        bsr.w   wait_record_delay
        clr.b   script_wait.l
        bra.w   finish_task
