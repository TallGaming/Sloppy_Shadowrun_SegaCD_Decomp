; Calculate the action value from actor attributes and category adjustments.
; COM_70.P at +$58F0. A0 points to the task record.
; Keep each intervening helper or table in the original image.

        org     $00ff58f0

mode_three_bonus                       equ     $0021aafc
base_bonus                             equ     $0021aafe
choice_type                            equ     $0021ab04
scale_mode                             equ     $0021ab06
scale_factor                           equ     $0021ab07
skip_extra_bonus                       equ     $0021ab2b
scale_input                            equ     $0021abea
action_mode                            equ     $0021abec
action_value                           equ     $0021abf0
reduce_value                           equ     $0021ac18
extra_bonus                            equ     $0021ad4c
subtotal                               equ     $00ffcf86
first_term_or_penalty                  equ     $00ffcf88
second_term                            equ     $00ffcf8a
third_term                             equ     $00ffcf8c
fourth_term                            equ     $00ffcf8e
sum_record_entry_values                equ     $00ffa6ee
test_record_category_id                equ     $00ffa724
prepare_record_field_5d_lookup         equ     $00ffa776
com_70_lookup_selected_record_metric_a7cc equ     $00ffa7cc
com_70_lookup_record_value_by_state_a7e0 equ     $00ffa7e0
compute_selected_state_index           equ     $00ffa80a
com_70_sum_record_attribute_table_pair_a826 equ     $00ffa826
existing_mode_four_calculation         equ     $00ffac92

        ; Only modes 1 through 4 select a calculation. Other values return unchanged.
com_70_compute_actor_action_value_58f0:
        cmpi.w   #$1,action_mode.l
        beq.w    modes_one_and_two
        cmpi.w   #$2,action_mode.l
        beq.w    modes_one_and_two
        cmpi.w   #$3,action_mode.l
        beq.w    mode_three
        cmpi.w   #$4,action_mode.l
        beq.w    existing_mode_four_calculation
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    20390

        ; Choice type seven bypasses scaling. Other choices use the scale mode.
modes_one_and_two:
        move.w   #$4,base_bonus.l
        clr.w    d1
        cmpi.b   #$7,choice_type.l
        beq.b    collect_actor_terms
        cmpi.b   #$2,scale_mode.l
        beq.b    triple_incremented_input
        cmpi.b   #$3,scale_mode.l
        beq.b    multiply_by_factor
        cmpi.b   #$1,scale_mode.l
        bne.b    collect_actor_terms
        move.w   #$1,d1
        mulu.w   scale_input.l,d1
        bra.b    collect_actor_terms

triple_incremented_input:
        move.w   #$3,d1
        move.w   scale_input.l,d2
        addq.w   #$1,d2
        mulu.w   d2,d1
        bra.b    collect_actor_terms

multiply_by_factor:
        move.w   scale_input.l,d1
        addq.w   #$1,d1
        clr.w    d2
        move.b   scale_factor.l,d2
        mulu.w   d2,d1

        ; Keep the four terms separate until the byte subtraction is clamped.
collect_actor_terms:
        move.w   d1,subtotal.l
        bsr.w    com_70_lookup_record_value_by_state_a7e0
        move.w   d1,first_term_or_penalty.l
        bsr.w    com_70_lookup_selected_record_metric_a7cc
        move.w   d1,second_term.l
        bsr.w    compute_selected_state_index
        move.w   d1,third_term.l
        bsr.w    com_70_sum_record_attribute_table_pair_a826
        move.w   d1,fourth_term.l
        bsr.w    sum_record_entry_values
        move.w   subtotal.l,d0
        sub.b    d1,d0
        bpl.b    add_terms
        clr.w    d0

add_terms:
        add.w    first_term_or_penalty.l,d0
        add.w    second_term.l,d0
        add.w    third_term.l,d0
        add.w    fourth_term.l,d0
        add.w    base_bonus.l,d0
        tst.b    skip_extra_bonus.l
        bne.b    choose_category_penalty
        add.w    extra_bonus.l,d0

        ; Test category ten first. The selected record field controls its penalty.
choose_category_penalty:
        move.w   d0,subtotal.l
        move.w   #$a,d1
        bsr.w    test_record_category_id
        bcs.b    check_remaining_categories
        move.w   #$2,first_term_or_penalty.l
        bsr.w    prepare_record_field_5d_lookup
        tst.w    d1
        bne.b    apply_penalty
        move.w   #$1,first_term_or_penalty.l
        move.w   #$9,d1
        bsr.w    test_record_category_id
        bcc.b    apply_penalty

check_remaining_categories:
        move.w   #$1,first_term_or_penalty.l
        move.w   #$8,d1
        bsr.w    test_record_category_id
        bcc.b    apply_penalty
        move.w   #$7,d1
        bsr.w    test_record_category_id
        bcc.b    apply_penalty
        clr.w    first_term_or_penalty.l

apply_penalty:
        move.w   subtotal.l,d0
        sub.w    first_term_or_penalty.l,d0
        bpl.b    apply_reduction
        clr.w    d0

apply_reduction:
        tst.w    reduce_value.l
        beq.b    test_minimum
        subq.w   #$1,d0

        ; Use two for a nonpositive word or a low byte of one.
test_minimum:
        tst.w    d0
        beq.b    set_minimum
        bmi.b    set_minimum
        cmpi.b   #$1,d0
        bne.b    store_result

set_minimum:
        move.w   #$2,d0

store_result:
        move.w   d0,action_value.l
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    320

        ; Combine the record terms and mode bonus. Enforce a minimum of two.
mode_three:
        clr.w    d2
        bsr.w    com_70_lookup_record_value_by_state_a7e0
        lsr.w    #$1,d1
        add.w    d1,d2
        bsr.w    com_70_sum_record_attribute_table_pair_a826
        add.w    d1,d2
        add.w    mode_three_bonus.l,d2
        tst.w    d2
        bmi.b    minimum_mode_three
        cmpi.w   #$2,d2
        bcc.b    store_mode_three

minimum_mode_three:
        move.w   #$2,d2

store_mode_three:
        move.w   d2,action_value.l
        rts
