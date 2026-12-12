; Indexed scene task at +$14DE. The producer at +$1496 saves
; the slot in +$2C and its $8600-series queue word in +$08.
; Commands 2 and 3 raise the value to $200. Command 4 lowers it to
; $100. Command 5 sets $100 immediately. Only command 2 ends the task.

        org     $00ff14de

state_marks             equ $00ffbda0
active_slots            equ $00ffbd9e
append_queue_word       equ $00ff36da
finish_task             equ $00ff3108
wait_task               equ $00ff314a
submit_slot_buffer      equ $00ff1612
stage_slot_value        equ $00ff163a

run_scene_transition:
        bsr.w   stage_slot_value
        bsr.w   wait_task
        bsr.w   submit_slot_buffer
        bsr.w   wait_task
        move.w  8(a0),d0
        bsr.w   append_queue_word
        bra.w   .lower
.poll:
        bsr.w   wait_task
        move.w  $2c(a0),d0
        lea     state_marks.l,a2
        move.b  (a2,d0.w),d1
        cmpi.b  #2,d1
        beq.w   .raise_and_finish
        cmpi.b  #3,d1
        beq.w   .raise
        cmpi.b  #4,d1
        beq.w   .lower
        cmpi.b  #5,d1
        beq.w   .set_low
        rts

.raise_and_finish:
        move.w  #$200,$26(a0)
        bra.b   .check_high
.raise:
        move.w  #$200,$26(a0)
.check_high:
        move.w  $3a(a0),d0
        cmp.w   $26(a0),d0
        beq.w   .read_mark
.raise_step:
        bsr.w   wait_task
        addi.w  #$20,$3a(a0)
        bsr.w   stage_slot_value
        bsr.w   wait_task
        bsr.w   submit_slot_buffer
        bsr.w   wait_task
        move.w  $3a(a0),d0
        cmp.w   $26(a0),d0
        bne.b   .raise_step

; Read the mark again because it can change while the task waits.
.read_mark:
        move.w  $2c(a0),d0
        lea     state_marks.l,a2
        cmpi.b  #2,(a2,d0.w)
        beq.b   .finish
        clr.b   (a2,d0.w)
        bra.w   .poll
.finish:
        clr.b   (a2,d0.w)
        move.w  8(a0),d0
        andi.w  #1,d0
        addi.w  #$8700,d0
        bsr.w   append_queue_word
        move.w  $2c(a0),d0
        bclr    d0,active_slots.l
        bra.w   finish_task

.lower:
        cmpi.w  #$100,$3a(a0)
        beq.b   .activate
.lower_step:
        bsr.w   wait_task
        subi.w  #$20,$3a(a0)
        bsr.w   stage_slot_value
        bsr.w   wait_task
        bsr.w   submit_slot_buffer
        bsr.w   wait_task
        cmpi.w  #$100,$3a(a0)
        bne.b   .lower_step
.activate:
        move.w  $2c(a0),d0
        bset    d0,active_slots.l
        lea     state_marks.l,a2
        clr.b   (a2,d0.w)
        bra.w   .poll

; The immediate path leaves the active-slot mask unchanged.
.set_low:
        move.w  #$100,$3a(a0)
        bsr.w   stage_slot_value
        bsr.w   wait_task
        bsr.w   submit_slot_buffer
        bsr.w   wait_task
        move.w  $2c(a0),d0
        lea     state_marks.l,a2
        clr.b   (a2,d0.w)
        bra.w   .poll
