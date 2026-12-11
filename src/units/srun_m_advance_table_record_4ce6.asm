; Advance the table-selected record registered by SRUN_M +$4C90.
; The matched word-pattern helper consumes the current task value.

        org     $00ff4ce6

fill_word_pattern       equ $00ff4d24
record_flags            equ $00ffc3eb
record_buffer           equ $00ffc49c
record_cursor           equ $00ffc44c
record_mode             equ $00ffc44a
record_ready            equ $00ffceb0
wait_record_task        equ $00ff5334
finish_record_task      equ $00ff52f2

srun_m_advance_table_record_4ce6:
        bsr.w   fill_word_pattern
        subq.w  #4,$26(a0)
        bmi.b   .finish
        rts
.finish:
        andi.b  #$fc,record_flags.l
        move.l  #0,record_buffer.l
        move.l  #0,record_cursor.l
        move.w  #0,record_mode.l
        bsr.w   wait_record_task
        clr.b   record_ready.l
        bra.w   finish_record_task
