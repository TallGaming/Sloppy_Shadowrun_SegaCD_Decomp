 ; Wait for the script-stream completion flag and end the record task.
 ; SRUN_A.P [0x201C,0x2036); overlay-local callback.
 ; The matched script-stream task writes the same completion flag.

        org     $00ff201c

script_result           equ $00ffcdb2
input_active            equ $00ffc414
finish_record_task      equ $00ff320e

srun_a_wait_script_completion_flag_201c:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
