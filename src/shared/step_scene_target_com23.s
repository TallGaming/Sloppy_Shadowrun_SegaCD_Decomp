; Read scene input and update target grid coordinates at record +$75/+$76.
; Four bounded paths call the matched COM_23 grid-value test before motion.
; Confirmation or cancellation restores the saved task callback.
;
; COM_23.P file+$9aea; 562 code bytes.
; Every mapped entry and internal branch target has a named label.
; The source does not include the external helper bodies or data.

        org     $00ff9aea

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_3132           equ     $00ff3132
existing_wait_for_timer_or_save_continuation_314a equ     $00ff314a
existing_helper_3164           equ     $00ff3164
existing_helper_329c           equ     $00ff329c
existing_helper_41de           equ     $00ff41de
existing_helper_5f90           equ     $00ff5f90
existing_test_record_search_grid_value_com23_9f74 equ     $00ff9f74
existing_helper_9fb6           equ     $00ff9fb6


; Entry.
step_scene_target_com23:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.l    #step_scene_target_com23_resume,task_callback(a0)

; Resume.
step_scene_target_com23_resume:
        bsr.w     existing_helper_5f90
        move.b    $ffb8f8.l,d0
        btst      #$2,d0
        bne.w     step_scene_target_com23_try_decrement_x
        btst      #$3,d0
        bne.w     step_scene_target_com23_try_increment_x
        btst      #$0,d0
        bne.b     step_scene_target_com23_try_decrement_y
        btst      #$1,d0
        bne.b     step_scene_target_com23_try_increment_y
        move.b    $ffb8f9.l,d0
        btst      #$6,d0
        bne.w     step_scene_target_com23_confirm_input
        btst      #$4,d0
        bne.w     step_scene_target_com23_cancel_input
        rts

; Try decrement y.
step_scene_target_com23_try_decrement_y:
        move.b    #$6,task_direction(a0)
        tst.b     $76(a0)
        bne.b     step_scene_target_com23_apply_decrement_y
        rts

; Apply decrement y.
step_scene_target_com23_apply_decrement_y:
        subq.b    #$1,$76(a0)
        bsr.w     existing_test_record_search_grid_value_com23_9f74
        bcc.b     step_scene_target_com23_move_y_negative
        addq.b    #$1,$76(a0)
        rts

; Move y negative.
step_scene_target_com23_move_y_negative:
        clr.l     motion_x(a0)
        move.l    #$fffe0000,motion_y(a0)
        bra.w     step_scene_target_com23_check_motion_limits

; Try increment y.
step_scene_target_com23_try_increment_y:
        move.b    #$2,task_direction(a0)
        clr.w     d0
        move.b    $76(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc2f6.l,d0
        bcs.b     step_scene_target_com23_apply_increment_y
        rts

; Apply increment y.
step_scene_target_com23_apply_increment_y:
        move.b    d0,$76(a0)
        bsr.w     existing_test_record_search_grid_value_com23_9f74
        bcc.b     step_scene_target_com23_move_y_positive
        subq.b    #$1,$76(a0)
        rts

; Move y positive.
step_scene_target_com23_move_y_positive:
        clr.l     motion_x(a0)
        move.l    #$20000,motion_y(a0)
        bra.w     step_scene_target_com23_check_motion_limits

; Try decrement x.
step_scene_target_com23_try_decrement_x:
        move.b    #$4,task_direction(a0)
        tst.b     $75(a0)
        bne.b     step_scene_target_com23_apply_decrement_x
        rts

; Apply decrement x.
step_scene_target_com23_apply_decrement_x:
        subq.b    #$1,$75(a0)
        bsr.w     existing_test_record_search_grid_value_com23_9f74
        bcc.b     step_scene_target_com23_move_x_negative
        addq.b    #$1,$75(a0)
        rts

; Move x negative.
step_scene_target_com23_move_x_negative:
        move.l    #$fffe0000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_scene_target_com23_check_motion_limits

; Try increment x.
step_scene_target_com23_try_increment_x:
        move.b    #$0,task_direction(a0)
        clr.w     d0
        move.b    $75(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc2f4.l,d0
        bcs.b     step_scene_target_com23_apply_increment_x
        rts

; Apply increment x.
step_scene_target_com23_apply_increment_x:
        move.b    d0,$75(a0)
        bsr.w     existing_test_record_search_grid_value_com23_9f74
        bcc.b     step_scene_target_com23_move_x_positive
        subq.b    #$1,$75(a0)
        rts

; Move x positive.
step_scene_target_com23_move_x_positive:
        move.l    #$20000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_scene_target_com23_check_motion_limits

; Check motion limits.
step_scene_target_com23_check_motion_limits:
        tst.w     motion_x(a0)
        bne.w     step_scene_target_com23_check_x_limits
        tst.w     motion_y(a0)
        bpl.b     step_scene_target_com23_check_negative_y_limit
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $76(a0),d0
        sub.w     $ffc2f2.l,d0
        bne.w     step_scene_target_com23_start_target_motion
        move.b    #$1,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_scene_target_com23_start_target_motion

; Check negative y limit.
step_scene_target_com23_check_negative_y_limit:
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $76(a0),d0
        sub.w     $ffc2f2.l,d0
        cmpi.w    #$7,d0
        bne.w     step_scene_target_com23_start_target_motion
        move.b    #$2,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_scene_target_com23_start_target_motion

; Check x limits.
step_scene_target_com23_check_x_limits:
        tst.w     motion_x(a0)
        bpl.b     step_scene_target_com23_check_positive_x_limit
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $75(a0),d0
        sub.w     $ffc2f0.l,d0
        bne.w     step_scene_target_com23_start_target_motion
        move.b    #$4,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_scene_target_com23_start_target_motion

; Check positive x limit.
step_scene_target_com23_check_positive_x_limit:
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $75(a0),d0
        sub.w     $ffc2f0.l,d0
        cmpi.w    #$b,d0
        bne.w     step_scene_target_com23_start_target_motion
        move.b    #$8,$ffc2fc.l
        move.b    #$1,task_motion_flag(a0)
        bra.w     step_scene_target_com23_start_target_motion

; Start target motion.
step_scene_target_com23_start_target_motion:
        move.w    #$8,d0
        bsr.w     existing_helper_3132
        bsr.w     existing_helper_3164
        bsr.w     existing_helper_329c
        move.w    motion_x(a0),$ffc5f8.l
        move.w    motion_y(a0),$ffc5fa.l
        bsr.w     existing_helper_41de
        bsr.w     existing_wait_for_timer_or_save_continuation_314a
        move.l    #step_scene_target_com23_resume,task_callback(a0)
        bra.w     step_scene_target_com23_resume

; Cancel input.
step_scene_target_com23_cancel_input:
        move.w    #$1,$ffc446.l
        clr.w     $ffc38c.l
        movea.l   saved_callback(a0),a1
        move.l    a1,task_callback(a0)
        rts

; Confirm input.
step_scene_target_com23_confirm_input:
        bsr.w     existing_helper_9fb6
        bcc.b     step_scene_target_com23_restore_task_callback
        rts

; Restore task callback.
step_scene_target_com23_restore_task_callback:
        clr.w     $ffc38c.l
        movea.l   saved_callback(a0),a1
        move.l    a1,task_callback(a0)
        rts
