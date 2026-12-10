; Run the COM_23 selected-record action sequence. Two mapped entries
; initialize or resume the sequence; matched range, action-value and threshold
; helpers support the record-specific flow. The loop advances the sequence and
; returns to the existing dispatch path.
;
; COM_23.P file+$4ab8; 582 code bytes.
; Every mapped entry and internal branch target has a named label.
; The source does not include the external helper bodies or data.

        org     $00ff4ab8

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_16ea           equ     $00ff16ea
existing_wait_for_timer_or_save_continuation_314a equ     $00ff314a
existing_helper_36da           equ     $00ff36da
existing_helper_481c           equ     $00ff481c
existing_helper_554e           equ     $00ff554e
existing_helper_5b1e           equ     $00ff5b1e
existing_helper_5ddc           equ     $00ff5ddc
existing_helper_6528           equ     $00ff6528
existing_count_action_values_at_threshold_com23_6774 equ     $00ff6774
existing_helper_67f2           equ     $00ff67f2
existing_helper_688e           equ     $00ff688e
existing_helper_68c2           equ     $00ff68c2
existing_helper_68d0           equ     $00ff68d0
existing_helper_6958           equ     $00ff6958
existing_helper_697c           equ     $00ff697c
existing_helper_6bbe           equ     $00ff6bbe
existing_helper_6df0           equ     $00ff6df0
existing_prepare_record_action_range_com23_8ddc equ     $00ff8ddc
existing_calculate_record_action_value_com23_8ee0 equ     $00ff8ee0
existing_helper_9044           equ     $00ff9044
existing_helper_906a           equ     $00ff906a
existing_helper_90b0           equ     $00ff90b0
existing_helper_90de           equ     $00ff90de


; Entry.
run_record_action_sequence_com23:
        move.w    #$1,$ffc43a.l

; Prepare selected record.
run_record_action_sequence_com23_prepare_selected_record:
        movea.l   $ffc3b4.l,a1
        move.w    $ffc3b8.l,d0
        move.l    a1,$ffc3ba.l
        move.w    d0,$ffc3be.l
        movea.l   $ffc3ba.l,a1
        bsr.w     existing_prepare_record_action_range_com23_8ddc

; Process other record.
run_record_action_sequence_com23_process_other_record:
        movea.l   $ffc3ba.l,a1
        bsr.w     existing_helper_554e
        bsr.w     existing_helper_5ddc
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        move.b    #$3,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_record_action_sequence_com23_continue_record_setup
        rts

; Continue record setup.
run_record_action_sequence_com23_continue_record_setup:
        bsr.w     existing_helper_5b1e
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        tst.w     $ffc3c4.l
        beq.w     run_record_action_sequence_com23_return_to_dispatch
        move.w    $ffc3c4.l,d0
        bsr.w     existing_helper_6df0
        move.l    d0,$ffc3c0.l
        movea.l   $ffc3b4.l,a1
        move.b    #$4,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_record_action_sequence_com23_process_selected_values
        rts

; Process selected values.
run_record_action_sequence_com23_process_selected_values:
        bsr.w     existing_helper_67f2
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        bsr.w     existing_calculate_record_action_value_com23_8ee0
        bsr.w     existing_helper_906a
        bsr.w     existing_helper_68c2
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3b4.l,a1
        cmpi.b    #$4,$7a(a1)
        bcc.b     run_record_action_sequence_com23_count_first_values
        bsr.w     existing_helper_6528
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com23_store_first_count
        rts

; Count first values.
run_record_action_sequence_com23_count_first_values:
        bsr.w     existing_count_action_values_at_threshold_com23_6774

; Store first count.
run_record_action_sequence_com23_store_first_count:
        move.w    $ffc3d2.l,$ffc3d4.l
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_6958
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_16ea
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        move.b    $ffb8f9.l,d0
        btst      #$6,d0
        bne.b     run_record_action_sequence_com23_reset_first_action_flag
        rts

; Reset first action flag.
run_record_action_sequence_com23_reset_first_action_flag:
        clr.b     $2d(a0)
        bsr.w     existing_helper_688e
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3c0.l,a1
        bsr.w     existing_helper_9044
        bsr.w     existing_helper_90b0
        bsr.w     existing_helper_68d0
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3c0.l,a1
        cmpi.b    #$4,$7a(a1)
        bcc.b     run_record_action_sequence_com23_count_second_values
        bsr.w     existing_helper_6528
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com23_store_second_count
        rts

; Count second values.
run_record_action_sequence_com23_count_second_values:
        bsr.w     existing_count_action_values_at_threshold_com23_6774

; Store second count.
run_record_action_sequence_com23_store_second_count:
        move.w    $ffc3d2.l,$ffc3d8.l
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_6958
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_16ea
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        move.b    $ffb8f9.l,d0
        btst      #$6,d0
        bne.b     run_record_action_sequence_com23_reset_second_action_flag
        rts

; Reset second action flag.
run_record_action_sequence_com23_reset_second_action_flag:
        clr.b     $2d(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_90de
        bsr.w     existing_helper_688e
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_697c
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_6bbe
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com23_continue_result_display
        rts

; Continue result display.
run_record_action_sequence_com23_continue_result_display:
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        bsr.w     existing_helper_16ea
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        move.b    $ffb8f9.l,d0
        btst      #$6,d0
        bne.b     run_record_action_sequence_com23_clear_action_flag
        rts

; Clear action flag.
run_record_action_sequence_com23_clear_action_flag:
        clr.b     $2d(a0)
        move.b    #$ff,task_motion_flag(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com23_queue_status_code
        rts

; Queue status code.
run_record_action_sequence_com23_queue_status_code:
        move.w    #$8103,d0
        bsr.w     existing_helper_36da
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3ba.l,a1
        move.b    #$6,$7c(a1)
        movea.l   $ffc3c0.l,a1
        move.b    #$6,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        movea.l   $ffc3ba.l,a1
        movea.l   $ffc3c0.l,a2
        move.b    $7c(a1),d0
        or.b      $7c(a2),d0
        beq.b     run_record_action_sequence_com23_decrement_repeat_count
        rts

; Decrement repeat count.
run_record_action_sequence_com23_decrement_repeat_count:
        subq.w    #$1,$ffc3c6.l
        beq.b     run_record_action_sequence_com23_return_to_dispatch
        cmpi.b    #$4,$7a(a1)
        bcc.b     run_record_action_sequence_com23_check_sequence_state
        tst.w     $ffc430.l
        beq.b     run_record_action_sequence_com23_return_to_dispatch
        bne.w     run_record_action_sequence_com23_advance_sequence

; Check sequence state.
run_record_action_sequence_com23_check_sequence_state:
        tst.w     $ffc432.l
        beq.w     run_record_action_sequence_com23_return_to_dispatch

; Advance sequence.
run_record_action_sequence_com23_advance_sequence:
        addq.w    #$1,$ffc3ca.l
        bra.w     run_record_action_sequence_com23_process_other_record

; Return to dispatch.
run_record_action_sequence_com23_return_to_dispatch:
        bra.w     existing_helper_481c
