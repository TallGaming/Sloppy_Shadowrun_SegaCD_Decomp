; SRUN_X.P +$18EC | 1 mapped registration(s).
; The script handler backs up its cursor and sets the wait flags.
; Carry set means at least one of the four record words is still active.

        org     $00ff18ec

finish_task              equ     $00ff2456
test_record_words        equ     $00ff2f84
script_wait              equ     $00ffc414

wait_script_record_words:
        bsr.w   test_record_words
        bcc.w   resume_script
        rts

resume_script:
        clr.b   script_wait.l
        bra.w   finish_task
