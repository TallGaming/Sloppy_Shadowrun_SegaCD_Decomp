; Handle actor choices, move between rows and redistribute record values.
; COM_42.P at +$73B4. A0 points to the task record.
; Keep each intervening helper or table in the original image.

        org     $00ff73b4

pressed_buttons                        equ     $00ffb9f9
option_indices                         equ     $00ffc426
selected_actor                         equ     $00ffc4b4
attribute_index                        equ     $00ffc71c
first_pool                             equ     $00ffc796
second_pool                            equ     $00ffc797
edited_attributes                      equ     $00ffc798
finish_choice_task                     equ     $00ff36ac
wait_for_timer_or_save_continuation    equ     $00ff36ee
transfer_panel_frame                   equ     $00ff39ee
helper_3c7c                            equ     $00ff3c7c
helper_6170                            equ     $00ff6170
helper_624e                            equ     $00ff624e
prepare_record_resource_choices_com42_7208 equ     $00ff7208
find_nonzero_choice_ahead              equ     $00ff7740
build_record_choice_display_list_com42 equ     $00ff7768
queue_record_status_code_9103_com42_77e4 equ     $00ff77e4
queue_record_status_code_9203_com42_77f2 equ     $00ff77f2
select_choice_command_28_0             equ     $00ff7800
select_choice_command_28_1             equ     $00ff7804
select_choice_command_29_0             equ     $00ff780a
select_choice_command_29_1             equ     $00ff780e
prepare_record_status_table_com42_7836 equ     $00ff7836
copy_record_status_entry_com42         equ     $00ff7842
draw_selected_record_status            equ     $00ff7a5e
draw_selected_record_details_com42     equ     $00ff7bf2
draw_selected_action_record_fields     equ     $00ff7de2

run_record_choice_status_com42:
        bsr.w    select_choice_command_28_0

        ; The initializer enters here. Read cancel, confirm and the two row controls.
poll_main_choice:
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.b    main_cancel
        btst.l   #$6,d0
        bne.w    main_confirm
        btst.l   #$0,d0
        bne.w    main_previous
        btst.l   #$1,d0
        bne.w    main_next
        rts

main_cancel:
        andi.b   #$bf,$ffb9e1.l
        clr.w    $ffc794.l
        bsr.w    wait_for_timer_or_save_continuation
        lea.l    $220000.l,a1
        move.w   #$0,d0
        move.w   #$2000,d1
        bsr.w    transfer_panel_frame
        move.w   #$4,d0
        bsr.w    helper_3c7c
        bsr.w    helper_624e
        bsr.w    prepare_record_resource_choices_com42_7208
        bsr.w    wait_for_timer_or_save_continuation
        move.l   $ffc706.l,$ffba9c.l
        move.l   $ffc70a.l,$ffba4c.l
        bsr.w    helper_6170
        move.w   #$8b00,d0
        bsr.w    helper_3c7c
        bsr.w    wait_for_timer_or_save_continuation
        lea.l    $200200.l,a1
        move.w   #$6800,d0
        move.w   #$1680,d1
        bsr.w    transfer_panel_frame
        bsr.w    wait_for_timer_or_save_continuation
        ori.b    #$40,$ffb9e1.l
        bsr.w    wait_for_timer_or_save_continuation
        movea.l  $30(a0),a1
        clr.b    $2c(a1)
        bra.w    finish_choice_task

        ; Wrap the selection through the three main choices.
main_previous:
        bsr.w    select_choice_command_28_1
        move.b   $28(a0),d0
        subq.b   #$1,d0
        bpl.b    store_previous
        move.b   #$2,d0

store_previous:
        move.b   d0,$28(a0)
        bra.w    select_choice_command_28_0

main_next:
        bsr.w    select_choice_command_28_1
        move.b   $28(a0),d0
        addq.b   #$1,d0
        cmpi.b   #$3,d0
        bcs.b    store_next
        clr.b    d0

store_next:
        move.b   d0,$28(a0)
        bra.w    select_choice_command_28_0

        ; Use task byte +$28 to select details or the attribute editor.
main_confirm:
        cmpi.b   #$1,$28(a0)
        beq.w    open_details
        cmpi.b   #$2,$28(a0)
        beq.w    edit_attributes

open_details:
        andi.b   #$bf,$ffb9e1.l
        bsr.w    wait_for_timer_or_save_continuation
        move.w   #$1,d0
        bsr.w    helper_3c7c
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    draw_selected_action_record_fields
        bsr.w    select_choice_command_29_0
        bsr.w    wait_for_timer_or_save_continuation
        ori.b    #$40,$ffb9e1.l

poll_details:
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.b    cancel_details
        btst.l   #$6,d0
        bne.w    choose_list
        btst.l   #$0,d0
        bne.w    previous_detail
        btst.l   #$1,d0
        bne.w    next_detail
        rts

