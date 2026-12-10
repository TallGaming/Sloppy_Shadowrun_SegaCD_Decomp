; Advance a record on a grid from live input. The resume entry calls the
; preserved +$4EAC helper and then checks directional input; the four paths
; update +$42/+$43 and motion fields +$12/+$16. The matched grid-cell display
; resolver is called before motion. The two exit paths store their distinct
; result flags and restore the previous task callback.
;
; COM_10.P file+$9c3a; 460 code bytes.
; Each labeled entry and branch target follows the strict code map.
; External helpers and all non-code bytes remain outside this unit.

        org     $00ff9c3a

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
existing_helper_4eac           equ     $00ff4eac
existing_helper_4f2e           equ     $00ff4f2e
existing_helper_674c           equ     $00ff674c
existing_resolve_grid_cell_display_9e06 equ     $00ff9e06


; Entry.
step_grid_input_alt:
        movem.l   (a7)+,d1
        move.l    d1,saved_callback(a0)
        move.l    #step_grid_input_alt_resume,task_callback(a0)

; Resume.
step_grid_input_alt_resume:
        bsr.w     existing_helper_4eac
        bsr.w     existing_helper_4f2e
        move.b    input_primary.l,d0
        btst    #$2,d0
        bne.w     step_grid_input_alt_try_decrement_x
        btst    #$3,d0
        bne.w     step_grid_input_alt_try_increment_x
        btst    #$0,d0
        bne.b     step_grid_input_alt_try_decrement_y
        btst    #$1,d0
        bne.b     step_grid_input_alt_try_increment_y
        move.b    input_secondary.l,d0
        btst    #$6,d0
        bne.w     step_grid_input_alt_confirm_input
        btst    #$4,d0
        bne.w     step_grid_input_alt_cancel_input
        rts

; Try decrement y.
step_grid_input_alt_try_decrement_y:
        clr.b     task_motion_flag(a0)
        tst.b     $43(a0)
        bne.b     step_grid_input_alt_apply_decrement_y
        rts

; Apply decrement y.
step_grid_input_alt_apply_decrement_y:
        subq.b    #$1,$43(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_alt_move_y_negative
        addq.b    #$1,$43(a0)
        rts

; Move y negative.
step_grid_input_alt_move_y_negative:
        clr.l     motion_x(a0)
        move.l    #$fff80000,motion_y(a0)
        move.w    $21aba0.l,d0
        addq.w    #$1,d0
        cmp.b     $43(a0),d0
        bcs.b     step_grid_input_alt_finish_decrement_y
        move.b    #$1,task_motion_flag(a0)

; Finish decrement y.
step_grid_input_alt_finish_decrement_y:
        bra.w     step_grid_input_alt_start_grid_motion

; Try increment y.
step_grid_input_alt_try_increment_y:
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $43(a0),d0
        addq.w    #$1,d0
        cmp.w     $21aba4.l,d0
        bcs.b     step_grid_input_alt_apply_increment_y
        rts

; Apply increment y.
step_grid_input_alt_apply_increment_y:
        move.b    d0,$43(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_alt_move_y_positive
        subq.b    #$1,$43(a0)
        rts

; Move y positive.
step_grid_input_alt_move_y_positive:
        clr.l     motion_x(a0)
        move.l    #$80000,motion_y(a0)
        move.w    $21aba0.l,d0
        addi.w    #$b,d0
        cmp.b     $43(a0),d0
        bcc.b     step_grid_input_alt_finish_increment_y
        move.b    #$1,task_motion_flag(a0)

; Finish increment y.
step_grid_input_alt_finish_increment_y:
        bra.w     step_grid_input_alt_start_grid_motion

; Try decrement x.
step_grid_input_alt_try_decrement_x:
        clr.b     task_motion_flag(a0)
        tst.b     $42(a0)
        bne.b     step_grid_input_alt_apply_decrement_x
        rts

; Apply decrement x.
step_grid_input_alt_apply_decrement_x:
        subq.b    #$1,$42(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_alt_move_x_negative
        addq.b    #$1,$42(a0)
        rts

; Move x negative.
step_grid_input_alt_move_x_negative:
        clr.l     motion_y(a0)
        move.l    #$fff80000,motion_x(a0)
        move.w    $21ab9e.l,d0
        addq.w    #$1,d0
        cmp.b     $42(a0),d0
        bcs.b     step_grid_input_alt_finish_decrement_x
        move.b    #$1,task_motion_flag(a0)

; Finish decrement x.
step_grid_input_alt_finish_decrement_x:
        bra.w     step_grid_input_alt_start_grid_motion

; Try increment x.
step_grid_input_alt_try_increment_x:
        clr.b     task_motion_flag(a0)
        clr.w     d0
        move.b    $42(a0),d0
        addq.w    #$1,d0
        cmp.w     $21aba2.l,d0
        bcs.b     step_grid_input_alt_apply_increment_x
        rts

; Apply increment x.
step_grid_input_alt_apply_increment_x:
        move.b    d0,$42(a0)
        bsr.w     existing_resolve_grid_cell_display_9e06
        bcc.b     step_grid_input_alt_move_x_positive
        subq.b    #$1,$42(a0)
        rts

; Move x positive.
step_grid_input_alt_move_x_positive:
        clr.l     motion_y(a0)
        move.l    #$80000,motion_x(a0)
        move.w    $21ab9e.l,d0
        addi.w    #$11,d0
        cmp.b     $42(a0),d0
        bcc.b     step_grid_input_alt_finish_increment_x
        move.b    #$1,task_motion_flag(a0)

; Finish increment x.
step_grid_input_alt_finish_increment_x:
        bra.w     step_grid_input_alt_start_grid_motion

; Start grid motion.
step_grid_input_alt_start_grid_motion:
        move.w    #$2,d0
        bsr.w     existing_helper_3cd2
        tst.b     task_motion_flag(a0)
        beq.b     step_grid_input_alt_update_grid_task
        move.w    motion_x(a0),$21abd0.l
        move.w    motion_y(a0),$21abd2.l
        bsr.w     existing_helper_3b2e

; Update grid task.
step_grid_input_alt_update_grid_task:
        bsr.w     existing_wait_for_timer_or_save_continuation_3cea
        bsr.w     existing_helper_674c
        move.l    #step_grid_input_alt_resume,task_callback(a0)
        bra.w     step_grid_input_alt_resume

; Cancel input.
step_grid_input_alt_cancel_input:
        move.w    #$1,$ffce5a.l
        clr.w     $ffce14.l
        move.l    saved_callback(a0),task_callback(a0)
        rts

; Confirm input.
step_grid_input_alt_confirm_input:
        move.w    #$1,$21abe4.l
        clr.w     $ffce14.l
        move.l    saved_callback(a0),task_callback(a0)
        rts
