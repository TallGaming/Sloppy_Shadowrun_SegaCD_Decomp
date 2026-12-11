; Update target action values over task ticks in COM_42-style overlays.
; COM_42.P [0x705A,0x717E); 292 bytes in six overlays.
; The existing setup selects the target record. This task updates its two
; displayed bytes and writes the results back after the display sequence.

        org     $00ff705a

draw_target_action_field        equ $00ff717e
publish_action_record_mode      equ $00ff71ae
wait_task_tick                  equ $00ff36ee
emit_action_digit               equ $00ff3c7c
end_record_task                 equ $00ff36ac
target_record                   equ $00ffc4c0
first_result                    equ $00ffc6f6
second_result                   equ $00ffc6f7
first_delta                     equ $00ffc4e2
second_delta                    equ $00ffc4e0

process_target_action_value_task_com42:
        bsr.w   draw_target_action_field
        bsr.w   wait_task_tick
        bsr.w   publish_action_record_mode
        bsr.w   wait_task_tick
        movea.l target_record.l,a1
        move.b  $74(a1),second_result.l
        move.b  $73(a1),first_result.l
        move.w  #$9800,d0
        move.w  first_delta.l,d1
        beq.b   .select_second
        move.b  $73(a1),d0
        beq.w   .finish_value
        subq.b  #1,d0
        bra.b   .setup
.select_second:
        move.w  second_delta.l,d1
        beq.w   .finish_value
        addi.w  #$100,d0
        move.b  $74(a1),d0
        beq.w   .finish_value
        subq.b  #1,d0
.setup:
        move.w  d1,$28(a0)
        lsl.b   #4,d0
        ori.b   #6,d0
        move.w  d0,$26(a0)
        move.b  $73(a1),d0
        sub.b   $ffc4e3.l,d0
        bpl.b   .first_nonnegative
        clr.b   d0
.first_nonnegative:
        move.b  d0,first_result.l
        move.b  $74(a1),d0
        sub.b   $ffc4e1.l,d0
        bpl.b   .second_nonnegative
        clr.b   d0
.second_nonnegative:
        move.b  d0,second_result.l
        move.w  #1,$22(a0)
.wait_digit:
        bsr.w   wait_task_tick
        subq.w  #1,$22(a0)
        beq.b   .advance_digit
        rts
.advance_digit:
        move.w  #2,$22(a0)
        move.w  $26(a0),d0
        bsr.w   emit_action_digit
        move.b  $27(a0),d1
        andi.b  #$f,d1
        subq.b  #1,d1
        bpl.b   .advance_low_digit
        move.b  $27(a0),d1
        lsr.b   #4,d1
        subq.b  #1,d1
        bmi.w   .finish_value
        lsl.b   #4,d1
        ori.b   #6,d1
        move.b  d1,$27(a0)
        subq.w  #1,$28(a0)
        beq.b   .finish_value
        rts
.advance_low_digit:
        subq.b  #1,$27(a0)
        rts

; Wait for the parent and commit the two result bytes.
.finish_value:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        tst.b   $2c(a1)
        bne.w   .commit_values
        rts
.commit_values:
        move.w  #7,d0
        bsr.w   emit_action_digit
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        movea.l target_record.l,a1
        move.b  first_result.l,$73(a1)
        move.b  second_result.l,$74(a1)
        bra.w   end_record_task
