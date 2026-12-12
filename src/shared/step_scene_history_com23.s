; Run scene direction input and record each accepted grid step.
; COM_23.P +$7F66, COM_24.P +$7F66

        org     $00ff7df6

scene_state             equ     $00ffc602
step_status             equ     $00ffc6d8
pending_action          equ     $00ffc6d9
direction_keys          equ     $00ffb8f8
action_keys             equ     $00ffb8f9
saved_column            equ     $00ffc5ee
saved_row               equ     $00ffc5ef
history_index           equ     $00ffc470
history_position        equ     $00ffc472
history_direction       equ     $00ffc572
direction_table         equ     $00ff809a
update_scene_5f2c       equ     $00ff5f2c
update_scene_5ef0       equ     $00ff5ef0
initialize_history      equ     $00ff80ca
read_record_6de4        equ     $00ff6de4
test_grid_cell          equ     $00ff8122
update_frame            equ     $00ff32f8
start_timer             equ     $00ff3132
advance_frame           equ     $00ff3164
update_scene_scroll     equ     $00ff420e
wait_or_save            equ     $00ff314a
scene_task              equ     $00ff94ae

; Callback registered at +$7D80. State 1 waits. States 2 and 3
; restore the saved location or pass control to the next scene task.
scene_input_callback:
        cmpi.b  #1,scene_state.l
        beq.b   .wait
        cmpi.b  #2,scene_state.l
        beq.w   restore_position
        cmpi.b  #3,scene_state.l
        beq.w   resume_scene
        bra.w   .poll
.wait:
        rts
.poll:
        clr.w   step_status.l
        bsr.w   step_scene_history_com23
        move.b  step_status.l,d0
        beq.b   .test_key
        move.b  d0,pending_action.l
        rts
.test_key:
        move.b  action_keys.l,d0
        or.b    $2c(a0),d0
        btst    #6,d0
        beq.w   .done
        move.b  #2,pending_action.l
.done:
        rts

restore_position:
        clr.b   scene_state.l
        move.b  saved_column.l,$75(a0)
        move.b  saved_row.l,$76(a0)
        bsr.w   update_scene_5f2c
        bsr.w   update_scene_5ef0
        bsr.w   initialize_history
        rts

; The callback at +$7EEA also enters here.
resume_scene:
        movea.l a0,a1
        bsr.w   read_record_6de4
        move.w  d0,$ffc3b8.l
        bsr.w   update_scene_5ef0
        bsr.w   update_scene_5f2c
        clr.b   $7c(a0)
        move.l  #scene_task,2(a0)
        rts

        ds.b    204     ; Other scene callbacks, +$7E9A through +$7F65.

; First pressed direction wins. Each descriptor occupies 12 bytes.
step_scene_history_com23:
        clr.w   d2
        move.b  direction_keys.l,d0
        btst    #0,d0
        bne.b   .direction
        addq.w  #1,d2
        btst    #1,d0
        bne.b   .direction
        addq.w  #1,d2
        btst    #2,d0
        bne.b   .direction
        addq.w  #1,d2
        btst    #3,d0
        bne.b   .direction
        move.b  action_keys.l,$2c(a0)
        rts
.direction:
        addq.w  #1,$ffc744.l
        lsl.w   #2,d2
        move.w  d2,d3
        lsl.w   #1,d2
        add.w   d3,d2
        lea     direction_table.l,a2
        move.b  (a2,d2.w),$30(a0)
        move.b  1(a2,d2.w),$31(a0)
        move.l  2(a2,d2.w),$12(a0)
        move.l  6(a2,d2.w),$16(a0)
        move.b  $a(a2,d2.w),d0
        move.b  $b(a2,d2.w),d1
        add.b   $75(a0),d0
        add.b   $76(a0),d1
        move.b  $75(a0),$ffc3ce.l
        move.b  $76(a0),$ffc3cf.l
        bsr.w   test_grid_cell
        bcc.b   .accept
        bsr.w   update_frame
        rts

; Discard the local return PC on success. Continue through the
; scheduled callback after updating the scroll and history arrays.
.accept:
        movem.l (a7)+,d2
        move.b  d0,$75(a0)
        move.b  d1,$76(a0)
        move.w  #8,d0
        bsr.w   start_timer
        bsr.w   advance_frame
        bsr.w   update_frame
        move.w  $12(a0),$ffc5f8.l
        move.w  $16(a0),$ffc5fa.l
        bsr.w   update_scene_scroll
        move.w  history_index.l,d0
        subq.w  #1,d0
        andi.w  #$3f,d0
        move.w  d0,history_index.l
        move.w  d0,d1
        lsl.w   #2,d0
        lea     history_position.l,a1
        lea     history_direction.l,a2
        move.w  $a(a0),(a1,d0.w)
        move.w  $e(a0),2(a1,d0.w)
        move.b  $30(a0),(a2,d1.w)
        move.b  action_keys.l,$2c(a0)
        bsr.w   wait_or_save
        move.b  $75(a0),saved_column.l
        move.b  $76(a0),saved_row.l
        move.l  #scene_input_callback,2(a0)
        bra.w   repeat_input

        ds.b    28      ; Preserve the independent block at +$807A.
repeat_input:
        bra.w   scene_input_callback
