; Run the selected-record action sequence in COM_50. Three mapped entries
; initialize, reset, or check the sequence. The routine calls maintained
; selected-record context and action helpers, and preserves all external
; helpers and tables.
;
; COM_50.P file+$44fa; 308 code bytes.
; Every mapped entry and internal branch target has a named label.
; The source does not include the external helper bodies or data.

        org     $00ff44fa

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_wait_for_timer_or_save_continuation_3d3a equ     $00ff3d3a
existing_helper_410a           equ     $00ff410a
existing_helper_4134           equ     $00ff4134
existing_capture_selected_record_context_57d4 equ     $00ff57d4
existing_run_selected_record_action_582c equ     $00ff582c
existing_run_record_value_sequence_58ae equ     $00ff58ae
existing_run_record_display_sequence_59a4 equ     $00ff59a4
existing_com_50_run_record_value_panels_5ae4_5ae4 equ     $00ff5ae4
existing_helper_5bb0           equ     $00ff5bb0
existing_com_50_continue_record_value_panels_6082_6082 equ     $00ff6082


; Entry.
run_record_actions_com50:
        move.w    #$1,$21ac18.l

; Reset action state.
run_record_actions_com50_reset_action_state:
        clr.w     $21ac16.l
        move.w    #$ffff,$21ad4a.l
        bsr.w     existing_capture_selected_record_context_57d4

; Process selected record.
run_record_actions_com50_process_selected_record:
        movea.l   $21abda.l,a1
        bsr.w     existing_run_selected_record_action_582c
        move.w    $21abe4.l,d0
        beq.w     run_record_actions_com50_check_no_actions
        movea.l   $21abda.l,a1
        move.b    #$4,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_3d3a
        movea.l   $21abda.l,a1
        tst.b     $7c(a1)
        beq.b     run_record_actions_com50_continue_selected_action
        rts

; Continue selected action.
run_record_actions_com50_continue_selected_action:
        movea.l   $21abda.l,a1
        bsr.w     existing_run_record_value_sequence_58ae
        move.w    $21abf2.l,$21abf4.l
        tst.w     $21abf2.l
        bne.b     run_record_actions_com50_process_other_record
        bsr.w     existing_com_50_continue_record_value_panels_6082_6082
        bra.w     run_record_actions_com50_advance_action

; Process other record.
run_record_actions_com50_process_other_record:
        bsr.w     existing_wait_for_timer_or_save_continuation_3d3a
        movea.l   $21abde.l,a1
        bsr.w     existing_run_record_display_sequence_59a4
        bsr.w     existing_com_50_run_record_value_panels_5ae4_5ae4
        bsr.w     existing_wait_for_timer_or_save_continuation_3d3a

; Advance action.
run_record_actions_com50_advance_action:
        bsr.w     existing_helper_5bb0
        movea.l   $21abda.l,a1
        move.b    #$6,$7c(a1)
        movea.l   $21abde.l,a1
        move.b    #$6,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_3d3a
        movea.l   $21abda.l,a1
        movea.l   $21abde.l,a2
        move.b    $7c(a1),d0
        or.b      $7c(a2),d0
        beq.b     run_record_actions_com50_decrement_action_count
        rts

; Decrement action count.
run_record_actions_com50_decrement_action_count:
        subq.w    #$1,$21abe6.l
        beq.b     run_record_actions_com50_return_to_dispatch
        cmpi.b    #$3,$47(a1)
        bne.b     run_record_actions_com50_check_action_completion
        tst.w     $21ac0e.l
        beq.b     run_record_actions_com50_return_to_dispatch
        cmpi.w    #$1,$ffcfae.l
        beq.b     run_record_actions_com50_return_to_dispatch
        bne.w     run_record_actions_com50_repeat_action

; Check action completion.
run_record_actions_com50_check_action_completion:
        tst.w     $21ac10.l
        beq.w     run_record_actions_com50_return_to_dispatch
        cmpi.w    #$1,$ffcfae.l
        beq.b     run_record_actions_com50_return_to_dispatch

; Repeat action.
run_record_actions_com50_repeat_action:
        addq.w    #$1,$21abea.l
        move.w    $21abe4.l,$21ad4a.l
        bra.w     run_record_actions_com50_process_selected_record

; Check no actions.
run_record_actions_com50_check_no_actions:
        tst.w     $21abea.l
        bne.b     run_record_actions_com50_return_to_dispatch

; Check record kind.
run_record_actions_com50_check_record_kind:
        movea.l   $21abda.l,a1
        cmpi.b    #$4,$47(a1)
        bcc.w     existing_helper_4134
        move.l    #$ff410a,task_callback(a0)
        bra.w     existing_helper_410a

; Return to dispatch.
run_record_actions_com50_return_to_dispatch:
        bra.w     existing_helper_4134
