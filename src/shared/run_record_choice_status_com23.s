; Handle actor choices, move between rows and redistribute record values.
; COM_23.P at +$6F56. A0 points to the task record.
; Keep each intervening helper or table in the original image.

        org     $00ff6f56

pressed_buttons                        equ     $00ffb8f9
option_indices                         equ     $00ffc326
selected_actor                         equ     $00ffc3b4
attribute_index                        equ     $00ffc61c
first_pool                             equ     $00ffc6fc
second_pool                            equ     $00ffc6fd
edited_attributes                      equ     $00ffc6fe
finish_choice_task                     equ     $00ff3108
wait_for_timer_or_save_continuation    equ     $00ff314a
transfer_panel_frame                   equ     $00ff344c
helper_36da                            equ     $00ff36da
helper_3bb0                            equ     $00ff3bb0
helper_5cfe                            equ     $00ff5cfe
helper_5ddc                            equ     $00ff5ddc
prepare_record_choice_resource_slots_com23 equ     $00ff6daa
find_nonzero_choice_ahead              equ     $00ff732a
build_record_choice_display_list_com23 equ     $00ff7352
queue_record_status_code_9103_com23    equ     $00ff73ce
queue_record_status_code_9203_com23    equ     $00ff73dc
select_choice_command_28_0             equ     $00ff73ea
select_choice_command_28_1             equ     $00ff73ee
select_choice_command_29_0             equ     $00ff73f4
select_choice_command_29_1             equ     $00ff73f8
queue_record_status_1a                 equ     $00ff7420
copy_record_status_entry_com23         equ     $00ff742c
draw_selected_record_type_fields_com23_7648 equ     $00ff7648
draw_selected_record_details_com23     equ     $00ff77dc
draw_selected_record_attributes_com23  equ     $00ff79cc

run_record_choice_status_com23:
        bsr.w    select_choice_command_28_0

        ; The initializer enters here. Read cancel, confirm and the two row controls.
poll_main_choice:
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.b    main_cancel
        btst.l   #$6,d0
        bne.w    main_confirm
        move.b   $ffb8fa.l,d0
        btst.l   #$0,d0
        bne.w    main_previous
        btst.l   #$1,d0
        bne.w    main_next
        rts

main_cancel:
        andi.b   #$bf,$ffb8e1.l
        clr.w    $ffc6fa.l
        bsr.w    wait_for_timer_or_save_continuation
        lea.l    $220000.l,a1
        move.w   #$0,d0
        move.w   #$2000,d1
        bsr.w    transfer_panel_frame
        move.w   #$4,d0
        bsr.w    helper_36da
        bsr.w    helper_5ddc
        bsr.w    prepare_record_choice_resource_slots_com23
        bsr.w    wait_for_timer_or_save_continuation
        move.l   $ffc606.l,$ffb99c.l
        move.l   $ffc60a.l,$ffb94c.l
        bsr.w    helper_5cfe
        move.w   #$8b00,d0
        bsr.w    helper_36da
        bsr.w    wait_for_timer_or_save_continuation
        lea.l    $200200.l,a1
        move.w   #$6800,d0
        move.w   #$1680,d1
        bsr.w    transfer_panel_frame
        bsr.w    wait_for_timer_or_save_continuation
        movea.l  $ffc6ea.l,a2
        move.b   #$0,d0
        bsr.w    helper_3bb0
        movea.l  $ffc6ee.l,a2
        move.b   #$1,d0
        bsr.w    helper_3bb0
        movea.l  $ffc6f2.l,a2
        move.b   #$2,d0
        bsr.w    helper_3bb0
        movea.l  $ffc6f6.l,a2
        move.b   #$3,d0
        bsr.w    helper_3bb0
        bsr.w    wait_for_timer_or_save_continuation
        ori.b    #$40,$ffb8e1.l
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
        andi.b   #$bf,$ffb8e1.l
        bsr.w    wait_for_timer_or_save_continuation
        move.w   #$1,d0
        bsr.w    helper_36da
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    draw_selected_record_attributes_com23
        bsr.w    select_choice_command_29_0
        bsr.w    wait_for_timer_or_save_continuation
        ori.b    #$40,$ffb8e1.l

poll_details:
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.b    cancel_details
        btst.l   #$6,d0
        bne.w    choose_list
        move.b   $ffb8fa.l,d0
        btst.l   #$0,d0
        bne.w    previous_detail
        btst.l   #$1,d0
        bne.w    next_detail
        rts

cancel_details:
        andi.b   #$bf,$ffb8e1.l
        bsr.w    wait_for_timer_or_save_continuation
        move.w   #$0,d0
        bsr.w    helper_36da
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    draw_selected_record_details_com23
        bsr.w    wait_for_timer_or_save_continuation
        ori.b    #$40,$ffb8e1.l
        bra.w    run_record_choice_status_com23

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
        move.l   #$ffb680,$3c(a0)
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
        move.l   #$ffb6b0,$3c(a0)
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
        move.l   #$ffb6c0,$3c(a0)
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
        move.w   #$c506,$ffc2ac.l
        move.b   #$16,$ffc2ae.l
        move.b   #$8,$ffc2af.l
        move.w   #$9303,d0
        bsr.w    helper_36da
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    build_record_choice_display_list_com23
        bsr.w    queue_record_status_code_9103_com23
        bsr.w    wait_for_timer_or_save_continuation
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.b    close_list
        btst.l   #$6,d0
        bne.w    apply_choice
        move.b   $ffb8fa.l,d0
        btst.l   #$0,d0
        bne.w    previous_row
        btst.l   #$1,d0
        bne.w    next_row
        rts

