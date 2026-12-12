; SRUN_A.P +$1C9A | 1 mapped registration(s).
; The script handler backs up its cursor and sets the wait flags.
; Carry set means at least one of the four record words is still active.

        org     $00ff1c9a

finish_task              equ     $00ff320e
test_record_words        equ     $00ff4812
script_wait              equ     $00ffc414

wait_script_record_words:
        bsr.w   test_record_words
        bcc.w   resume_script
        rts

resume_script:
        clr.b   script_wait.l
        bra.w   finish_task
