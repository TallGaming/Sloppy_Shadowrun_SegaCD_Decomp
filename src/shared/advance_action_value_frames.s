; Step the two-byte value slots in the task record.
; COM_42.P [0x6AD6,0x6B14); 62 bytes in 6 overlays.
; A0 is the task record. A slot of $FFFF is a sentinel. The record
; count, slot bounds and the external value-update helper remain unproven.

        org     $00ff6ad6

value_slot_count equ     $00ffc4da

advance_action_value_frames:
        ; The task delay controls when a new pass starts.
        subq.b  #1,$23(a0)
        beq.b   .begin_pass
        rts
.begin_pass:
        move.b  $22(a0),$23(a0)
        move.w  value_slot_count.l,d4
        subq.w  #1,d4
        movea.l a0,a2
        adda.l  #$40,a2
.slot:
        cmpi.w  #$ffff,(a2)
        beq.b   .next_slot
        ; Increment the slot value, wrapping 24 back to zero.
        move.b  (a2),d1
        addq.b  #1,d1
        cmpi.b  #$18,d1
        bcs.b   .store_value
        clr.b   d1
.store_value:
        move.b  d1,(a2)
        bsr.w   advance_action_value_frames+$a4
.next_slot:
        addq.l  #2,a2
        dbra    d4,.slot
.done:
        rts

advance_action_value_frames_end:
        ifne    advance_action_value_frames_end-advance_action_value_frames-$3e
        fail    "advance_action_value_frames size changed"
        endif
