; Read scene input in the order selected by the record state, test four
; directions against the matched record-grid range helper, and set record
; motion. The resume entry handles action flags and restores or reschedules
; the saved callback. Record coordinates and game input state support this
; game-specific interpretation.
;
; COM_42.P file+$a34a; 682 code bytes.
; Each labeled entry and branch target follows the strict code map.
; External helpers and all non-code bytes remain outside this unit.

        org     $00ffa34a

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_36d6           equ     $00ff36d6
existing_wait_for_timer_or_save_continuation_36ee equ     $00ff36ee
existing_helper_3708           equ     $00ff3708
existing_helper_389a           equ     $00ff389a
existing_helper_38fc           equ     $00ff38fc
existing_helper_473e           equ     $00ff473e
existing_test_record_grid_cell_range_63c0 equ     $00ff63c0
existing_helper_64f6           equ     $00ff64f6
existing_helper_7298           equ     $00ff7298


; Entry.
step_record_grid_task_com42:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.l    #step_record_grid_task_com42_resume,task_callback(a0)

; Resume.
step_record_grid_task_com42_resume:
        btst.b    #$1,task_direction(a0)
        bne.b     step_record_grid_task_com42_test_alternate_direction_order
        move.b    $ffb9f8.l,d0
        btst    #$0,d0
        bne.b     step_record_grid_task_com42_try_direction_0
        btst    #$1,d0
        bne.w     step_record_grid_task_com42_try_direction_1
        btst    #$2,d0
        bne.w     step_record_grid_task_com42_try_direction_2
        btst    #$3,d0
        bne.w     step_record_grid_task_com42_try_direction_3
        bra.b     step_record_grid_task_com42_check_action_buttons

; Test alternate direction order.
step_record_grid_task_com42_test_alternate_direction_order:
        move.b    $ffb9f8.l,d0
        btst    #$2,d0
        bne.w     step_record_grid_task_com42_try_direction_2
        btst    #$3,d0
        bne.w     step_record_grid_task_com42_try_direction_3
        btst    #$0,d0
        bne.b     step_record_grid_task_com42_try_direction_0
        btst    #$1,d0
        bne.b     step_record_grid_task_com42_try_direction_1

; Check action buttons.
step_record_grid_task_com42_check_action_buttons:
        bsr.w     existing_helper_389a
        move.b    $ffb9f9.l,d0
        btst    #$6,d0
        bne.w     step_record_grid_task_com42_restore_task_callback
        btst    #$4,d0
        bne.w     step_record_grid_task_com42_set_cancel_flag
        btst    #$5,d0
        bne.w     step_record_grid_task_com42_run_action_callback
        btst.b    #$6,$2d(a0)
        bne.w     step_record_grid_task_com42_restore_task_callback
        btst.b    #$4,$2d(a0)
        bne.w     step_record_grid_task_com42_set_cancel_flag
        btst.b    #$5,$2d(a0)
        bne.w     step_record_grid_task_com42_run_action_callback
        rts

; Try direction 0.
step_record_grid_task_com42_try_direction_0:
        move.b    #$6,task_direction(a0)
        bsr.w     existing_helper_64f6
        tst.b     $76(a0)
        beq.w     existing_helper_38fc
        subq.b    #$1,$76(a0)
        bsr.w     existing_test_record_grid_cell_range_63c0
        bcc.b     step_record_grid_task_com42_move_y_negative
        addq.b    #$1,$76(a0)
        bra.w     existing_helper_38fc

; Move y negative.
step_record_grid_task_com42_move_y_negative:
        clr.l     motion_x(a0)
        move.l    #$ffff0000,motion_y(a0)
        bra.w     step_record_grid_task_com42_check_motion_limits

