; Collect occupied actor slots and remember the selected row.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff76b6

selected_actor      equ     $0021abd4
slot_table          equ     $00ffcff0
option_pairs        equ     $0023e800
selected_row        equ     $00ffced8
row_count           equ     $00ff6aa8

com_68_collect_actor_slot_options_76b6:
        ; D0 counts source slots. D5 counts emitted pairs.
        movea.l selected_actor.l,a1
        move.b  $5b(a1),d4
        movea.l slot_table.l,a2
        lea.l   option_pairs.l,a3
        move.w  #7,d6
        clr.w   d5
        clr.w   d0
scan_slot:
        move.b  (a2)+,d1
        beq.b   advance_slot
        move.b  d0,(a3)+
        cmp.b   d4,d0
        bne.b   store_value
        move.w  d5,selected_row.l
store_value:
        move.b  d1,(a3)+
        addq.w  #1,d5
advance_slot:
        addq.w  #1,d0

        dbra    d6,scan_slot

        ; On counter expiry, terminate the list and publish its size.
        move.b  #$ff,(a3)
        move.w  d5,row_count.l
        rts
