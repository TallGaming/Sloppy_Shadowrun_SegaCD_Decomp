; Save the active panel state and process actor option and attribute input.
; COM_68.P at +$6AD6. A0 points to the task record.
; Keep each intervening helper or table in the original image.

        org     $00ff6ad6

selected_actor                         equ     $0021abd4
pressed_buttons                        equ     $00ffc3f9
saved_panel_pointer                    equ     $00ffcec2
saved_panel_state                      equ     $00ffcec6
option_result                          equ     $00ffced8
first_pool                             equ     $00ffcf88
second_pool                            equ     $00ffcf89
edited_attributes                      equ     $00ffcf8a
append_word_to_16_slot_queue           equ     $00ff31e8
copy_and_mark_display_slot             equ     $00ff36a6
finish_panel_task                      equ     $00ff3edc
yield_panel_task                       equ     $00ff3f1e
transfer_panel_frame                   equ     $00ff41fa
convert_display_buffer_nibbles         equ     $00ff50b2
com_68_prepare_record_choice_resource_slots_679e equ     $00ff679e
com_68_record_value_dispatch_711e      equ     $00ff711e
show_editor_selection_com10            equ     $00ff729e
com_68_queue_selection_word_72a4       equ     $00ff72a4
com_68_start_panel_word_cycle_72b2     equ     $00ff72b2
helper_7326                            equ     $00ff7326
com_68_selected_record_fields_733a     equ     $00ff733a
publish_selected_record_category       equ     $00ff7570
com_68_update_selected_record_option_7580 equ     $00ff7580
com_68_exchange_selected_record_slot_75ca equ     $00ff75ca
helper_75fe                            equ     $00ff75fe
com_68_selected_record_triplet_index_7652 equ     $00ff7652
helper_76b6                            equ     $00ff76b6
com_68_selected_list_input_76fa        equ     $00ff76fa
helper_777c                            equ     $00ff777c
helper_7784                            equ     $00ff7784
helper_778c                            equ     $00ff778c
com_68_select_record_mode_three_7794   equ     $00ff7794
com_68_prepare_selected_record_task_77aa equ     $00ff77aa
com_68_select_record_mode_two_77d2     equ     $00ff77d2
com_68_reset_record_mode_one_77e8      equ     $00ff77e8
com_68_counted_list_input_77fc         equ     $00ff77fc
com_68_queue_first_selection_word_787e equ     $00ff787e
com_68_prepare_record_choice_resources_78a0 equ     $00ff78a0
com_68_queue_record_selection_mode_78bc equ     $00ff78bc
panel_command_78d2                     equ     $00ff78d2
panel_command_78da                     equ     $00ff78da
panel_command_78e2                     equ     $00ff78e2
panel_command_78ea                     equ     $00ff78ea
panel_command_78f2                     equ     $00ff78f2
panel_command_78fa                     equ     $00ff78fa
panel_command_7902                     equ     $00ff7902
panel_command_790a                     equ     $00ff790a
panel_command_7912                     equ     $00ff7912
panel_command_791a                     equ     $00ff791a
panel_command_7922                     equ     $00ff7922
panel_command_792a                     equ     $00ff792a
panel_command_7932                     equ     $00ff7932
panel_command_793a                     equ     $00ff793a
panel_command_7942                     equ     $00ff7942
panel_command_794a                     equ     $00ff794a
helper_79ca                            equ     $00ff79ca
com_68_record_choice_summary_79fa      equ     $00ff79fa
com_68_selected_record_panel_draw_7a6a equ     $00ff7a6a
com_68_record_choice_panel_setup_7bee  equ     $00ff7bee
com_68_record_option_values_7c20       equ     $00ff7c20
com_68_record_option_details_7c9c      equ     $00ff7c9c
helper_a570                            equ     $00ffa570

