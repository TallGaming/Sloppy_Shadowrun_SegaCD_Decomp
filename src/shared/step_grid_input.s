; Advance a record on a grid from live or recorded input. Save the previous
; task callback at +$38, install the resume entry at +$02, and test the input
; bits in their original order. The four paths update grid bytes +$42/+$43 and
; set motion fields +$12/+$16. The matched grid-cell display resolver is
; called before motion. Restore the callback on cancel or confirmation.
;
; COM_10.P file+$9900; 482 code bytes.
; Each labeled entry and branch target follows the strict code map.
; External helpers and all non-code bytes remain outside this unit.

        org     $00ff9900

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
input_primary                  equ     $00ffc3fa
input_secondary                equ     $00ffc3f9
existing_helper_3b2e           equ     $00ff3b2e
existing_helper_3cd2           equ     $00ff3cd2
existing_wait_for_timer_or_save_continuation_3cea equ     $00ff3cea
existing_helper_3d04           equ     $00ff3d04
existing_helper_4f2e           equ     $00ff4f2e
existing_derive_record_view_bounds_9ae2 equ     $00ff9ae2
existing_copy_record_view_descriptors_9bd2 equ     $00ff9bd2
existing_resolve_grid_cell_display_9e06 equ     $00ff9e06
existing_select_grid_record_9e56 equ     $00ff9e56


; Entry.
step_grid_input:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.l    #step_grid_input_resume,task_callback(a0)

; Resume.
step_grid_input_resume:
        bsr.w     existing_helper_4f2e
        tst.b     $2d(a0)
        beq.b     step_grid_input_read_live_input
        movea.l   $3c(a0),a1
        move.b    (a1)+,d0
        move.b    d0,d1
        move.l    a1,$3c(a0)
        bra.b     step_grid_input_test_direction_bits

; Read live input.
step_grid_input_read_live_input:
        move.b    input_primary.l,d0
        move.b    input_secondary.l,d1

; Test direction bits.
step_grid_input_test_direction_bits:
        btst    #$2,d0
        bne.w     step_grid_input_try_decrement_x
        btst    #$3,d0
        bne.w     step_grid_input_try_increment_x
        btst    #$0,d0
        bne.b     step_grid_input_try_decrement_y
        btst    #$1,d0
        bne.b     step_grid_input_try_increment_y
        btst    #$6,d1
        bne.w     step_grid_input_confirm_input
        btst    #$4,d1
        bne.w     step_grid_input_cancel_input
        rts

; Try decrement y.
step_grid_input_try_decrement_y:
        clr.b     task_motion_flag(a0)
        tst.b     $43(a0)
        bne.b     step_grid_input_apply_decrement_y
        rts

; Apply decrement y.
step_grid_input_apply_decrement_y:
        subq.b    #$1,$43(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_move_y_negative
        addq.b    #$1,$43(a0)
        rts

; Move y negative.
step_grid_input_move_y_negative:
        clr.l     motion_x(a0)
        move.l    #$fff80000,motion_y(a0)
        move.w    $21aba0.l,d0
        addq.w    #$1,d0
        cmp.b     $43(a0),d0
        bcs.b     step_grid_input_finish_decrement_y
        move.b    #$1,task_motion_flag(a0)

; Finish decrement y.
step_grid_input_finish_decrement_y:
        bra.w     step_grid_input_start_grid_motion

; Try increment y.
step_grid_input_try_increment_y:
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $43(a0),d0
        addq.w    #$1,d0
        cmp.w     $21aba4.l,d0
        bcs.b     step_grid_input_apply_increment_y
        rts

; Apply increment y.
step_grid_input_apply_increment_y:
        move.b    d0,$43(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_move_y_positive
        subq.b    #$1,$43(a0)
        rts

; Move y positive.
step_grid_input_move_y_positive:
        clr.l     motion_x(a0)
        move.l    #$80000,motion_y(a0)
        move.w    $21aba0.l,d0
        addi.w    #$b,d0
        cmp.b     $43(a0),d0
        bcc.b     step_grid_input_finish_increment_y
        move.b    #$1,task_motion_flag(a0)

; Finish increment y.
step_grid_input_finish_increment_y:
        bra.w     step_grid_input_start_grid_motion

; Try decrement x.
step_grid_input_try_decrement_x:
        clr.b     task_motion_flag(a0)
        tst.b     $42(a0)
        bne.b     step_grid_input_apply_decrement_x
        rts

; Apply decrement x.
step_grid_input_apply_decrement_x:
        subq.b    #$1,$42(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_move_x_negative
        addq.b    #$1,$42(a0)
        rts

; Move x negative.
step_grid_input_move_x_negative:
        clr.l     motion_y(a0)
        move.l    #$fff80000,motion_x(a0)
        move.w    $21ab9e.l,d0
        addq.w    #$1,d0
        cmp.b     $42(a0),d0
        bcs.b     step_grid_input_finish_decrement_x
        move.b    #$1,task_motion_flag(a0)

; Finish decrement x.
step_grid_input_finish_decrement_x:
        bra.w     step_grid_input_start_grid_motion

; Try increment x.
step_grid_input_try_increment_x:
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $42(a0),d0
        addq.w    #$1,d0
        cmp.w     $21aba2.l,d0
        bcs.b     step_grid_input_apply_increment_x
        rts

; Apply increment x.
step_grid_input_apply_increment_x:
        move.b    d0,$42(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_move_x_positive
        subq.b    #$1,$42(a0)
        rts

; Move x positive.
step_grid_input_move_x_positive:
        clr.l     motion_y(a0)
        move.l    #$80000,motion_x(a0)
        move.w    $21ab9e.l,d0
        addi.w    #$11,d0
        cmp.b     $42(a0),d0
        bcc.b     step_grid_input_finish_increment_x
        move.b    #$1,task_motion_flag(a0)

; Finish increment x.
step_grid_input_finish_increment_x:
        bra.w     step_grid_input_start_grid_motion

; Start grid motion.
step_grid_input_start_grid_motion:
        move.w    #$2,d0
        bsr.w     existing_helper_3cd2
        bsr.w     existing_helper_3d04
        bsr.w     existing_copy_record_view_descriptors_9bd2
        tst.b     task_motion_flag(a0)
        beq.b     step_grid_input_update_grid_task
        move.w    motion_x(a0),$21abd0.l
        move.w    motion_y(a0),$21abd2.l
        bsr.w     existing_helper_3b2e

; Update grid task.
step_grid_input_update_grid_task:
        bsr.w     existing_derive_record_view_bounds_9ae2
        bsr.w     existing_wait_for_timer_or_save_continuation_3cea
        move.l    #step_grid_input_resume,task_callback(a0)
        bra.w     step_grid_input_resume

; Cancel input.
step_grid_input_cancel_input:
        clr.w     $ffce14.l
        move.l    saved_callback(a0),task_callback(a0)
        rts

; Confirm input.
step_grid_input_confirm_input:
        tst.b     $2d(a0)
        bne.b     step_grid_input_restore_callback
        bsr.w     existing_select_grid_record_9e56
        bcc.b     step_grid_input_restore_callback
        rts

; Restore callback.
step_grid_input_restore_callback:
        clr.w     $ffce14.l
        move.l    saved_callback(a0),task_callback(a0)
        rts
