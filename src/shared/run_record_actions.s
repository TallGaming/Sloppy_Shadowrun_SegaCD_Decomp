; Run the selected-record action sequence. The first entry initializes the
; sequence; two further mapped entries reset action state or enter the record-
; kind check. The routine uses the maintained selected-record context and
; action helpers, processes the two record pointers and loops until the state
; or count ends the sequence.
;
; COM_10.P file+$44aa; 308 code bytes.
; Each labeled entry and branch target follows the strict code map.
; External helpers and all non-code bytes remain outside this unit.

        org     $00ff44aa

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_wait_for_timer_or_save_continuation_3cea equ     $00ff3cea
existing_helper_40ba           equ     $00ff40ba
existing_helper_40e4           equ     $00ff40e4
existing_capture_selected_record_context_5784 equ     $00ff5784
existing_run_selected_record_action_57dc equ     $00ff57dc
existing_run_record_value_sequence_585e equ     $00ff585e
existing_run_record_display_sequence_5954 equ     $00ff5954
existing_helper_5a94           equ     $00ff5a94
existing_call_helpers_and_resume_record_5b60 equ     $00ff5b60
existing_update_record_value_panels_6032 equ     $00ff6032


; Entry.
run_record_actions:
        move.w    #$1,$21ac18.l

; Reset action state.
run_record_actions_reset_action_state:
        clr.w     $21ac16.l
        move.w    #$ffff,$21ad4a.l
        bsr.w     existing_capture_selected_record_context_5784

; Process selected record.
run_record_actions_process_selected_record:
        movea.l   $21abda.l,a1
        bsr.w     existing_run_selected_record_action_57dc
        move.w    $21abe4.l,d0
        beq.w     run_record_actions_check_no_actions
        movea.l   $21abda.l,a1
        move.b    #$4,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_3cea
        movea.l   $21abda.l,a1
        tst.b     $7c(a1)
        beq.b     run_record_actions_continue_selected_action
        rts

; Continue selected action.
run_record_actions_continue_selected_action:
        movea.l   $21abda.l,a1
        bsr.w     existing_run_record_value_sequence_585e
        move.w    $21abf2.l,$21abf4.l
        tst.w     $21abf2.l
        bne.b     run_record_actions_process_other_record
        bsr.w     existing_update_record_value_panels_6032
        bra.w     run_record_actions_advance_action

; Process other record.
run_record_actions_process_other_record:
        bsr.w     existing_wait_for_timer_or_save_continuation_3cea
        movea.l   $21abde.l,a1
        bsr.w     existing_run_record_display_sequence_5954
        bsr.w     existing_helper_5a94
        bsr.w     existing_wait_for_timer_or_save_continuation_3cea

; Advance action.
run_record_actions_advance_action:
        bsr.w     existing_call_helpers_and_resume_record_5b60
        movea.l   $21abda.l,a1
        move.b    #$6,$7c(a1)
        movea.l   $21abde.l,a1
        move.b    #$6,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_3cea
        movea.l   $21abda.l,a1
        movea.l   $21abde.l,a2
        move.b    $7c(a1),d0
        or.b      $7c(a2),d0
        beq.b     run_record_actions_decrement_action_count
        rts

; Decrement action count.
run_record_actions_decrement_action_count:
        subq.w    #$1,$21abe6.l
        beq.b     run_record_actions_return_to_dispatch
        cmpi.b    #$3,$47(a1)
        bne.b     run_record_actions_check_action_completion
        tst.w     $21ac0e.l
        beq.b     run_record_actions_return_to_dispatch
        cmpi.w    #$1,$ffcfae.l
        beq.b     run_record_actions_return_to_dispatch
        bne.w     run_record_actions_repeat_action

; Check action completion.
run_record_actions_check_action_completion:
        tst.w     $21ac10.l
        beq.w     run_record_actions_return_to_dispatch
        cmpi.w    #$1,$ffcfae.l
        beq.b     run_record_actions_return_to_dispatch

; Repeat action.
run_record_actions_repeat_action:
        addq.w    #$1,$21abea.l
        move.w    $21abe4.l,$21ad4a.l
        bra.w     run_record_actions_process_selected_record

; Check no actions.
run_record_actions_check_no_actions:
        tst.w     $21abea.l
        bne.b     run_record_actions_return_to_dispatch

; Check record kind.
run_record_actions_check_record_kind:
        movea.l   $21abda.l,a1
        cmpi.b    #$4,$47(a1)
        bcc.w     existing_helper_40e4
        move.l    #$ff40ba,task_callback(a0)
        bra.w     existing_helper_40ba

; Return to dispatch.
run_record_actions_return_to_dispatch:
        bra.w     existing_helper_40e4
