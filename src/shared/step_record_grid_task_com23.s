; Read scene input in the direction order selected by the record, test four
; grid directions with the matched COM_23 cell helper, and start record
; motion. The resume entry handles action flags and restores the saved
; callback.
;
; COM_23.P file+$9744; 622 code bytes.
; Every mapped entry and internal branch target has a named label.
; The source does not include the external helper bodies or data.

        org     $00ff9744

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_3132           equ     $00ff3132
existing_wait_for_timer_or_save_continuation_314a equ     $00ff314a
existing_helper_3164           equ     $00ff3164
existing_helper_32f8           equ     $00ff32f8
existing_helper_335a           equ     $00ff335a
existing_helper_41de           equ     $00ff41de
existing_test_record_search_grid_cell_com23_5f4e equ     $00ff5f4e
existing_helper_6084           equ     $00ff6084


; Entry.
step_record_grid_task_com23:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.l    #step_record_grid_task_com23_resume,task_callback(a0)

; Resume.
step_record_grid_task_com23_resume:
        btst.b    #$1,task_direction(a0)
        bne.b     step_record_grid_task_com23_test_alternate_direction_order
        move.b    $ffb8f8.l,d0
        btst      #$0,d0
        bne.b     step_record_grid_task_com23_try_direction_0
        btst      #$1,d0
        bne.w     step_record_grid_task_com23_try_direction_1
        btst      #$2,d0
        bne.w     step_record_grid_task_com23_try_direction_2
        btst      #$3,d0
        bne.w     step_record_grid_task_com23_try_direction_3
        bra.b     step_record_grid_task_com23_check_action_buttons

; Test alternate direction order.
step_record_grid_task_com23_test_alternate_direction_order:
        move.b    $ffb8f8.l,d0
        btst      #$2,d0
        bne.w     step_record_grid_task_com23_try_direction_2
        btst      #$3,d0
        bne.w     step_record_grid_task_com23_try_direction_3
        btst      #$0,d0
        bne.b     step_record_grid_task_com23_try_direction_0
        btst      #$1,d0
        bne.b     step_record_grid_task_com23_try_direction_1

; Check action buttons.
step_record_grid_task_com23_check_action_buttons:
        bsr.w     existing_helper_32f8
        move.b    $ffb8f9.l,d0
        or.b      $2d(a0),d0
        btst      #$6,d0
        bne.w     step_record_grid_task_com23_restore_task_callback
        btst      #$4,d0
        bne.w     step_record_grid_task_com23_set_cancel_flag
        rts

; Try direction 0.
step_record_grid_task_com23_try_direction_0:
        move.b    #$6,task_direction(a0)
        bsr.w     existing_helper_6084
        tst.b     $76(a0)
        beq.w     existing_helper_335a
        subq.b    #$1,$76(a0)
        bsr.w     existing_test_record_search_grid_cell_com23_5f4e
        bcc.b     step_record_grid_task_com23_move_y_negative
        addq.b    #$1,$76(a0)
        bra.w     existing_helper_335a

; Move y negative.
step_record_grid_task_com23_move_y_negative:
        clr.l     motion_x(a0)
        move.l    #$ffff0000,motion_y(a0)
        bra.w     step_record_grid_task_com23_check_motion_limits

