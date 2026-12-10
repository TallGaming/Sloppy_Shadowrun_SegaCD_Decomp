; Step the two-byte value slots in the task record.
; COM_10.P [0x563A,0x56A0); 102 bytes in 32 overlays.
; A0 is the task record. A slot of $FFFF is a sentinel. The record
; count, slot bounds and the external value-update helper remain unproven.

        org     $00ff563a

value_slot_count equ     $0021abfa

step_value_frames_with_delay:
        ; The task delay controls when a new pass starts.
        subq.b  #1,$23(a0)
        beq.b   .begin_pass
        rts
.begin_pass:
        move.b  $22(a0),$23(a0)
        addq.b  #1,$22(a0)
        move.w  value_slot_count.l,d4
        subq.w  #1,d4
        movea.l a0,a2
        adda.l  #$48,a2
        clr.w   d5
.slot:
        cmpi.w  #$ffff,(a2)
        beq.b   .completed
        tst.b   $01(a2)
        bne.b   .decrement_delay
        move.b  (a2),d1
        andi.b  #3,d1
        beq.b   .completed
        bne.b   .advance_value
.decrement_delay:
        subq.b  #1,$01(a2)
.advance_value:
        ; Increment the slot value, wrapping 24 back to zero.
        move.b  (a2),d1
        addq.b  #1,d1
        cmpi.b  #$18,d1
        bcs.b   .store_value
        clr.b   d1
.store_value:
        move.b  d1,(a2)
        bsr.w   step_value_frames_with_delay+$66
        bra.b   .next_slot
.completed:
        addq.w  #1,d5
.next_slot:
        addq.l  #2,a2
        dbra    d4,.slot
        cmp.w   $26(a0),d5
        bne.b   .done
        clr.w   $26(a0)
.done:
        rts

step_value_frames_with_delay_end:
        ifne    step_value_frames_with_delay_end-step_value_frames_with_delay-$66
        fail    "step_value_frames_with_delay size changed"
        endif
