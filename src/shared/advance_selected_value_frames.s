; Step the two-byte value slots in the task record.
; COM_10.P [0x55FC,0x563A); 62 bytes in 32 overlays.
; A0 is the task record. A slot of $FFFF is a sentinel. The record
; count, slot bounds and the external value-update helper remain unproven.

        org     $00ff55fc

value_slot_count equ     $0021abfa

advance_selected_value_frames:
        ; The task delay controls when a new pass starts.
        subq.b  #1,$23(a0)
        beq.b   .begin_pass
        rts
.begin_pass:
        move.b  $22(a0),$23(a0)
        move.w  value_slot_count.l,d4
        subq.w  #1,d4
        movea.l a0,a2
        adda.l  #$48,a2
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
        bsr.w   advance_selected_value_frames+$a4
.next_slot:
        addq.l  #2,a2
        dbra    d4,.slot
.done:
        rts

advance_selected_value_frames_end:
        ifne    advance_selected_value_frames_end-advance_selected_value_frames-$3e
        fail    "advance_selected_value_frames size changed"
        endif