com_68_run_actor_option_panels_6ad6:
        andi.b   #$bf,$ffc3e1.l
        bsr.w    yield_panel_task
        move.l   $ffc49c.l,saved_panel_pointer.l
        move.l   $ffc44c.l,saved_panel_state.l
        clr.l    $ffc49c.l
        clr.l    $ffc44c.l
        move.l   $ffcf66.l,$ffcf76.l
        move.l   $ffcf6a.l,$ffcf7a.l
        move.l   $ffcf6e.l,$ffcf7e.l
        move.l   $ffcf72.l,$ffcf82.l
        move.w   #$8c00,d0
        bsr.w    append_word_to_16_slot_queue
        bsr.w    yield_panel_task
        move.l   #$4e000,$ffc36e.l
        move.l   #$87000,$ffc372.l
        move.w   #$2fff,$ffc376.l
        bset.b   #$3,$ffc352.l
        bsr.w    yield_panel_task
        lea.l    $207000.l,a1
        move.w   #$0,d0
        move.w   #$25f0,d1
        bsr.w    transfer_panel_frame
        bsr.w    yield_panel_task
        bsr.w    helper_7326
        bsr.w    yield_panel_task
        lea.l    $204400.l,a1
        move.w   #$5000,d0
        move.w   #$1000,d1
        bsr.w    transfer_panel_frame
        bsr.w    yield_panel_task
        lea.l    $206400.l,a1
        move.w   #$7000,d0
        move.w   #$1000,d1
        bsr.w    transfer_panel_frame
        bsr.w    yield_panel_task
        move.w   #$0,d0
        bsr.w    append_word_to_16_slot_queue
        bsr.w    com_68_prepare_record_choice_resources_78a0
        bsr.w    yield_panel_task
        bsr.w    com_68_selected_record_fields_733a
        bsr.w    com_68_select_record_mode_three_7794
        bsr.w    com_68_queue_first_selection_word_787e
        move.b   #$ff,$ffcf86.l
        bsr.w    com_68_start_panel_word_cycle_72b2
        ori.b    #$40,$ffc3e1.l
        bra.w    poll_actor_menu

        ; Use $FFFF to cancel. Preserve the main choice at task offset $48.
open_actor_menu:
        bsr.w    com_68_select_record_mode_three_7794
        bsr.w    com_68_queue_first_selection_word_787e

poll_actor_menu:
        bsr.w    yield_panel_task
        bsr.w    com_68_counted_list_input_77fc
        cmpi.w   #$ffff,option_result.l
        beq.b    restore_panel
        move.w   option_result.l,$48(a0)
        cmpi.w   #$0,option_result.l
        beq.w    open_option_list
        cmpi.w   #$1,option_result.l
        beq.w    show_option_details
        cmpi.w   #$2,option_result.l
        beq.w    edit_actor_values

restore_panel:
        andi.b   #$bf,$ffc3e1.l
        clr.b    $ffcf86.l
        bsr.w    yield_panel_task
        lea.l    $220000.l,a1
        move.w   #$0,d0
        move.w   #$2000,d1
        bsr.w    transfer_panel_frame
        lea.l    $21b000.l,a1
        move.w   #$5000,d0
        move.w   #$800,d1
        bsr.w    transfer_panel_frame
        move.w   #$4,d0
        bsr.w    append_word_to_16_slot_queue
        bsr.w    convert_display_buffer_nibbles
        bsr.w    com_68_prepare_record_choice_resource_slots_679e
        bsr.w    yield_panel_task
        move.l   saved_panel_pointer.l,$ffc49c.l
        move.l   saved_panel_state.l,$ffc44c.l
        bsr.w    helper_a570
        move.w   #$8b00,d0
        bsr.w    append_word_to_16_slot_queue
        bsr.w    yield_panel_task
        lea.l    $200200.l,a1
        move.w   #$6b00,d0
        move.w   #$1680,d1
        bsr.w    transfer_panel_frame
        bsr.w    yield_panel_task
        movea.l  $ffcf76.l,a2
        move.b   #$0,d0
        bsr.w    copy_and_mark_display_slot
        movea.l  $ffcf7a.l,a2
        move.b   #$1,d0
        bsr.w    copy_and_mark_display_slot
        movea.l  $ffcf7e.l,a2
        move.b   #$2,d0
        bsr.w    copy_and_mark_display_slot
        movea.l  $ffcf82.l,a2
        move.b   #$3,d0
        bsr.w    copy_and_mark_display_slot
        bsr.w    yield_panel_task
        ori.b    #$40,$ffc3e1.l
        bsr.w    yield_panel_task
        movea.l  $30(a0),a1
        clr.b    $2c(a1)
        bra.w    finish_panel_task

        ; Keep the second list selection at +$4A while a child panel is active.
