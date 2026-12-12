; COM_50.P +$18C6 | 1 mapped registration(s).
; The producer backs up the script cursor and sets the release latch.
; Clear both the script wait and the latch when all buttons are up.

        org     $00ff18c6

finish_task              equ     $00ff3cf8
held_buttons             equ     $00ffc3f8
script_wait              equ     $00ffc414
release_latch            equ     $00ffce74

wait_script_input_release:
        tst.b   held_buttons.l
        beq.b   resume_script
        rts

resume_script:
        clr.b   script_wait.l
        clr.w   release_latch.l
        bra.w   finish_task
