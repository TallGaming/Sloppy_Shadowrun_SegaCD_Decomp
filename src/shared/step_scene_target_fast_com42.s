; Read scene input, adjust bounded target coordinates at record offsets
; +$75/+$76, and publish motion. Save the previous callback and install the
; mapped resume entry. Confirmation calls the matched grid-cell record search;
; cancellation restores the callback.
;
; COM_42.P file+$a95e; 448 code bytes.
; Every mapped entry and internal branch target has a named label.
; The source does not include the external helper bodies or data.

        org     $00ffa95e

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_wait_for_timer_or_save_continuation_36ee equ     $00ff36ee
existing_helper_473e           equ     $00ff473e
existing_prepare_record_search_scene_grid_59c6 equ     $00ff59c6
existing_helper_5f90           equ     $00ff5f90
existing_find_other_record_in_grid_cell_abda equ     $00ffabda


; Entry.
step_scene_target_fast_com42:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.l    #step_scene_target_fast_com42_resume,task_callback(a0)

; Resume.
step_scene_target_fast_com42_resume:
        move.b    $ffb9f8.l,d0
        btst      #$2,d0
        bne.w     step_scene_target_fast_com42_try_decrement_x
        btst      #$3,d0
        bne.w     step_scene_target_fast_com42_try_increment_x
        btst      #$0,d0
        bne.b     step_scene_target_fast_com42_try_decrement_y
        btst      #$1,d0
        bne.b     step_scene_target_fast_com42_try_increment_y
        move.b    $ffb9f9.l,d0
        btst      #$6,d0
        bne.w     step_scene_target_fast_com42_confirm_input
        btst      #$4,d0
        bne.w     step_scene_target_fast_com42_cancel_input
        rts

; Try decrement y.
step_scene_target_fast_com42_try_decrement_y:
        tst.b     $76(a0)
        bne.b     step_scene_target_fast_com42_apply_decrement_y
        rts

; Apply decrement y.
step_scene_target_fast_com42_apply_decrement_y:
        subq.b    #$1,$76(a0)
        clr.l     motion_x(a0)
        move.l    #$fff00000,motion_y(a0)
        bra.w     step_scene_target_fast_com42_check_motion_limits

; Try increment y.
step_scene_target_fast_com42_try_increment_y:
        clr.w     d0
        move.b    $76(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc3f6.l,d0
        bcs.b     step_scene_target_fast_com42_apply_increment_y
        rts

; Apply increment y.
step_scene_target_fast_com42_apply_increment_y:
        move.b    d0,$76(a0)
        clr.l     motion_x(a0)
        move.l    #$100000,motion_y(a0)
        bra.w     step_scene_target_fast_com42_check_motion_limits

; Try decrement x.
step_scene_target_fast_com42_try_decrement_x:
        tst.b     $75(a0)
        bne.b     step_scene_target_fast_com42_apply_decrement_x
        rts

; Apply decrement x.
step_scene_target_fast_com42_apply_decrement_x:
        subq.b    #$1,$75(a0)
        move.l    #$fff00000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_scene_target_fast_com42_check_motion_limits

; Try increment x.
step_scene_target_fast_com42_try_increment_x:
        clr.w     d0
        move.b    $75(a0),d0
        addq.w    #$1,d0
        cmp.w     $ffc3f4.l,d0
        bcs.b     step_scene_target_fast_com42_apply_increment_x
        rts

; Apply increment x.
step_scene_target_fast_com42_apply_increment_x:
        move.b    d0,$75(a0)
        move.l    #$100000,motion_x(a0)
        clr.l     motion_y(a0)
        bra.w     step_scene_target_fast_com42_check_motion_limits

; Check motion limits.
step_scene_target_fast_com42_check_motion_limits:
        tst.w     motion_x(a0)
        bne.w     step_scene_target_fast_com42_check_x_limits
        tst.w     motion_y(a0)
        bpl.b     step_scene_target_fast_com42_check_negative_y_limit
        clr.w     d0
        move.b    $76(a0),d0
        sub.w     $ffc3f2.l,d0
        bne.w     step_scene_target_fast_com42_publish_motion_and_resume
        move.b    #$1,$ffc3fc.l
        bra.w     step_scene_target_fast_com42_publish_motion_and_resume

; Check negative y limit.
step_scene_target_fast_com42_check_negative_y_limit:
        clr.w     d0
        move.b    $76(a0),d0
        sub.w     $ffc3f2.l,d0
        cmpi.w    #$7,d0
        bne.w     step_scene_target_fast_com42_publish_motion_and_resume
        move.b    #$2,$ffc3fc.l
        bra.w     step_scene_target_fast_com42_publish_motion_and_resume

; Check x limits.
step_scene_target_fast_com42_check_x_limits:
        tst.w     motion_x(a0)
        bpl.b     step_scene_target_fast_com42_check_positive_x_limit
        clr.w     d0
        move.b    $75(a0),d0
        sub.w     $ffc3f0.l,d0
        bne.w     step_scene_target_fast_com42_publish_motion_and_resume
        move.b    #$4,$ffc3fc.l
        bra.w     step_scene_target_fast_com42_publish_motion_and_resume

; Check positive x limit.
step_scene_target_fast_com42_check_positive_x_limit:
        clr.w     d0
        move.b    $75(a0),d0
        sub.w     $ffc3f0.l,d0
        cmpi.w    #$b,d0
        bne.w     step_scene_target_fast_com42_publish_motion_and_resume
        move.b    #$8,$ffc3fc.l
        bra.w     step_scene_target_fast_com42_publish_motion_and_resume

; Publish motion and resume.
step_scene_target_fast_com42_publish_motion_and_resume:
        move.w    motion_x(a0),$ffc6f8.l
        move.w    motion_y(a0),$ffc6fa.l
        bsr.w     existing_helper_473e
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bsr.w     existing_helper_5f90
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        movea.l   a0,a1
        bsr.w     existing_prepare_record_search_scene_grid_59c6
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        move.l    #step_scene_target_fast_com42_resume,task_callback(a0)
        bra.w     step_scene_target_fast_com42_resume

; Cancel input.
step_scene_target_fast_com42_cancel_input:
        move.w    #$1,$ffc546.l
        clr.w     $ffc48c.l
        movea.l   saved_callback(a0),a1
        move.l    a1,task_callback(a0)
        rts

; Confirm input.
step_scene_target_fast_com42_confirm_input:
        bsr.w     existing_find_other_record_in_grid_cell_abda
        bcc.b     step_scene_target_fast_com42_restore_callback
        rts

; Restore callback.
step_scene_target_fast_com42_restore_callback:
        clr.w     $ffc48c.l
        movea.l   saved_callback(a0),a1
        move.l    a1,task_callback(a0)
        rts
