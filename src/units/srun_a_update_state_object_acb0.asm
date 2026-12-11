; Update the state object registered by SRUN_A +$AC7E.
; A0 is the task record; its parent pointer is at +$30.
; The position table and the called helpers remain outside this unit.

        org     $00ffacb0

position_table          equ $00ffacf4
state_position_x        equ $00ffceb4
state_position_y        equ $00ffceb6
publish_state           equ $00ff42dc
play_state_event        equ $00ff4d22
finish_record_task      equ $00ff320e

srun_a_update_state_object_acb0:
        movea.l $30(a0),a1
        tst.w   $2c(a1)
        bne.w   .finish
        ; Cycle through the four position pairs.
        move.w  $2c(a0),d0
        addq.w  #1,d0
        andi.w  #3,d0
        move.w  d0,$2c(a0)
        lsl.w   #2,d0
        move.w  position_table(pc,d0.w),state_position_x.l
        move.w  position_table+2(pc,d0.w),state_position_y.l
        move.w  #$8f00,d0
        bra.w   publish_state
.finish:
        clr.w   $2c(a1)
        move.b  #$2a,d0
        bsr.w   play_state_event
        bra.w   finish_record_task
