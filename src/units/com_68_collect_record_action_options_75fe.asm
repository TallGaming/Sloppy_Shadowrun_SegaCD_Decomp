; Filter twenty actor action records into slot and value pairs.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff75fe

selected_actor      equ     $0021abd4
slot_table          equ     $00ffcfec
option_pairs        equ     $0023e800
selected_row        equ     $00ffced8
row_count           equ     $00ff6aa8
option_limit        equ     $00ffc04d
com_68_collect_record_action_options_75fe:
        ; D0 counts source slots. D5 counts emitted pairs.
        movea.l selected_actor.l,a1
        move.b  $5a(a1),d4
        movea.l slot_table.l,a2
        lea.l   option_pairs.l,a3
        move.w  #19,d6
        clr.w   d5
        clr.w   d0
scan_slot:
        move.b  (a2),d1
        beq.b   advance_slot
        bpl.b   check_limit
        ; Keep a flagged option only for the current selection.
        cmp.b   d4,d0
        bne.b   advance_slot
        andi.b  #$7f,d1
        move.w  d5,selected_row.l
check_limit:
        cmp.b   option_limit.l,d1
        bcc.b   advance_slot
        move.b  d0,(a3)+
        move.b  d1,(a3)+
        addq.w  #1,d5
advance_slot:
        addq.w  #1,d0
        addq.l  #4,a2
        dbra    d6,scan_slot

        ; On counter expiry, terminate the list and publish its size.
        move.b  #$ff,(a3)
        move.w  d5,row_count.l
        rts
