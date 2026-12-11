; Wait for the script completion flag in COM_23 and COM_24.
; The mapped script producer registers this task and rewinds the cursor.
; Clear the flag and finish the record task when completion is signaled.

        org     $00ff1f9e

script_result           equ $00ffc2b2
input_active            equ $00ffb914
finish_record_task      equ $00ff3108

wait_script_completion_flag_com23:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
