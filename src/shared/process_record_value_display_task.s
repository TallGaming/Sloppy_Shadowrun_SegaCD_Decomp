; Update the selected record value display over successive task ticks.
; COM_10.P [0x6294,0x6442); 430 bytes in 30 overlays.
; The task stores the remaining count and digit code in its record.
; Modes 1 and 2 increase the second displayed value; other modes reduce
; one of the two values. The caller link at +$30 is released at completion.
; Helper internals and the source record field meanings remain unproved.

        org     $00ff6294

wait_task_tick                  equ $00ff3cea
prepare_value_display           equ $00ff6442
emit_value_digit                equ $00ff2f94
end_record_task                 equ $00ff3ca8
record_display_mode             equ $0021ad52
current_record                  equ $0021abde
first_value                     equ $0021ac40
second_value                    equ $0021ac41
first_delta                     equ $0021ac02
second_delta                    equ $0021ac00
requested_increase              equ $0021abf4

process_record_value_display_task:
        bsr.w   wait_task_tick
        bsr.w   prepare_value_display
        bsr.w   wait_task_tick
        cmpi.b  #1,record_display_mode.l
        beq.w   .increase
        cmpi.b  #2,record_display_mode.l
        beq.w   .increase

; Copy the two displayed record bytes and select the field to decrease.
        movea.l current_record.l,a1
        move.b  $79(a1),second_value.l
        move.b  $78(a1),first_value.l
        move.w  #$9800,d0
        move.w  first_delta.l,d1
        beq.b   .select_second
        move.b  $78(a1),d0
        beq.w   .decrease_done
        subq.b  #1,d0
        bra.b   .setup_decrease
.select_second:
        move.w  second_delta.l,d1
        beq.w   .decrease_done
        addi.w  #$100,d0
        move.b  $79(a1),d0
        beq.w   .decrease_done
        subq.b  #1,d0
.setup_decrease:
        move.w  d1,$28(a0)
        lsl.b   #4,d0
        ori.b   #6,d0
        move.w  d0,$26(a0)

; Clamp both resulting record values at zero.
        move.b  $78(a1),d0
        sub.b   $0021ac03.l,d0
        bpl.b   .first_nonnegative
        clr.b   d0
.first_nonnegative:
        move.b  d0,first_value.l
        move.b  $79(a1),d0
        sub.b   $0021ac01.l,d0
        bpl.b   .second_nonnegative
        clr.b   d0
.second_nonnegative:
        move.b  d0,second_value.l
        move.w  #1,$22(a0)
.decrease_wait:
        bsr.w   wait_task_tick
        subq.w  #1,$22(a0)
        beq.b   .decrease_step
        rts
.decrease_step:
        move.w  #2,$22(a0)
        move.w  $26(a0),d0
        bsr.w   emit_value_digit
        move.b  $27(a0),d1
        andi.b  #$f,d1
        subq.b  #1,d1
        bpl.b   .decrease_low_digit
        move.b  $27(a0),d1
        lsr.b   #4,d1
        subq.b  #1,d1
        bmi.w   .decrease_done
        lsl.b   #4,d1
        ori.b   #6,d1
        move.b  d1,$27(a0)
        subq.w  #1,$28(a0)
        beq.b   .decrease_done
        rts
.decrease_low_digit:
        subq.b  #1,$27(a0)
        rts
.decrease_done:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bsr.w   wait_task_tick
        movea.l current_record.l,a1
        move.b  #$d,$7c(a1)
        bra.w   end_record_task

; Increase the second value, with a maximum record byte of ten.
.increase:
        move.w  requested_increase.l,d1
        movea.l current_record.l,a1
        clr.w   d0
        move.b  $79(a1),d0
        add.b   d1,d0
        cmpi.b  #$b,d0
        bcs.b   .increase_bounded
        move.w  #$a,d1
        sub.b   $79(a1),d1
.increase_bounded:
        move.w  d1,$28(a0)
        move.w  d1,second_delta.l
        clr.w   d0
        move.b  $79(a1),d0
        lsl.b   #4,d0
        ori.w   #$9900,d0
        move.w  d0,$26(a0)
        move.b  $79(a1),d0
        add.b   d1,d0
        move.b  d0,$79(a1)
        move.w  #1,$22(a0)
.increase_wait:
        bsr.w   wait_task_tick
        subq.w  #1,$22(a0)
        beq.b   .increase_step
        rts
.increase_step:
        move.w  #2,$22(a0)
        move.w  $26(a0),d0
        bsr.w   emit_value_digit
        move.b  $27(a0),d1
        andi.b  #$f,d1
        addq.b  #1,d1
        cmpi.b  #8,d1
        bcs.b   .increase_low_digit
        move.b  $27(a0),d1
        lsr.b   #4,d1
        addq.b  #1,d1
        lsl.b   #4,d1
        move.b  d1,$27(a0)
        subq.w  #1,$28(a0)
        beq.b   .increase_done
        rts
.increase_low_digit:
        addq.b  #1,$27(a0)
        rts
.increase_done:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bsr.w   wait_task_tick
        bra.w   end_record_task
