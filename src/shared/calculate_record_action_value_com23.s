; Calculate a record action value for COM_23 and COM_24.
; COM_23.P [0x8EE0,0x9044); 356 bytes in 2 overlays.
; The action dispatcher at +$4B60 calls this COM_23/24 variant.
; It reads the record and threshold table, then replaces the selected
; base with four, combines helper results and publishes a minimum of one.
; The COM_42 and COM_53 action-value variants are already matched.
; Table bounds, divisors and helper effects remain unproven.

        org     $00ff8ee0

acting_record                  equ     $00ffc3ba
action_input                   equ     $00ffc440
action_kind                    equ     $00ffc448
action_mode                    equ     $00ffc44c
action_factor                  equ     $00ffc3ca
action_scale                   equ     $00ffc452
selected_base_value            equ     $00ffc458
adjust_result_flag             equ     $00ffc43a
action_result                  equ     $00ffc3d0
action_threshold_table         equ     $00ff8b1a
query_action_adjustment        equ     $00ff8d12
action_term_a                  equ     $00ff8d4e
action_term_b                  equ     $00ff8d66
action_term_c                  equ     $00ff8d7a
action_term_d                  equ     $00ff8d84
conditional_action_adjustment  equ     $00ff8c60

calculate_record_action_value_com23:
        ; Normalize selected inputs and choose a threshold table row.
        movea.l   acting_record.l,a1
        move.w    action_input.l,d3
        move.w    action_kind.l,d2
        cmpi.w    #$d,d2
        beq.b     calculate_record_action_value_com23_normalize_input
        cmpi.w    #$e,d2
        bne.b     calculate_record_action_value_com23_select_threshold
calculate_record_action_value_com23_normalize_input:
        andi.l    #$ffff,d3
        clr.w     d0
        move.b    $42(a1),d0
        divu.w    d0,d3
calculate_record_action_value_com23_select_threshold:
        lsl.w     #$3,d2
        lea.l     action_threshold_table.l,a2
        adda.w    d2,a2
        addq.l    #$6,a2
        cmp.b     (a2),d3
        bcc.b     calculate_record_action_value_com23_base_value_selected
        subq.l    #$2,a2
        cmp.b     (a2),d3
        bcc.b     calculate_record_action_value_com23_base_value_selected
        subq.l    #$2,a2
        cmp.b     (a2),d3
        bcc.b     calculate_record_action_value_com23_base_value_selected
        subq.l    #$2,a2
calculate_record_action_value_com23_base_value_selected:
        ; Save the selected value, then replace it with the fixed value four.
        clr.w     d0
        move.b    $1(a2),d0
        move.w    d0,selected_base_value.l
        move.w    #$4,selected_base_value.l
        clr.w     d2
        move.w    action_kind.l,d0
        cmpi.w    #$d,d0
        beq.w     calculate_record_action_value_com23_apply_terms
        cmpi.w    #$e,d0
        beq.w     calculate_record_action_value_com23_apply_terms
        cmpi.w    #$8,d0
        beq.w     calculate_record_action_value_com23_apply_terms
        cmpi.w    #$f,d0
        beq.w     calculate_record_action_value_com23_apply_terms
        cmpi.w    #$10,d0
        beq.w     calculate_record_action_value_com23_apply_terms
        cmpi.w    #$2,action_mode.l
        beq.b     calculate_record_action_value_com23_three_units
        cmpi.w    #$3,action_mode.l
        beq.b     calculate_record_action_value_com23_scaled_units
        cmpi.w    #$1,action_mode.l
        bne.b     calculate_record_action_value_com23_first_penalty
        move.w    #$1,d2
        mulu.w    action_factor.l,d2
        bra.b     calculate_record_action_value_com23_first_penalty
calculate_record_action_value_com23_three_units:
        move.w    #$3,d2
        mulu.w    action_factor.l,d2
        bra.b     calculate_record_action_value_com23_first_penalty
calculate_record_action_value_com23_scaled_units:
        move.w    action_factor.l,d2
        addq.w    #$1,d2
        mulu.w    action_scale.l,d2
calculate_record_action_value_com23_first_penalty:
        ; Subtract queried adjustments and clamp each result at zero.
        move.b    #$1,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     calculate_record_action_value_com23_second_penalty
        clr.w     d2
calculate_record_action_value_com23_second_penalty:
        move.b    #$2,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     calculate_record_action_value_com23_apply_terms
        clr.w     d2
calculate_record_action_value_com23_apply_terms:
        ; Add helper results and apply the remaining adjustments.
        bsr.w     action_term_a
        add.w     d1,d2
        bsr.w     action_term_b
        add.w     d1,d2
        bsr.w     action_term_c
        add.w     d1,d2
        bsr.w     action_term_d
        add.w     d1,d2
        move.b    #$3,d1
        bsr.w     query_action_adjustment
        tst.w     d1
        beq.b     calculate_record_action_value_com23_fifth_penalty
        bsr.w     conditional_action_adjustment
        sub.w     d1,d2
        bpl.b     calculate_record_action_value_com23_fourth_penalty
        clr.w     d2
        bra.b     calculate_record_action_value_com23_fifth_penalty
calculate_record_action_value_com23_fourth_penalty:
        move.b    #$4,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     calculate_record_action_value_com23_fifth_penalty
        clr.w     d2
calculate_record_action_value_com23_fifth_penalty:
        move.b    #$5,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     calculate_record_action_value_com23_combine_values
        clr.w     d2
calculate_record_action_value_com23_combine_values:
        ; Combine the components, apply the flag and enforce the minimum.
        move.w    selected_base_value.l,d0
        add.w     d2,d0
        tst.w     adjust_result_flag.l
        beq.b     calculate_record_action_value_com23_check_minimum
        cmpi.w    #$1,d0
        beq.b     calculate_record_action_value_com23_check_minimum
        subq.w    #$1,d0
calculate_record_action_value_com23_check_minimum:
        tst.w     d0
        beq.b     calculate_record_action_value_com23_set_minimum
        bpl.b     calculate_record_action_value_com23_publish_result
calculate_record_action_value_com23_set_minimum:
        move.w    #$1,d0
calculate_record_action_value_com23_publish_result:
        move.w    d0,action_result.l
        rts

calculate_record_action_value_com23_end:
        ifne    calculate_record_action_value_com23_end-calculate_record_action_value_com23-$164
        fail    "calculate_record_action_value_com23 size changed"
        endif
