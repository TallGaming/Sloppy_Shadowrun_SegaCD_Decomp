; Calculate a record action value for COM_42 through COM_44.
; COM_42.P [0x9B70,0x9CCC); 348 bytes in 3 overlays.
; The action dispatcher at +$4F5C selects the record, prepares its grid
; search, then calls this routine. It chooses a threshold table value,
; combines helper results and publishes a minimum of one at $FFC4D0.
; The same dispatcher and range setup tie the inputs to record/grid state.
; Table bounds, divisors and helper effects remain unproven.

        org     $00ff9b70

acting_record                equ     $00ffc4ba
action_input                 equ     $00ffc540
action_kind                  equ     $00ffc548
action_mode                  equ     $00ffc54c
action_factor                equ     $00ffc4ca
action_scale                 equ     $00ffc552
selected_base_value          equ     $00ffc558
adjust_result_flag           equ     $00ffc53a
action_result                equ     $00ffc4d0
action_threshold_table       equ     $00ff97aa
query_action_adjustment      equ     $00ff99a2
action_term_a               equ     $00ff99de
action_term_b               equ     $00ff99f6
action_term_c               equ     $00ff9a0a
action_term_d               equ     $00ff9a14
conditional_action_adjustment equ     $00ff98f0

calculate_record_action_value_com42:
        ; Normalize selected action inputs and choose a threshold table row.
        movea.l   acting_record.l,a1
        move.w    action_input.l,d3
        move.w    action_kind.l,d2
        cmpi.w    #$d,d2
        beq.b     .normalize_input
        cmpi.w    #$e,d2
        bne.b     .select_threshold
.normalize_input:
        andi.l    #$ffff,d3
        clr.w     d0
        move.b    $42(a1),d0
        divu.w    d0,d3
.select_threshold:
        lsl.w     #$3,d2
        lea.l     action_threshold_table.l,a2
        adda.w    d2,a2
        addq.l    #$6,a2
        cmp.b     (a2),d3
        bcc.b     .base_value_selected
        subq.l    #$2,a2
        cmp.b     (a2),d3
        bcc.b     .base_value_selected
        subq.l    #$2,a2
        cmp.b     (a2),d3
        bcc.b     .base_value_selected
        subq.l    #$2,a2
.base_value_selected:
        ; Save the selected base value and calculate the mode contribution.
        clr.w     d0
        move.b    $1(a2),d0
        move.w    d0,selected_base_value.l
        clr.w     d2
        move.w    action_kind.l,d0
        cmpi.w    #$d,d0
        beq.w     .apply_terms
        cmpi.w    #$e,d0
        beq.w     .apply_terms
        cmpi.w    #$8,d0
        beq.w     .apply_terms
        cmpi.w    #$f,d0
        beq.w     .apply_terms
        cmpi.w    #$10,d0
        beq.w     .apply_terms
        cmpi.w    #$2,action_mode.l
        beq.b     .three_units
        cmpi.w    #$3,action_mode.l
        beq.b     .scaled_units
        cmpi.w    #$1,action_mode.l
        bne.b     .first_penalty
        move.w    #$1,d2
        mulu.w    action_factor.l,d2
        bra.b     .first_penalty
.three_units:
        move.w    #$3,d2
        mulu.w    action_factor.l,d2
        bra.b     .first_penalty
.scaled_units:
        move.w    action_factor.l,d2
        addq.w    #$1,d2
        mulu.w    action_scale.l,d2
.first_penalty:
        ; Subtract the first two queried adjustments, clamping at zero.
        move.b    #$1,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     .second_penalty
        clr.w     d2
.second_penalty:
        move.b    #$2,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     .apply_terms
        clr.w     d2
.apply_terms:
        ; Add helper results and apply the remaining queried adjustments.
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
        beq.b     .fifth_penalty
        bsr.w     conditional_action_adjustment
        sub.w     d1,d2
        bpl.b     .fourth_penalty
        clr.w     d2
        bra.b     .fifth_penalty
.fourth_penalty:
        move.b    #$4,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     .fifth_penalty
        clr.w     d2
.fifth_penalty:
        move.b    #$5,d1
        bsr.w     query_action_adjustment
        sub.w     d1,d2
        bpl.b     .combine_values
        clr.w     d2
.combine_values:
        ; Combine the components, apply the flag and enforce the minimum.
        move.w    selected_base_value.l,d0
        add.w     d2,d0
        tst.w     adjust_result_flag.l
        beq.b     .check_minimum
        cmpi.w    #$1,d0
        beq.b     .check_minimum
        subq.w    #$1,d0
.check_minimum:
        tst.w     d0
        beq.b     .set_minimum
        bpl.b     .publish_result
.set_minimum:
        move.w    #$1,d0
.publish_result:
        move.w    d0,action_result.l
        rts

calculate_record_action_value_com42_end:
        ifne    calculate_record_action_value_com42_end-calculate_record_action_value_com42-$15c
        fail    "calculate_record_action_value_com42 size changed"
        endif
