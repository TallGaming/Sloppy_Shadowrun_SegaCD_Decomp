; Process the selected-record action state in COM_68. The routine indexes a
; local state table, uses the selected record and action-result fields, waits
; for output stages, and resumes existing dispatch. Its mapped internal branch
; entry starts the result update.
;
; COM_68.P file+$44de; 314 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff44de

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_14b0           equ     $00ff14b0
existing_append_word_to_16_slot_queue_31e8 equ     $00ff31e8
existing_wait_for_timer_or_save_continuation_3f1e equ     $00ff3f1e
existing_helper_43f8           equ     $00ff43f8
existing_helper_4444           equ     $00ff4444
existing_helper_5ee0           equ     $00ff5ee0
existing_helper_5f16           equ     $00ff5f16
existing_helper_5f74           equ     $00ff5f74
existing_helper_626e           equ     $00ff626e
existing_helper_657a           equ     $00ff657a


; Entry.
run_selected_record_action_com68:
        move.w    $ffcff6.l,d0
        cmpi.w    #$1,d0
        bne.b     run_selected_record_action_com68_select_record_value
        clr.w     $ffced8.l
        movea.l   $21abd4.l,a1
        cmpi.b    #$a,$79(a1)
        bcs.b     run_selected_record_action_com68_select_record_value
        move.w    #$1,$ffced8.l

; Select record value.
run_selected_record_action_com68_select_record_value:
        lsl.w     #$1,d0
        lea.l     $ffcf00.l,a1
        move.w    (a1,d0.w),d0
        beq.b     run_selected_record_action_com68_restore_action_callback
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        move.l    $ffc40c.l,$21ad88.l
        move.l    d0,$ffc40c.l
        movea.l   $21abd4.l,a1
        clr.w     d0
        move.b    $44(a1),d0
        move.w    d0,$21ad58.l
        move.b    #$ff,$21ad52.l
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        tst.b     $21ad52.l
        beq.b     run_selected_record_action_com68_publish_record_pointer
        cmpi.b    #$1,$21ad52.l
        beq.w     run_selected_record_action_com68_prepare_action_result
        rts

; Publish record pointer.
run_selected_record_action_com68_publish_record_pointer:
        move.l    $21ad88.l,$ffc40c.l

; Restore action callback.
run_selected_record_action_com68_restore_action_callback:
        move.l    #$ff43f8,task_callback(a0)
        bra.w     existing_helper_43f8

; Continue action dispatch.
run_selected_record_action_com68_continue_action_dispatch:
        move.l    $21ad88.l,$ffc40c.l
        bra.w     existing_helper_4444

; Prepare action result.
run_selected_record_action_com68_prepare_action_result:
        move.w    #$3,$21abf4.l

; Update action result.
run_selected_record_action_com68_update_action_result:
        move.w    #$c0,$ffc90a.l
        bsr.w     existing_helper_5ee0
        bsr.w     existing_helper_5f16
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        movea.l   $21abd4.l,a1
        move.l    a1,$21abde.l
        bsr.w     existing_helper_5f74
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        movea.l   $21abde.l,a1
        cmpi.b    #$a,$79(a1)
        bcc.b     run_selected_record_action_com68_finish_result
        bsr.w     existing_helper_657a
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        tst.b     task_motion_flag(a0)
        beq.b     run_selected_record_action_com68_continue_result_output
        rts

; Continue result output.
run_selected_record_action_com68_continue_result_output:
        bsr.w     existing_helper_626e
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        bsr.w     existing_helper_14b0
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        move.b    $ffc3f9.l,d0
        btst      #$6,d0
        bne.b     run_selected_record_action_com68_clear_action_flag
        rts

; Clear action flag.
run_selected_record_action_com68_clear_action_flag:
        clr.b     $2d(a0)
        move.b    #$ff,task_motion_flag(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e
        move.w    #$1c,d0
        bsr.w     existing_append_word_to_16_slot_queue_31e8
        bsr.w     existing_wait_for_timer_or_save_continuation_3f1e

; Finish result.
run_selected_record_action_com68_finish_result:
        clr.b     $21ad52.l
        bra.w     run_selected_record_action_com68_continue_action_dispatch
