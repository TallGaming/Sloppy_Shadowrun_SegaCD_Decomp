; Collect nonzero option slots for the selected record.
; COM_10.P [0x746E,0x74B2); 68 bytes in 30 overlays.
; Writes up to eight index/value pairs and an $FF sentinel. The selected
; record's byte +$5B identifies the current slot. Bounds remain unproven.

        org     $00ff746e

selected_record        equ     $0021abd4
slot_table_pointer     equ     $00ffcfee
option_buffer          equ     $0023e800
selected_option        equ     $00ffced4
option_count           equ     $00ff6784

collect_record_slot_options:
        movea.l selected_record.l,a1
        move.b  $5b(a1),d4
        movea.l slot_table_pointer.l,a2
        lea     option_buffer.l,a3
        move.w  #7,d6
        clr.w   d5
        clr.w   d0
.slot:
        move.b  (a2)+,d1
        beq.b   .next_slot
        move.b  d0,(a3)+
        cmp.b   d4,d0
        bne.b   .write_value
        move.w  d5,selected_option.l
.write_value:
        move.b  d1,(a3)+
        addq.w  #1,d5
.next_slot:
        addq.w  #1,d0
        dbra    d6,.slot
        move.b  #$ff,(a3)
        move.w  d5,option_count.l
        rts

collect_record_slot_options_end:
        ifne    collect_record_slot_options_end-collect_record_slot_options-$44
        fail    "record slot options size changed"
        endif
