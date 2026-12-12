; COM_33.P +$91F6 | 5 mapped copies.
; The record tasks append byte +1 to the same five-slot list that
; find_record_in_slot_list searches. The count selects the next slot.
; This routine does not check the list bound.

        org     $00ff91f6

record_slot_list         equ     $00ffbff6
slot_count               equ     $00ffcfd2

append_record_slot_id:
        move.w  slot_count.l,d0
        lea.l   record_slot_list.l,a2
        move.b  $1(a0),0(a2,d0.w)
        addq.w  #$1,slot_count.l
        rts