close_list:
        move.w   #$8103,d0
        bsr.w    helper_36da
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
        bsr.w    draw_selected_record_attributes_com23
        bra.b    close_list

previous_row:
        tst.w    $1c(a0)
        beq.b    scroll_up
        bsr.w    queue_record_status_code_9203_com23
        subq.w   #$1,$1c(a0)
        bsr.w    queue_record_status_code_9103_com23
        rts

scroll_up:
        move.w   $1a(a0),d0
        cmp.w    $16(a0),d0
        beq.b    continue_72ea
        subq.w   #$1,d0
        move.w   d0,$1a(a0)
        bsr.w    build_record_choice_display_list_com23
        bsr.w    queue_record_status_code_9103_com23

continue_72ea:
        rts

next_row:
        clr.w    d0
        move.b   $2d(a0),d0
        beq.b    keep_row
        subq.w   #$1,d0
        cmp.w    $1c(a0),d0
        beq.b    scroll_down
        bsr.w    queue_record_status_code_9203_com23
        addq.w   #$1,$1c(a0)
        bsr.w    queue_record_status_code_9103_com23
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
        bsr.w    build_record_choice_display_list_com23
        bsr.w    queue_record_status_code_9103_com23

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
        move.b   $6f(a1),$ffc6ff.l
        move.b   $70(a1),$ffc700.l
        move.b   $71(a1),$ffc701.l
        move.b   $72(a1),$ffc702.l
        clr.w    d1
        move.b   $7a(a1),d1
        cmpi.b   #$4,d1
        bcs.b    use_bounded_count
        clr.w    d1

use_bounded_count:
        lsl.w    #$1,d1
        lea.l    $ff7640.l,a2
        clr.w    d0
        move.b   (a2,d1.w),d0
        clr.w    d2
        move.b   $1(a2,d1.w),d2
        move.w   d2,$1c(a0)
        bsr.w    helper_36da
        clr.w    attribute_index.l
        bsr.w    queue_record_status_1a
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    wait_for_timer_or_save_continuation
        bsr.w    draw_selected_record_type_fields_com23_7648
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
        bsr.w    copy_record_status_entry_com23
        move.w   attribute_index.l,d0
        subq.w   #$1,d0
        bpl.b    continue_75ca
        move.w   $1c(a0),d0
        subq.w   #$1,d0

continue_75ca:
        move.w   d0,attribute_index.l
        bra.w    queue_record_status_1a

next_attribute:
        bsr.w    copy_record_status_entry_com23
        move.w   attribute_index.l,d0
        addq.w   #$1,d0
        cmp.w    $1c(a0),d0
        bcs.b    continue_75e8
        clr.w    d0

continue_75e8:
        move.w   d0,attribute_index.l
        bra.w    queue_record_status_1a

        ; Write both pools and the five attributes back to the selected actor.
commit_attributes:
        movea.l  selected_actor.l,a1
        move.b   first_pool.l,$6c(a1)
        move.b   second_pool.l,$6d(a1)
        move.b   edited_attributes.l,$6e(a1)
        move.b   $ffc6ff.l,$6f(a1)
        move.b   $ffc700.l,$70(a1)
        move.b   $ffc701.l,$71(a1)
        move.b   $ffc702.l,$72(a1)

close_editor:
        move.w   #$19,d0
        bsr.w    helper_36da
        bsr.w    wait_for_timer_or_save_continuation
        bra.w    run_record_choice_status_com23

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    278

        ; Return a point to the pool for this row. Reject an empty field.
return_point:
        lea.l    edited_attributes.l,a1
        move.w   attribute_index.l,d0
        move.b   (a1,d0.w),d1
        bne.b    continue_776a
        rts

continue_776a:
        subq.b   #$1,d1
        move.b   d1,(a1,d0.w)
        cmpi.w   #$2,attribute_index.l
        bcs.b    continue_7782
        addq.b   #$1,second_pool.l
        bra.b    continue_7788

continue_7782:
        addq.b   #$1,first_pool.l

continue_7788:
        bra.w    draw_selected_record_type_fields_com23_7648

        ; Check the pool before increasing the selected value.
spend_point:
        lea.l    edited_attributes.l,a1
        move.w   attribute_index.l,d0
        cmpi.w   #$2,d0
        bcs.b    continue_77b0
        tst.b    second_pool.l
        bne.b    continue_77a8
        rts

continue_77a8:
        subq.b   #$1,second_pool.l
        bra.b    continue_77c0

continue_77b0:
        tst.b    first_pool.l
        bne.b    continue_77ba
        rts

continue_77ba:
        subq.b   #$1,first_pool.l

continue_77c0:
        addq.b   #$1,(a1,d0.w)
        bra.w    draw_selected_record_type_fields_com23_7648