open_option_list:
        bsr.w    com_68_prepare_selected_record_task_77aa
        bsr.w    com_68_queue_record_selection_mode_78bc
        bsr.w    com_68_queue_first_selection_word_787e
        bsr.w    yield_panel_task
        bsr.w    com_68_counted_list_input_77fc
        cmpi.w   #$ffff,option_result.l
        beq.b    close_option_list
        move.w   option_result.l,$4a(a0)
        cmpi.w   #$0,option_result.l
        beq.w    prepare_slot_choice
        cmpi.w   #$1,option_result.l
        beq.w    choose_exchange
        cmpi.w   #$2,option_result.l
        beq.w    show_record_category
        cmpi.w   #$3,option_result.l
        beq.w    show_option_values

close_option_list:
        bsr.w    yield_panel_task
        bsr.w    panel_command_78d2
        bsr.w    yield_panel_task
        bra.w    open_actor_menu

prepare_slot_choice:
        clr.w    $2c(a0)
        bsr.w    panel_command_78d2
        bsr.w    yield_panel_task
        bsr.w    panel_command_78da
        bsr.w    yield_panel_task
        clr.w    $ff6aaa.l
        movea.l  selected_actor.l,a1
        move.b   $5a(a1),d0
        bsr.w    com_68_selected_record_panel_draw_7a6a
        bsr.w    yield_panel_task

        ; Select the one-row or two-row setup from the available slot count.
check_slot_count:
        cmpi.b   #$4,$ffcf87.l
        bcc.b    continue_6db2
        bsr.w    panel_command_78f2
        bsr.w    yield_panel_task
        clr.w    option_result.l
        move.w   #$3a,$28(a0)
        move.w   #$1,$2a(a0)
        bra.b    poll_slot_menu

continue_6db2:
        bsr.w    panel_command_78ea
        bsr.w    yield_panel_task
        bsr.w    com_68_select_record_mode_two_77d2

poll_slot_menu:
        bsr.w    com_68_queue_first_selection_word_787e
        bsr.w    yield_panel_task
        bsr.w    com_68_counted_list_input_77fc
        bsr.w    panel_command_78fa
        bsr.w    yield_panel_task
        cmpi.w   #$ffff,option_result.l
        beq.b    continue_6dfc
        move.w   option_result.l,$4c(a0)
        cmpi.w   #$0,option_result.l
        beq.w    first_slot_action
        cmpi.w   #$1,option_result.l
        beq.w    second_slot_action

continue_6dfc:
        bsr.w    panel_command_78e2
        bsr.w    yield_panel_task
        bra.w    open_option_list

first_slot_action:
        move.b   #$1,$2c(a0)
        bsr.w    yield_panel_task
        bsr.w    helper_75fe
        bsr.w    helper_777c
        bsr.w    yield_panel_task
        bsr.w    com_68_selected_list_input_76fa
        cmpi.w   #$ffff,option_result.l
        bne.b    continue_6e46

continue_6e2c:
        clr.b    $2c(a0)
        movea.l  selected_actor.l,a1
        move.b   $5a(a1),d0
        bsr.w    com_68_selected_record_panel_draw_7a6a
        bsr.w    yield_panel_task
        bra.w    check_slot_count

continue_6e46:
        bsr.w    com_68_update_selected_record_option_7580
        bra.b    continue_6e2c

