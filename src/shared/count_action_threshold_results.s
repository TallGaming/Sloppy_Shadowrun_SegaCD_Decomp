; Count action results that meet the selected threshold.
; COM_42.P [0x6BD2,0x6C50); 126 bytes in 6 overlays.
; The matched action-value routine publishes the threshold at $FFC4D0.
; This routine reads its low byte at $FFC4D1 and a list at $FFC7B6,
; builds values at $FFC456, then stores the count meeting that threshold
; at $FFC4D2. A helper supplies extra values for the repeated-six case.
; List bounds, helper behavior and result meanings are not established.

        org     $00ff6bd2

result_values                equ     $00ffc456
action_values                equ     $00ffc7b6
action_value_count           equ     $00ffc4da
threshold_low_byte           equ     $00ffc4d1
qualifying_count             equ     $00ffc4d2
extra_value_helper           equ     $00ff3f5c

count_action_threshold_results:
        ; Clear the output buffer before building one value per input.
        lea.l     result_values.l,a2
        move.w    #$f,d0
count_action_threshold_results_clear_values:
        clr.w     (a2)+
        dbra      d0,count_action_threshold_results_clear_values
        lea.l     result_values.l,a2
        lea.l     action_values.l,a3
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
count_action_threshold_results_next_action_value:
        ; Accumulate an input; a six may request another helper value.
        move.b    (a3)+,d0
        addq.b    #$1,d0
        cmpi.b    #$1,d0
        bne.b     count_action_threshold_results_add_action_value
        clr.b     (a2)+
        bra.b     count_action_threshold_results_next_input
count_action_threshold_results_add_action_value:
        add.b     d0,(a2)
        move.b    (a2),d1
        cmp.b     threshold_low_byte.l,d1
        bcc.b     count_action_threshold_results_advance_value
        cmpi.b    #$6,d0
        bne.b     count_action_threshold_results_advance_value
        move.w    #$6,d0
        bsr.w     extra_value_helper
        addq.b    #$1,d0
        bra.b     count_action_threshold_results_add_action_value
count_action_threshold_results_advance_value:
        addq.l    #$1,a2
count_action_threshold_results_next_input:
        dbra      d4,count_action_threshold_results_next_action_value
        ; Count output values that meet the threshold.
        lea.l     result_values.l,a2
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
        clr.w     d5
count_action_threshold_results_count_value:
        move.b    (a2)+,d0
        cmp.b     threshold_low_byte.l,d0
        bcs.b     count_action_threshold_results_next_count
        addq.w    #$1,d5
count_action_threshold_results_next_count:
        dbra      d4,count_action_threshold_results_count_value
        move.w    d5,qualifying_count.l
        rts

count_action_threshold_results_end:
        ifne    count_action_threshold_results_end-count_action_threshold_results-$7e
        fail    "count_action_threshold_results size changed"
        endif
