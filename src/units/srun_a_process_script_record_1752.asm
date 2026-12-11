; Process the word-pair task registered by SRUN_A +$16D4.
; A0 supplies the task record. The word-pair update helper remains separate.

        org     $00ff1752

wait_record_task        equ $00ff3250
update_word_pairs       equ $00ff1798
test_record_ready       equ $00ff4812
finish_record_task      equ $00ff320e
record_active           equ $00ffc414
record_flags            equ $00ffc3eb
record_buffer           equ $00ffc49c
record_cursor           equ $00ffc44c

srun_a_process_script_record_1752:
        bsr.w   wait_record_task
        bsr.w   update_word_pairs
        subi.w  #$800,$3a(a0)
        beq.b   .check_completion
        rts
.check_completion:
        addi.w  #$800,$3a(a0)
        bsr.w   wait_record_task
        bsr.w   update_word_pairs
        bsr.w   test_record_ready
        bcc.b   .finish
        rts
.finish:
        clr.b   record_active.l
        andi.b  #$fc,record_flags.l
        clr.l   record_buffer.l
        clr.l   record_cursor.l
        bra.w   finish_record_task
