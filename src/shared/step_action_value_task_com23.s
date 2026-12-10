; Step the action-value task for COM_23.
; COM_23.P [0x66B6,0x671C); 102 bytes in 2 game images.
; Advance the task timer and use the shared action-value count to
; process the task values with an existing helper. The matched action
; value routine uses the same count. Bounds remain unproven.

        org     $00ff66b6

action_value_count             equ     $00ffc3da
process_action_value           equ     $00ff671c

step_action_value_task_com23:
        ; Advance the action-value task timer.
        subq.b    #$1,$23(a0)
        beq.b     step_action_value_task_com23_advance_timer
        rts
step_action_value_task_com23_advance_timer:
        move.b    $22(a0),$23(a0)
        addq.b    #$1,$22(a0)
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
        movea.l   a0,a2
        adda.l    #$40,a2
        clr.w     d5
step_action_value_task_com23_next_action_value:
        ; Process the next action value.
        cmpi.w    #$ffff,(a2)
        beq.b     step_action_value_task_com23_advance_value
        tst.b     $1(a2)
        bne.b     step_action_value_task_com23_check_action_value
        move.b    (a2),d1
        andi.b    #$3,d1
        beq.b     step_action_value_task_com23_advance_value
        bne.b     step_action_value_task_com23_adjust_action_value
step_action_value_task_com23_check_action_value:
        subq.b    #$1,$1(a2)
step_action_value_task_com23_adjust_action_value:
        move.b    (a2),d1
        addq.b    #$1,d1
        cmpi.b    #$18,d1
        bcs.b     step_action_value_task_com23_process_value
        clr.b     d1
step_action_value_task_com23_process_value:
        move.b    d1,(a2)
        bsr.w     process_action_value
        bra.b     step_action_value_task_com23_next_value
step_action_value_task_com23_advance_value:
        addq.w    #$1,d5
step_action_value_task_com23_next_value:
        addq.l    #$2,a2
        dbra      d4,step_action_value_task_com23_next_action_value
        cmp.w     $26(a0),d5
        bne.b     step_action_value_task_com23_done
        clr.w     $26(a0)
step_action_value_task_com23_done:
        rts

step_action_value_task_com23_end:
        ifne    step_action_value_task_com23_end-step_action_value_task_com23-$66
        fail    "step_action_value_task_com23 size changed"
        endif
