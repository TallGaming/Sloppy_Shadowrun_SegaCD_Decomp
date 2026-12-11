 ; Wait for the script-stream completion flag and end the record task.
 ; SRUN_M.PRG [0x238A,0x23A4); overlay-local callback.
 ; The matched script-stream task writes the same completion flag.

        org     $00ff238a

script_result           equ $00ffcdb2
input_active            equ $00ffc414
finish_record_task      equ $00ff52f2

srun_m_wait_script_completion_flag_238a:
        tst.w   script_result.l
        bne.b   .complete
        rts
.complete:
        clr.w   script_result.l
        clr.b   input_active.l
        bra.w   finish_record_task
