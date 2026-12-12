; State 7 runs two scheduled steps and waits for record byte $2C to clear.
; COM_23.P +$A022, COM_24.P +$A022

        org     $00ffa022

wait_task               equ     $00ff314a
first_step              equ     $00ffa0a2
second_step             equ     $00ffa0b8

wait_scene_action_seven:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  run_steps.l,2(a0)
run_steps:
        bsr.w   wait_task
        bsr.w   first_step
        bsr.w   wait_task
        bsr.w   wait_task
        bsr.w   second_step
        bsr.w   wait_task
        tst.b   $2c(a0)
        beq.b   .resume
        rts
.resume:
        move.w  #$0100,$22(a0)
        movea.l $38(a0),a2
        move.l  a2,2(a0)
        jmp     (a2)
