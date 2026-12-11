 ; Wait for the script-stream completion flag and end the record task.
 ; COM_10.P [0x1C88,0x1CA2); identical in 30 callback copies.
 ; The matched script-stream task writes the same completion flag.

        org     $00ff1c88

script_result           equ $00ffcdb2
input_active            equ $00ffc414
finish_record_task      equ $00ff3ca8

wait_script_completion_flag_com10:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
