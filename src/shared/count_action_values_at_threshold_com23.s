; Count action values that reach a threshold.
; COM_23.P [0x6774,0x67F2); 126 bytes in 2 overlays.
; Clear a 32-byte result buffer. For each action value at $FFC71C,
; increment nonzero values and accumulate helper results when the value
; equals six and the total is below the threshold at $FFC3D1. Count
; results at or above the threshold and publish the count at $FFC3D2.
; The matched COM_23 action path publishes the threshold. Bounds and
; the helper behavior remain unproven.

        org     $00ff6774

action_result_buffer           equ     $00ffc356
action_values                  equ     $00ffc71c
action_value_count             equ     $00ffc3da
action_threshold               equ     $00ffc3d1
matching_value_count           equ     $00ffc3d2
bounded_value_helper           equ     $00ff39ba

count_action_values_at_threshold_com23:
        ; Clear the result buffer and set up the action-value scan.
        lea.l     action_result_buffer.l,a2
        move.w    #$f,d0
count_action_values_at_threshold_com23_clear_result_word:
        clr.w     (a2)+
        dbra      d0,count_action_values_at_threshold_com23_clear_result_word
        lea.l     action_result_buffer.l,a2
        lea.l     action_values.l,a3
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
count_action_values_at_threshold_com23_next_action_value:
        ; Convert the next input and accumulate eligible helper values.
        move.b    (a3)+,d0
        addq.b    #$1,d0
        cmpi.b    #$1,d0
        bne.b     count_action_values_at_threshold_com23_add_action_value
        clr.b     (a2)+
        bra.b     count_action_values_at_threshold_com23_advance_value
count_action_values_at_threshold_com23_add_action_value:
        add.b     d0,(a2)
        move.b    (a2),d1
        cmp.b     action_threshold.l,d1
        bcc.b     count_action_values_at_threshold_com23_advance_result
        cmpi.b    #$6,d0
        bne.b     count_action_values_at_threshold_com23_advance_result
        move.w    #$6,d0
        bsr.w     bounded_value_helper
        addq.b    #$1,d0
        bra.b     count_action_values_at_threshold_com23_add_action_value
count_action_values_at_threshold_com23_advance_result:
        addq.l    #$1,a2
count_action_values_at_threshold_com23_advance_value:
        dbra      d4,count_action_values_at_threshold_com23_next_action_value
        ; Count results that meet the threshold.
        lea.l     action_result_buffer.l,a2
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
        clr.w     d5
count_action_values_at_threshold_com23_count_result:
        move.b    (a2)+,d0
        cmp.b     action_threshold.l,d0
        bcs.b     count_action_values_at_threshold_com23_advance_count
        addq.w    #$1,d5
count_action_values_at_threshold_com23_advance_count:
        dbra      d4,count_action_values_at_threshold_com23_count_result
        move.w    d5,matching_value_count.l
        rts

count_action_values_at_threshold_com23_end:
        ifne    count_action_values_at_threshold_com23_end-count_action_values_at_threshold_com23-$7e
        fail    "count_action_values_at_threshold_com23 size changed"
        endif