cancel_details:
        andi.b   #$bf,$ffb9e1.l
        bsr.w    wait_for_timer_or_save_continuation
        move.w   #$0,d0
        bsr.w    helper_3c7c
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    draw_selected_record_details_com42
        bsr.w    wait_for_timer_or_save_continuation
        ori.b    #$40,$ffb9e1.l
        bra.w    run_record_choice_status_com42

previous_detail:
        bsr.w    select_choice_command_29_1
        move.b   $29(a0),d0
        subq.b   #$1,d0
        andi.b   #$3,d0
        move.b   d0,$29(a0)
        bra.w    select_choice_command_29_0

next_detail:
        bsr.w    select_choice_command_29_1
        move.b   $29(a0),d0
        addq.b   #$1,d0
        andi.b   #$3,d0
        move.b   d0,$29(a0)
        bra.w    select_choice_command_29_0

        ; Byte +$29 selects the list descriptor, visible rows and cursor limits.
choose_list:
        cmpi.b   #$1,$29(a0)
        beq.w    alternate_list
        cmpi.b   #$2,$29(a0)
        beq.w    keep_choice
        cmpi.b   #$3,$29(a0)
        beq.w    last_list
        move.l   #$ffb780,$3c(a0)
        move.w   #$e200,$14(a0)
        move.w   #$1,$16(a0)
        move.w   #$24,$18(a0)
        move.w   #$1a,$12(a0)
        move.w   #$0,$1a(a0)
        clr.w    $1c(a0)
        move.w   #$0,$20(a0)
        move.w   #$52,$1e(a0)
        bra.w    open_list

alternate_list:
        move.l   #$ffb7b0,$3c(a0)
        move.w   #$e200,$14(a0)
        move.w   #$0,$16(a0)
        move.w   #$8,$18(a0)
        move.w   #$16,$12(a0)
        move.w   #$0,$1a(a0)
        clr.w    $1c(a0)
        move.w   #$4,$20(a0)
        move.w   #$53,$1e(a0)
        bra.w    open_list

keep_choice:
        rts

last_list:
        move.l   #$ffb7c0,$3c(a0)
        move.w   #$e200,$14(a0)
        move.w   #$0,$16(a0)
        move.w   #$b,$18(a0)
        move.w   #$16,$12(a0)
        move.w   #$0,$1a(a0)
        clr.w    $1c(a0)
        move.w   #$8,$20(a0)
        move.w   #$5c,$1e(a0)

open_list:
        clr.b    $2c(a0)
        move.w   #$c506,$ffc3ac.l
        move.b   #$16,$ffc3ae.l
        move.b   #$8,$ffc3af.l
        move.w   #$9303,d0
        bsr.w    helper_3c7c
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    build_record_choice_display_list_com42
        bsr.w    queue_record_status_code_9103_com42_77e4
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.b    close_list
        btst.l   #$6,d0
        bne.w    apply_choice
        move.b   $ffb9fa.l,d0
        btst.l   #$0,d0
        bne.w    previous_row
        btst.l   #$1,d0
        bne.w    next_row
        rts

close_list:
        move.w   #$8103,d0
        bsr.w    helper_3c7c
        bsr.w    wait_for_timer_or_save_continuation
        bra.w    poll_details

        ; Transfer one unit between the selected actor fields and refresh the panel.
apply_choice:
        tst.b    $2d(a0)
        beq.b    close_list
        lea.l    option_indices.l,a2
        move.w   $1c(a0),d0
        clr.w    d1
        move.b   (a2,d0.w),d1
        movea.l  $3c(a0),a1
        subq.b   #$1,(a1,d1.w)
        movea.l  selected_actor.l,a2
        adda.w   $1e(a0),a2
        move.b   (a2),d0
        move.b   d1,(a2)
        andi.w   #$ff,d0
        addq.b   #$1,(a1,d0.w)
        bsr.w    draw_selected_action_record_fields
        bra.b    close_list

previous_row:
        tst.w    $1c(a0)
        beq.b    scroll_up
        bsr.w    queue_record_status_code_9203_com42_77f2
        subq.w   #$1,$1c(a0)
        bsr.w    queue_record_status_code_9103_com42_77e4
        rts

scroll_up:
        move.w   $1a(a0),d0
        cmp.w    $16(a0),d0
        beq.b    continue_7700
        subq.w   #$1,d0
        move.w   d0,$1a(a0)
        bsr.w    build_record_choice_display_list_com42
        bsr.w    queue_record_status_code_9103_com42_77e4

continue_7700:
        rts

