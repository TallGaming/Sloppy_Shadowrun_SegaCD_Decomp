 ; Blink a script choice record while its parent remains active.
 ; SRUN_X.P [0x4226,0x4246). The script-stream task calls the
 ; initializer that installs this callback and links the parent record.

        org     $00ff4226

finish_script_task      equ $00ff2456

srun_x_blink_script_choice_record_4226:
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        beq.w   finish_script_task
        subq.b  #1,$22(a0)
        bne.b   .done
        move.b  #8,$22(a0)
        eori.b  #$80,$6(a0)
.done:
        rts
