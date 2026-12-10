; Run a selected-record action sequence. Its two mapped entries initialize or
; resume record processing. The routine calls maintained range, action-value,
; count and result helpers, waits between stages, and returns to the existing
; dispatch path.
;
; COM_42.P file+$4f54; 544 code bytes.
; Every mapped entry and internal branch target has a named label.
; The source does not include the external helper bodies or data.

        org     $00ff4f54

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_1716           equ     $00ff1716
existing_wait_for_timer_or_save_continuation_36ee equ     $00ff36ee
existing_helper_3c7c           equ     $00ff3c7c
existing_helper_4d5c           equ     $00ff4d5c
existing_helper_59c0           equ     $00ff59c0
existing_helper_5f90           equ     $00ff5f90
existing_helper_624e           equ     $00ff624e
existing_start_action_value_animation_6986 equ     $00ff6986
existing_count_action_threshold_results_6bd2 equ     $00ff6bd2
existing_helper_6c50           equ     $00ff6c50
existing_helper_6cec           equ     $00ff6cec
existing_helper_6d20           equ     $00ff6d20
existing_helper_6d2e           equ     $00ff6d2e
existing_helper_6db6           equ     $00ff6db6
existing_helper_6dda           equ     $00ff6dda
existing_helper_701c           equ     $00ff701c
existing_helper_724e           equ     $00ff724e
existing_prepare_record_action_range_com42_9a6c equ     $00ff9a6c
existing_calculate_record_action_value_com42_9b70 equ     $00ff9b70
existing_calculate_target_action_minimum_9ccc equ     $00ff9ccc
existing_prepare_record_action_counts_9cf2 equ     $00ff9cf2
existing_prepare_target_record_value_counts_9d38 equ     $00ff9d38
existing_derive_action_result_level_com42_9d66 equ     $00ff9d66


; Entry.
run_record_action_sequence_com42:
        move.w    #$1,$ffc53a.l

; Prepare selected record.
run_record_action_sequence_com42_prepare_selected_record:
        movea.l   $ffc4b4.l,a1
        move.w    $ffc4b8.l,d0
        move.l    a1,$ffc4ba.l
        move.w    d0,$ffc4be.l
        movea.l   $ffc4ba.l,a1
        bsr.w     existing_prepare_record_action_range_com42_9a6c

; Process other record.
run_record_action_sequence_com42_process_other_record:
        movea.l   $ffc4ba.l,a1
        bsr.w     existing_helper_59c0
        bsr.w     existing_helper_624e
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        move.b    #$3,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_record_action_sequence_com42_continue_record_setup
        rts

; Continue record setup.
run_record_action_sequence_com42_continue_record_setup:
        bsr.w     existing_helper_5f90
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.w     $ffc4c4.l
        beq.w     run_record_action_sequence_com42_return_to_dispatch
        move.w    $ffc4c4.l,d0
        bsr.w     existing_helper_724e
        move.l    d0,$ffc4c0.l
        movea.l   $ffc4b4.l,a1
        move.b    #$4,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        tst.b     $7c(a1)
        beq.b     run_record_action_sequence_com42_process_selected_values
        rts

; Process selected values.
run_record_action_sequence_com42_process_selected_values:
        bsr.w     existing_helper_6c50
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        bsr.w     existing_calculate_record_action_value_com42_9b70
        bsr.w     existing_prepare_record_action_counts_9cf2
        bsr.w     existing_helper_6d20
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4b4.l,a1
        cmpi.b    #$4,$7a(a1)
        bcc.b     run_record_action_sequence_com42_count_first_values
        bsr.w     existing_start_action_value_animation_6986
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com42_store_first_count
        rts

; Count first values.
run_record_action_sequence_com42_count_first_values:
        bsr.w     existing_count_action_threshold_results_6bd2

; Store first count.
run_record_action_sequence_com42_store_first_count:
        move.w    $ffc4d2.l,$ffc4d4.l
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_6db6
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_1716
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        move.b    $ffb9f9.l,d0
        btst      #$6,d0
        bne.b     run_record_action_sequence_com42_reset_first_action_flag
        rts

; Reset first action flag.
run_record_action_sequence_com42_reset_first_action_flag:
        clr.b     $2d(a0)
        bsr.w     existing_helper_6cec
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4c0.l,a1
        bsr.w     existing_calculate_target_action_minimum_9ccc
        bsr.w     existing_prepare_target_record_value_counts_9d38
        bsr.w     existing_helper_6d2e
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4c0.l,a1
        cmpi.b    #$4,$7a(a1)
        bcc.b     run_record_action_sequence_com42_count_second_values
        bsr.w     existing_start_action_value_animation_6986
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com42_store_second_count
        rts

; Count second values.
run_record_action_sequence_com42_count_second_values:
        bsr.w     existing_count_action_threshold_results_6bd2

; Store second count.
run_record_action_sequence_com42_store_second_count:
        move.w    $ffc4d2.l,$ffc4d8.l
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_6db6
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_1716
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        move.b    $ffb9f9.l,d0
        btst      #$6,d0
        bne.b     run_record_action_sequence_com42_reset_second_action_flag
        rts

; Reset second action flag.
run_record_action_sequence_com42_reset_second_action_flag:
        clr.b     $2d(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_derive_action_result_level_com42_9d66
        bsr.w     existing_helper_6cec
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_6dda
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_701c
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com42_continue_result_display
        rts

; Continue result display.
run_record_action_sequence_com42_continue_result_display:
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_1716
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        move.b    $ffb9f9.l,d0
        btst      #$6,d0
        bne.b     run_record_action_sequence_com42_clear_action_flag
        rts

; Clear action flag.
run_record_action_sequence_com42_clear_action_flag:
        clr.b     $2d(a0)
        move.b    #$ff,task_motion_flag(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.b     task_motion_flag(a0)
        beq.b     run_record_action_sequence_com42_queue_status_code
        rts

; Queue status code.
run_record_action_sequence_com42_queue_status_code:
        move.w    #$8103,d0
        bsr.w     existing_helper_3c7c
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4ba.l,a1
        move.b    #$6,$7c(a1)
        movea.l   $ffc4c0.l,a1
        move.b    #$6,$7c(a1)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   $ffc4ba.l,a1
        movea.l   $ffc4c0.l,a2
        move.b    $7c(a1),d0
        or.b      $7c(a2),d0
        beq.b     run_record_action_sequence_com42_decrement_repeat_count
        rts

; Decrement repeat count.
run_record_action_sequence_com42_decrement_repeat_count:
        subq.w    #$1,$ffc4c6.l
        bne.w     run_record_action_sequence_com42_process_other_record

; Return to dispatch.
run_record_action_sequence_com42_return_to_dispatch:
        bra.w     existing_helper_4d5c
