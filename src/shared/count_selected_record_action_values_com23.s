; Advance the selected-record action values through the COM_23/24 task.
; The caller prepares a record at $FFC3C0. The task stages its two byte
; values, draws the countdown steps, then writes the final values back.
; COM_23.P and COM_24.P file +$6BFC, 292 instruction bytes each.

        org     $00ff6bfc

wait_or_save_continuation        equ $00ff314a
prepare_target_record_tile      equ $00ff6d20
existing_record_helper_6d50     equ $00ff6d50
existing_value_display_36da     equ $00ff36da
finish_record_task              equ $00ff3108
selected_record                 equ $00ffc3c0
value_a_count                   equ $00ffc3e2
value_b_count                   equ $00ffc3e0
staged_value_a                  equ $00ffc5f6
staged_value_b                  equ $00ffc5f7

count_selected_record_action_values_com23:
        bsr.w   prepare_target_record_tile
        bsr.w   wait_or_save_continuation
        bsr.w   existing_record_helper_6d50
        bsr.w   wait_or_save_continuation
        movea.l selected_record.l,a1
        move.b  $74(a1),staged_value_b.l
        move.b  $73(a1),staged_value_a.l
        move.w  #$9800,d0
        move.w  value_a_count.l,d1
        beq.b   use_second_value
        move.b  $73(a1),d0
        beq.w   await_record_completion
        subq.b  #1,d0
        bra.b   start_countdown

use_second_value:
        move.w  value_b_count.l,d1
        beq.w   await_record_completion
        addi.w  #$100,d0
        move.b  $74(a1),d0
        beq.w   await_record_completion
        subq.b  #1,d0

start_countdown:
        move.w  d1,$28(a0)
        lsl.b   #4,d0
        ori.b   #6,d0
        move.w  d0,$26(a0)
        move.b  $73(a1),d0
        sub.b   $ffc3e3.l,d0
        bpl.b   store_first_value
        clr.b   d0
store_first_value:
        move.b  d0,staged_value_a.l
        move.b  $74(a1),d0
        sub.b   $ffc3e1.l,d0
        bpl.b   store_second_value
        clr.b   d0
store_second_value:
        move.b  d0,staged_value_b.l
        move.w  #1,$22(a0)

countdown_wait:
        bsr.w   wait_or_save_continuation
        subq.w  #1,$22(a0)
        beq.b   draw_countdown_step
        rts

draw_countdown_step:
        move.w  #2,$22(a0)
        move.w  $26(a0),d0
        bsr.w   existing_value_display_36da
        move.b  $27(a0),d1
        andi.b  #$f,d1
        subq.b  #1,d1
        bpl.b   decrement_low_digit
        move.b  $27(a0),d1
        lsr.b   #4,d1
        subq.b  #1,d1
        bmi.w   await_record_completion
        lsl.b   #4,d1
        ori.b   #6,d1
        move.b  d1,$27(a0)
        subq.w  #1,$28(a0)
        beq.b   await_record_completion
        rts

decrement_low_digit:
        subq.b  #1,$27(a0)
        rts

; Wait for the related record task, then commit the staged values.
await_record_completion:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bsr.w   wait_or_save_continuation
        movea.l $30(a0),a1
        tst.b   $2c(a1)
        bne.w   commit_values
        rts

commit_values:
        move.w  #7,d0
        bsr.w   existing_value_display_36da
        bsr.w   wait_or_save_continuation
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        movea.l selected_record.l,a1
        move.b  staged_value_a.l,$73(a1)
        move.b  staged_value_b.l,$74(a1)
        bra.w   finish_record_task