second_slot_action:
        bsr.w    yield_panel_task
        bsr.w    com_68_selected_record_triplet_index_7652
        move.b   #$1,$2d(a0)
        bsr.w    helper_7784
        bsr.w    yield_panel_task
        move.w   #$2,$ff6aaa.l
        bsr.w    helper_79ca
        bsr.w    com_68_selected_list_input_76fa
        cmpi.w   #$ffff,option_result.l
        bne.b    continue_6e96

continue_6e7c:
        clr.b    $2d(a0)
        movea.l  selected_actor.l,a1
        move.b   $5a(a1),d0
        bsr.w    com_68_selected_record_panel_draw_7a6a
        bsr.w    yield_panel_task
        bra.w    check_slot_count

continue_6e96:
        bsr.w    publish_selected_record_category
        bra.b    continue_6e7c

choose_exchange:
        bsr.w    panel_command_78d2
        bsr.w    yield_panel_task
        bsr.w    panel_command_7902

continue_6ea8:
        bsr.w    panel_command_7912
        bsr.w    com_68_reset_record_mode_one_77e8
        bsr.w    com_68_queue_first_selection_word_787e
        bsr.w    yield_panel_task
        move.w   #$8280,$ff6aae.l
        move.w   #$1,$ff6aaa.l
        movea.l  selected_actor.l,a1
        move.b   $5b(a1),d0
        bsr.w    com_68_record_choice_summary_79fa
        bsr.w    com_68_counted_list_input_77fc
        bsr.w    panel_command_791a
        cmpi.w   #$ffff,option_result.l
        bne.b    continue_6ef4
        bsr.w    panel_command_790a
        bsr.w    yield_panel_task
        bra.w    open_option_list

continue_6ef4:
        bsr.w    yield_panel_task
        bsr.w    helper_76b6
        move.b   #$1,$2c(a0)
        bsr.w    helper_778c
        bsr.w    yield_panel_task
        bsr.w    com_68_selected_list_input_76fa
        cmpi.w   #$ffff,option_result.l
        bne.b    continue_6f3a

continue_6f18:
        move.w   #$8280,$ff6aae.l
        clr.b    $2c(a0)
        movea.l  selected_actor.l,a1
        move.b   $5b(a1),d0
        bsr.w    com_68_record_choice_summary_79fa
        bsr.w    yield_panel_task
        bra.w    continue_6ea8

continue_6f3a:
        bsr.w    com_68_exchange_selected_record_slot_75ca
        bra.b    continue_6f18

        ; Wait for button bit 4 before returning to the option list.
show_option_values:
        bsr.w    panel_command_78d2
        bsr.w    yield_panel_task
        bsr.w    panel_command_7922
        bsr.w    yield_panel_task
        bsr.w    com_68_record_option_values_7c20
        bsr.w    yield_panel_task
        btst.b   #$4,pressed_buttons.l
        bne.b    continue_6f64
        rts

continue_6f64:
        bsr.w    panel_command_792a
        bsr.w    yield_panel_task
        bra.w    open_option_list

show_record_category:
        bsr.w    panel_command_78d2
        bsr.w    yield_panel_task
        bsr.w    panel_command_7932
        bsr.w    yield_panel_task
        movea.l  selected_actor.l,a1
        move.b   $65(a1),d0
        bsr.w    com_68_record_choice_panel_setup_7bee
        bsr.w    yield_panel_task
        btst.b   #$4,pressed_buttons.l
        bne.b    continue_6f9e
        rts

continue_6f9e:
        bsr.w    panel_command_793a
        bsr.w    yield_panel_task
        bra.w    open_option_list

show_option_details:
        bsr.w    panel_command_7942
        bsr.w    yield_panel_task
        bsr.w    com_68_record_option_details_7c9c
        bsr.w    yield_panel_task
        btst.b   #$4,pressed_buttons.l
        bne.b    continue_6fc6
        rts

continue_6fc6:
        bsr.w    panel_command_794a
        bsr.w    yield_panel_task
        bra.w    open_actor_menu

        ; Stage the two point pools and five editable values outside the actor.
