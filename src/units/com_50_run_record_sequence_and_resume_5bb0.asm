; Call three record-task helpers and resume the saved continuation.
; The BSR return PC is removed from the stack, saved at A0+$38 and
; published at A0+$02 before the final jump. The final indirect target
; depends on the task; helper effects and task bounds remain unproven.

        org     $00ff5bb0

record_task_first_helper  equ $00ff2f94
record_task_second_helper equ $00ff01c0
record_task_third_helper  equ $00ff3d3a

com_50_run_record_sequence_and_resume_5bb0:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.w  #$1c,d0
        bsr.w   record_task_first_helper
        bsr.w   record_task_second_helper
        bsr.w   record_task_third_helper
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

com_50_run_record_sequence_and_resume_5bb0_end:
        ifne    com_50_run_record_sequence_and_resume_5bb0_end-com_50_run_record_sequence_and_resume_5bb0-$22
        fail    "record task continuation size changed"
        endif
