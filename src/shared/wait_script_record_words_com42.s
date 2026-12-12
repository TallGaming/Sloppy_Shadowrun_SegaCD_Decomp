; COM_42.P +$1B92 | 6 mapped registration(s).
; The script handler backs up its cursor and sets the wait flags.
; Carry set means at least one of the four record words is still active.

        org     $00ff1b92

finish_task              equ     $00ff36ac
test_record_words        equ     $00ff41a8
script_wait              equ     $00ffba14

wait_script_record_words:
        bsr.w   test_record_words
        bcc.w   resume_script
        rts

resume_script:
        clr.b   script_wait.l
        bra.w   finish_task
