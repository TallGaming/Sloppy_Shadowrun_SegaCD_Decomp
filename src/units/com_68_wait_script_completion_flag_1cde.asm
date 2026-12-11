 ; Wait for the script-stream completion flag and end the record task.
 ; COM_68.P [0x1CDE,0x1CF8); overlay-local callback.
 ; The matched script-stream task writes the same completion flag.

        org     $00ff1cde

script_result           equ $00ffcdb2
input_active            equ $00ffc414
finish_record_task      equ $00ff3edc

com_68_wait_script_completion_flag_1cde:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
