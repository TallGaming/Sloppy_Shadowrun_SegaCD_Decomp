; Update the record task registered by SRUN_A +$5172.
; A0 points to the task; its +$30 field points to the parent record.

        org     $00ff51b6

publish_state           equ $00ff42dc
finish_record_task      equ $00ff320e

srun_a_update_record_callback_51b6:
        movea.l $30(a0),a1
        tst.w   $2c(a1)
        bne.w   .finish
        move.w  #$8f00,d0
        bsr.w   publish_state
        rts
.finish:
        clr.w   $2c(a1)
        bra.w   finish_record_task
