; Wait for the script completion flag in six COM overlays.
; The mapped script producer registers this task and rewinds the cursor.
; Clear the flag and finish the record task when completion is signaled.

        org     $00ff1f2a

script_result           equ $00ffc3b2
input_active            equ $00ffba14
finish_record_task      equ $00ff36ac

wait_script_completion_flag_com42:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
