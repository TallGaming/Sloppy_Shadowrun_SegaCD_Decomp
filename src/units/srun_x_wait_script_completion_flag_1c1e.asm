 ; Wait for the script-stream completion flag and end the record task.
 ; SRUN_X.P [0x1C1E,0x1C38); overlay-local callback.
 ; The matched script-stream task writes the same completion flag.

        org     $00ff1c1e

script_result           equ $00ffcdb2
input_active            equ $00ffc414
finish_record_task      equ $00ff2456

srun_x_wait_script_completion_flag_1c1e:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