next_row:
        clr.w    d0
        move.b   $2d(a0),d0
        beq.b    keep_row
        subq.w   #$1,d0
        cmp.w    $1c(a0),d0
        beq.b    scroll_down
        bsr.w    queue_record_status_code_9203_com42_77f2
        addq.w   #$1,$1c(a0)
        bsr.w    queue_record_status_code_9103_com42_77e4
        rts

        ; Scroll only if another nonzero choice is available.
scroll_down:
        bsr.w    find_nonzero_choice_ahead
        bcs.b    keep_row
        move.w   $1a(a0),d0
        addq.w   #$4,d0
        cmp.w    $18(a0),d0
        bcc.b    keep_row
        addq.w   #$1,$1a(a0)
        bsr.w    build_record_choice_display_list_com42
        bsr.w    queue_record_status_code_9103_com42_77e4

keep_row:
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    466

        ; Stage the active actor values. Keep edits separate until confirmation.
edit_attributes:
        movea.l  selected_actor.l,a1
        move.b   $6c(a1),first_pool.l
        move.b   $6d(a1),second_pool.l
        move.b   $6e(a1),edited_attributes.l
        move.b   $6f(a1),$ffc799.l
        move.b   $70(a1),$ffc79a.l
        move.b   $71(a1),$ffc79b.l
        move.b   $72(a1),$ffc79c.l
        clr.w    d1
        move.b   $7a(a1),d1
        cmpi.b   #$4,d1
        bcs.b    use_bounded_count
        clr.w    d1

use_bounded_count:
        lsl.w    #$1,d1
        lea.l    $ff7a56.l,a2
        clr.w    d0
        move.b   (a2,d1.w),d0
        clr.w    d2
        move.b   $1(a2,d1.w),d2
        move.w   d2,$1c(a0)
        bsr.w    helper_3c7c
        clr.w    attribute_index.l
        bsr.w    prepare_record_status_table_com42_7836
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    draw_selected_record_status
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.w    close_editor
        btst.l   #$6,d0
        bne.w    commit_attributes
        btst.l   #$0,d0
        bne.w    previous_attribute
        btst.l   #$1,d0
        bne.w    next_attribute
        btst.l   #$2,d0
        bne.w    return_point
        btst.l   #$3,d0
        bne.w    spend_point
        rts

previous_attribute:
        bsr.w    copy_record_status_entry_com42
        move.w   attribute_index.l,d0
        subq.w   #$1,d0
        bpl.b    continue_79e0
        move.w   $1c(a0),d0
        subq.w   #$1,d0

continue_79e0:
        move.w   d0,attribute_index.l
        bra.w    prepare_record_status_table_com42_7836

next_attribute:
        bsr.w    copy_record_status_entry_com42
        move.w   attribute_index.l,d0
        addq.w   #$1,d0
        cmp.w    $1c(a0),d0
        bcs.b    continue_79fe
        clr.w    d0

continue_79fe:
        move.w   d0,attribute_index.l
        bra.w    prepare_record_status_table_com42_7836

        ; Write both pools and the five attributes back to the selected actor.
commit_attributes:
        movea.l  selected_actor.l,a1
        move.b   first_pool.l,$6c(a1)
        move.b   second_pool.l,$6d(a1)
        move.b   edited_attributes.l,$6e(a1)
        move.b   $ffc799.l,$6f(a1)
        move.b   $ffc79a.l,$70(a1)
        move.b   $ffc79b.l,$71(a1)
        move.b   $ffc79c.l,$72(a1)

close_editor:
        move.w   #$19,d0
        bsr.w    helper_3c7c
        bsr.w    wait_for_timer_or_save_continuation
        bra.w    run_record_choice_status_com42

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    278

        ; Return a point to the pool for this row. Reject an empty field.
return_point:
        lea.l    edited_attributes.l,a1
        move.w   attribute_index.l,d0
        move.b   (a1,d0.w),d1
        bne.b    continue_7b80
        rts

continue_7b80:
        subq.b   #$1,d1
        move.b   d1,(a1,d0.w)
        cmpi.w   #$2,attribute_index.l
        bcs.b    continue_7b98
        addq.b   #$1,second_pool.l
        bra.b    continue_7b9e

continue_7b98:
        addq.b   #$1,first_pool.l

continue_7b9e:
        bra.w    draw_selected_record_status

        ; Check the pool before increasing the selected value.
spend_point:
        lea.l    edited_attributes.l,a1
        move.w   attribute_index.l,d0
        cmpi.w   #$2,d0
        bcs.b    continue_7bc6
        tst.b    second_pool.l
        bne.b    continue_7bbe
        rts

continue_7bbe:
        subq.b   #$1,second_pool.l
        bra.b    continue_7bd6

continue_7bc6:
        tst.b    first_pool.l
        bne.b    continue_7bd0
        rts

continue_7bd0:
        subq.b   #$1,first_pool.l

continue_7bd6:
        addq.b   #$1,(a1,d0.w)
        bra.w    draw_selected_record_status
