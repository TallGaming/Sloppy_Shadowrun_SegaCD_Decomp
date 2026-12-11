; Move a grid display record into view and finish its action.
; COM_50.P [0xA0D8,0xA1A0); 200 bytes.
; The parent record supplies position and field +$42. This task waits for
; its display helper, crosses the current view, then releases the parent.

        org     $00ffa0d8

wait_display_ready              equ $00ffa3b2
apply_display_frame             equ $00ffa388
wait_task_tick                  equ $00ff3d3a
step_record_motion              equ $00ff3d54
send_record_action              equ $00ff8fe6
activate_record_display         equ $00ff4efc
end_record_task                 equ $00ff3cf8
current_target_record           equ $0021abde
current_grid_row                equ $0021aba0
view_origin                     equ $00ffc44e
record_flags                    equ $00ffc3ec

com_50_process_record_grid_display_task_a0d8:
        bsr.w   wait_display_ready
        bcs.b   .first_frame
        rts
.first_frame:
        move.b  #$1a,$9(a0)
        bsr.w   apply_display_frame
.leave_view_wait:
        bsr.w   wait_task_tick
        bsr.w   step_record_motion
        move.w  $e(a0),d0
        sub.w   view_origin.l,d0
        bmi.b   .restart_at_grid
        cmpi.w  #$180,d0
        bcc.b   .restart_at_grid
        rts

; Restart from the grid position and move toward the target record.
.restart_at_grid:
        move.w  current_grid_row.l,d0
        lsl.w   #4,d0
        addi.w  #$40,d0
        move.w  d0,$e(a0)
        move.w  #$ffff,$20(a0)
        movea.l current_target_record.l,a1
        move.w  $a(a1),$a(a0)
        move.w  #$100,$22(a0)
        move.l  #$60000,$16(a0)
        move.b  #$1f,$9(a0)
        bsr.w   apply_display_frame
.approach_wait:
        bsr.w   wait_task_tick
        bsr.w   step_record_motion
        move.w  $e(a0),d0
        movea.l current_target_record.l,a1
        cmp.w   $e(a1),d0
        bcc.b   .at_target
        rts
.at_target:
        move.w  #$34,d0
        bsr.w   send_record_action
        move.w  #$100,$22(a0)
        move.l  #$ffa41c,$34(a0)
        movea.l current_target_record.l,a1
        move.w  $42(a1),$42(a0)
        bsr.w   activate_record_display
.finish_wait:
        bsr.w   wait_task_tick
        bsr.w   wait_display_ready
        bcs.b   .finish
        rts
.finish:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        ori.b   #8,record_flags.l
        bra.w   end_record_task
