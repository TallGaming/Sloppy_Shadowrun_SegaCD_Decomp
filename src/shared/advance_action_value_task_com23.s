; Advance an action-value task for COM_23.
; COM_23.P [0x6678,0x66B6); 62 bytes in 2 game images.
; Advance the task timer, iterate over the shared action-value count,
; and call the matched action-value frame helper. Record and list
; bounds remain unproven.

        org     $00ff6678

action_value_count             equ     $00ffc3da
draw_action_value_frame        equ     $00ff671c

advance_action_value_task_com23:
        ; Advance the action-value timer.
        subq.b    #$1,$23(a0)
        beq.b     advance_action_value_task_com23_advance_timer
        rts
advance_action_value_task_com23_advance_timer:
        move.b    $22(a0),$23(a0)
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
        movea.l   a0,a2
        adda.l    #$40,a2
advance_action_value_task_com23_next_action_value:
        ; Process the next action value.
        cmpi.w    #$ffff,(a2)
        beq.b     advance_action_value_task_com23_advance_value
        move.b    (a2),d1
        addq.b    #$1,d1
        cmpi.b    #$18,d1
        bcs.b     advance_action_value_task_com23_draw_action_value
        clr.b     d1
advance_action_value_task_com23_draw_action_value:
        move.b    d1,(a2)
        bsr.w     draw_action_value_frame
advance_action_value_task_com23_advance_value:
        addq.l    #$2,a2
        dbra      d4,advance_action_value_task_com23_next_action_value
        rts

advance_action_value_task_com23_end:
        ifne    advance_action_value_task_com23_end-advance_action_value_task_com23-$3e
        fail    "advance_action_value_task_com23 size changed"
        endif
