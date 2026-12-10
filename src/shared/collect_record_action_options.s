; Collect available values for a selected record's action options.
; COM_10.P [0x73B2,0x7406); 84 bytes in 30 overlays.
; The source table contains 20 four-byte entries. A zero first byte is
; skipped; negative values are retained only for the record's current
; selection. Buffer, table and selected-record bounds remain unproven.

        org     $00ff73b2

selected_record        equ     $0021abd4
option_table_pointer   equ     $00ffcfea
option_buffer          equ     $0023e800
value_limit            equ     $00ffc04d
selected_option        equ     $00ffced4
option_count           equ     $00ff6784

collect_record_action_options:
        movea.l selected_record.l,a1
        move.b  $5a(a1),d4
        movea.l option_table_pointer.l,a2
        lea     option_buffer.l,a3
        move.w  #$13,d6
        clr.w   d5
        clr.w   d0
.entry:
        move.b  (a2),d1
        beq.b   .next_entry
        bpl.b   .test_limit
        cmp.b   d4,d0
        bne.b   .next_entry
        andi.b  #$7f,d1
        move.w  d5,selected_option.l
.test_limit:
        cmp.b   value_limit.l,d1
        bcc.b   .next_entry
        move.b  d0,(a3)+
        move.b  d1,(a3)+
        addq.w  #1,d5
.next_entry:
        addq.w  #1,d0
        addq.l  #4,a2
        dbra    d6,.entry
        move.b  #$ff,(a3)
        move.w  d5,option_count.l
        rts

collect_record_action_options_end:
        ifne    collect_record_action_options_end-collect_record_action_options-$54
        fail    "record action options size changed"
        endif
