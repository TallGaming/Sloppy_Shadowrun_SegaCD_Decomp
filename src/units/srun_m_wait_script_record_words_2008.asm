; SRUN_M.PRG +$2008 | 1 mapped registration(s).
; The script handler backs up its cursor and sets the wait flags.
; Carry set means at least one of the four record words is still active.

        org     $00ff2008

finish_task              equ     $00ff52f2
test_record_words        equ     $00ff5e20
script_wait              equ     $00ffc414

wait_script_record_words:
        bsr.w   test_record_words
        bcc.w   resume_script
        rts

resume_script:
        clr.b   script_wait.l
        bra.w   finish_task