; Try direction 1.
step_record_grid_task_com23_try_direction_1:
        move.b    #$2,task_direction(a0)
        bsr.w     existing_helper_6084
        clr.w     d0
        move.b    $76(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc2f6.l,d0
        bcc.w     existing_helper_335a
        move.b    d0,$76(a0)
        bsr.w     existing_test_record_search_grid_cell_com23_5f4e
        bcc.b     step_record_grid_task_com23_move_y_positive
        subq.b    #$1,$76(a0)
        bra.w     existing_helper_335a

; Move y positive.
step_record_grid_task_com23_move_y_positive:
        clr.l     motion_x(a0)
        move.l    #$10000,motion_y(a0)
        bra.w     step_record_grid_task_com23_check_motion_limits

; Try direction 2.
step_record_grid_task_com23_try_direction_2:
        move.b    #$4,task_direction(a0)
        bsr.w     existing_helper_6084
        tst.b     $75(a0)
        beq.w     existing_helper_335a
        subq.b    #$1,$75(a0)
        bsr.w     existing_test_record_search_grid_cell_com23_5f4e
        bcc.b     step_record_grid_task_com23_move_x_negative
        addq.b    #$1,$75(a0)
        bra.w     existing_helper_335a

; Move x negative.
step_record_grid_task_com23_move_x_negative:
        move.l    #$ffff0000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_record_grid_task_com23_check_motion_limits

; Try direction 3.
step_record_grid_task_com23_try_direction_3:
        move.b    #$0,task_direction(a0)
        bsr.w     existing_helper_6084
        clr.w     d0
        move.b    $75(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc2f4.l,d0
        bcc.w     existing_helper_335a
        move.b    d0,$75(a0)
        bsr.w     existing_test_record_search_grid_cell_com23_5f4e
        bcc.b     step_record_grid_task_com23_move_x_positive
        subq.b    #$1,$75(a0)
        bra.w     existing_helper_335a

; Move x positive.
step_record_grid_task_com23_move_x_positive:
        move.l    #$10000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_record_grid_task_com23_check_motion_limits

; Check motion limits.
step_record_grid_task_com23_check_motion_limits:
        tst.w     motion_x(a0)
        bne.w     step_record_grid_task_com23_check_x_limits
        tst.w     motion_y(a0)
        bpl.b     step_record_grid_task_com23_check_negative_y_limit
        clr.b     task_motion_flag(a0)
        move.b    #$7,d0
        add.b     $ffc2f3.l,d0
        cmp.b     $76(a0),d0
        bcs.w     step_record_grid_task_com23_start_record_motion
        move.b    #$1,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com23_start_record_motion

; Check negative y limit.
step_record_grid_task_com23_check_negative_y_limit:
        clr.b     task_motion_flag(a0)
        move.b    #$7,d0
        add.b     $ffc2f3.l,d0
        cmp.b     $76(a0),d0
        bhi.w     step_record_grid_task_com23_start_record_motion
        move.b    #$2,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com23_start_record_motion

; Check x limits.
step_record_grid_task_com23_check_x_limits:
        tst.w     motion_x(a0)
        bpl.b     step_record_grid_task_com23_check_positive_x_limit
        clr.b     task_motion_flag(a0)
        move.b    #$a,d0
        add.b     $ffc2f1.l,d0
        cmp.b     $75(a0),d0
        bcs.b     step_record_grid_task_com23_start_record_motion
        move.b    #$4,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com23_start_record_motion

; Check positive x limit.
step_record_grid_task_com23_check_positive_x_limit:
        clr.b     task_motion_flag(a0)
        move.b    #$a,d0
        add.b     $ffc2f1.l,d0
        cmp.b     $75(a0),d0
        bhi.b     step_record_grid_task_com23_start_record_motion
        move.b    #$8,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_record_grid_task_com23_start_record_motion

; Start record motion.
step_record_grid_task_com23_start_record_motion:
        move.w    #$10,d0
        bsr.w     existing_helper_3132
        bsr.w     existing_helper_3164
        move.w    motion_x(a0),$ffc5f8.l
        move.w    motion_y(a0),$ffc5fa.l
        bsr.w     existing_helper_41de
        bsr.w     existing_helper_32f8
        move.b    $ffb8f9.l,d0
        or.b      d0,$2d(a0)
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        move.l    #step_record_grid_task_com23_resume,task_callback(a0)
        bra.w     step_record_grid_task_com23_resume

; Set cancel flag.
step_record_grid_task_com23_set_cancel_flag:
        move.w    #$1,$ffc446.l

; Restore task callback.
step_record_grid_task_com23_restore_task_callback:
        clr.b     $2d(a0)
        clr.w     $ffc38c.l
        movea.l   saved_callback(a0),a1
        move.l    a1,task_callback(a0)
        rts