edit_actor_values:
        movea.l  selected_actor.l,a1
        move.b   $6f(a1),first_pool.l
        move.b   $70(a1),second_pool.l
        move.b   $71(a1),edited_attributes.l
        move.b   $72(a1),$ffcf8b.l
        move.b   $73(a1),$ffcf8c.l
        move.b   $74(a1),$ffcf8d.l
        move.b   $75(a1),$ffcf8e.l
        clr.w    d1
        move.b   $40(a1),d1
        cmpi.b   #$4,d1
        bcs.b    continue_701e
        clr.w    d1

continue_701e:
        lsl.w    #$1,d1
        lea.l    $ff7116.l,a2
        clr.w    d0
        move.b   (a2,d1.w),d0
        clr.w    d2
        move.b   $1(a2,d1.w),d2
        move.w   d2,$1c(a0)
        bsr.w    append_word_to_16_slot_queue
        clr.w    option_result.l
        bsr.w    show_editor_selection_com10
        bsr.w    yield_panel_task
        bsr.w    yield_panel_task
        bsr.w    com_68_record_value_dispatch_711e
        bsr.w    yield_panel_task
        move.b   pressed_buttons.l,d0
        btst.l   #$4,d0
        bne.w    leave_editor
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
        bsr.w    com_68_queue_selection_word_72a4
        move.w   option_result.l,d0
        subq.w   #$1,d0
        bpl.b    continue_70a0
        move.w   $1c(a0),d0
        subq.w   #$1,d0

continue_70a0:
        move.w   d0,option_result.l
        bra.w    show_editor_selection_com10

next_attribute:
        bsr.w    com_68_queue_selection_word_72a4
        move.w   option_result.l,d0
        addq.w   #$1,d0
        cmp.w    $1c(a0),d0
        bcs.b    continue_70be
        clr.w    d0

continue_70be:
        move.w   d0,option_result.l
        bra.w    show_editor_selection_com10

        ; Only confirmation copies the seven edited bytes back to the actor.
commit_attributes:
        movea.l  selected_actor.l,a1
        move.b   first_pool.l,$6f(a1)
        move.b   second_pool.l,$70(a1)
        move.b   edited_attributes.l,$71(a1)
        move.b   $ffcf8b.l,$72(a1)
        move.b   $ffcf8c.l,$73(a1)
        move.b   $ffcf8d.l,$74(a1)
        move.b   $ffcf8e.l,$75(a1)

leave_editor:
        move.w   #$19,d0
        bsr.w    append_word_to_16_slot_queue
        bsr.w    yield_panel_task
        bra.w    open_actor_menu

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    278

        ; Choose the point pool by row. Do not decrement a zero attribute.
return_point:
        lea.l    edited_attributes.l,a1
        move.w   option_result.l,d0
        move.b   (a1,d0.w),d1
        bne.b    continue_7240
        rts

continue_7240:
        subq.b   #$1,d1
        move.b   d1,(a1,d0.w)
        cmpi.w   #$2,option_result.l
        bcs.b    continue_7258
        addq.b   #$1,second_pool.l
        bra.b    continue_725e

continue_7258:
        addq.b   #$1,first_pool.l

continue_725e:
        bra.w    com_68_record_value_dispatch_711e

        ; Check the available pool before applying the increment.
spend_point:
        lea.l    edited_attributes.l,a1
        move.w   option_result.l,d0
        cmpi.w   #$2,d0
        bcs.b    continue_7286
        tst.b    second_pool.l
        bne.b    continue_727e
        rts

continue_727e:
        subq.b   #$1,second_pool.l
        bra.b    continue_7296

continue_7286:
        tst.b    first_pool.l
        bne.b    continue_7290
        rts

continue_7290:
        subq.b   #$1,first_pool.l

continue_7296:
        addq.b   #$1,(a1,d0.w)
        bra.w    com_68_record_value_dispatch_711e
