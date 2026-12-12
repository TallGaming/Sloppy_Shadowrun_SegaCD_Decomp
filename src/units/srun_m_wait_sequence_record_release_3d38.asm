; SRUN_M.PRG +$3D38 | 1 mapped registration(s).
; The table handler links this task to the sequence state.
; Keep the task until the record group releases the busy byte.

        org     $00ff3d38

finish_task              equ     $00ff52f2
sequence_busy            equ     $00ffceb0

wait_sequence_record_release:
        tst.b   sequence_busy.l
        beq.w   finish_task
        rts
