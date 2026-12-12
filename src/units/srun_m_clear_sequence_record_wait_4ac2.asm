; SRUN_M.PRG +$4AC2 | 1 mapped registration(s).
; The local sequence controller registers this task for a record group.
; Keep the sequence busy until all four record words are zero.

        org     $00ff4ac2

finish_task              equ     $00ff52f2
test_record_words        equ     $00ff5e20
sequence_busy            equ     $00ffceb0

clear_sequence_record_wait:
        bsr.w   test_record_words
        bcc.b   release_sequence
        rts

release_sequence:
        clr.b   sequence_busy.l
        bra.w   finish_task