; Try direction 1.
step_record_grid_task_com42_try_direction_1:
        move.b    #$2,task_direction(a0)
        bsr.w     existing_helper_64f6
        clr.w     d0
        move.b    $76(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc3f6.l,d0
        bcc.w     existing_helper_38fc
        move.b    d0,$76(a0)
        bsr.w     existing_test_record_grid_cell_range_63c0
        bcc.b     step_record_grid_task_com42_move_y_positive
        subq.b    #$1,$76(a0)
        bra.w     existing_helper_38fc

; Move y positive.
step_record_grid_task_com42_move_y_positive:
        clr.l     motion_x(a0)
        move.l    #$10000,motion_y(a0)
        bra.w     step_record_grid_task_com42_check_motion_limits

; Try direction 2.
step_record_grid_task_com42_try_direction_2:
        move.b    #$4,task_direction(a0)
        bsr.w     existing_helper_64f6
        tst.b     $75(a0)
        beq.w     existing_helper_38fc
        subq.b    #$1,$75(a0)
        bsr.w     existing_test_record_grid_cell_range_63c0
        bcc.b     step_record_grid_task_com42_move_x_negative
        addq.b    #$1,$75(a0)
        bra.w     existing_helper_38fc

; Move x negative.
step_record_grid_task_com42_move_x_negative:
        move.l    #$ffff0000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_record_grid_task_com42_check_motion_limits

; Try direction 3.
step_record_grid_task_com42_try_direction_3:
        move.b    #$0,task_direction(a0)
        bsr.w     existing_helper_64f6
        clr.w     d0
        move.b    $75(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc3f4.l,d0
        bcc.w     existing_helper_38fc
        move.b    d0,$75(a0)
        bsr.w     existing_test_record_grid_cell_range_63c0
        bcc.b     step_record_grid_task_com42_move_x_positive
        subq.b    #$1,$75(a0)
        bra.w     existing_helper_38fc

; Move x positive.
step_record_grid_task_com42_move_x_positive:
        move.l    #$10000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_record_grid_task_com42_check_motion_limits

; Check motion limits.
step_record_grid_task_com42_check_motion_limits:
        tst.w     motion_x(a0)
        bne.w     step_record_grid_task_com42_check_x_limits
        tst.w     motion_y(a0)
        bpl.b     step_record_grid_task_com42_check_negative_y_limit
        clr.b     task_motion_flag(a0)
        move.b    #$7,d0
        add.b     $ffc3f3.l,d0
        cmp.b     $76(a0),d0
        bcs.w     step_record_grid_task_com42_start_record_motion
        move.b    #$1,$ffc3fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com42_start_record_motion

; Check negative y limit.
step_record_grid_task_com42_check_negative_y_limit:
        clr.b     task_motion_flag(a0)
        move.b    #$7,d0
        add.b     $ffc3f3.l,d0
        cmp.b     $76(a0),d0
        bhi.w     step_record_grid_task_com42_start_record_motion
        move.b    #$2,$ffc3fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com42_start_record_motion

; Check x limits.
step_record_grid_task_com42_check_x_limits:
        tst.w     motion_x(a0)
        bpl.b     step_record_grid_task_com42_check_positive_x_limit
        clr.b     task_motion_flag(a0)
        move.b    #$a,d0
        add.b     $ffc3f1.l,d0
        cmp.b     $75(a0),d0
        bcs.b     step_record_grid_task_com42_start_record_motion
        move.b    #$4,$ffc3fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com42_start_record_motion

; Check positive x limit.
step_record_grid_task_com42_check_positive_x_limit:
        clr.b     task_motion_flag(a0)
        move.b    #$a,d0
        add.b     $ffc3f1.l,d0
        cmp.b     $75(a0),d0
        bhi.b     step_record_grid_task_com42_start_record_motion
        move.b    #$8,$ffc3fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com42_start_record_motion

; Start record motion.
step_record_grid_task_com42_start_record_motion:
        move.w    #$10,d0
        bsr.w     existing_helper_36d6
        bsr.w     existing_helper_3708
        move.w    motion_x(a0),$ffc6f8.l
        move.w    motion_y(a0),$ffc6fa.l
        bsr.w     existing_helper_473e
        bsr.w     existing_helper_389a
        move.b    $ffb9f9.l,d0
        or.b      d0,$2d(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        move.l    #step_record_grid_task_com42_resume,task_callback(a0)
        bra.w     step_record_grid_task_com42_resume

; Set cancel flag.
step_record_grid_task_com42_set_cancel_flag:
        move.w    #$1,$ffc546.l

; Restore task callback.
step_record_grid_task_com42_restore_task_callback:
        clr.b     $2d(a0)
        clr.w     $ffc48c.l
        movea.l   saved_callback(a0),a1
        move.l    a1,task_callback(a0)
        rts

; Run action callback.
step_record_grid_task_com42_run_action_callback:
        bsr.w     existing_helper_7298
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        tst.b     task_motion_flag(a0)
        beq.b     step_record_grid_task_com42_resume_after_action
        rts

; Resume after action.
step_record_grid_task_com42_resume_after_action:
        move.l    #step_record_grid_task_com42_resume,task_callback(a0)
        rts
