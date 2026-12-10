; Look up a selected-record detail value.
; COM_23.P [0x8CA6,0x8CE2); 60 bytes in 2 game images.
; Compare four record bytes against three caller-provided selectors.
; On a match, use the record value to index the resource table. Matched
; record-detail groups call this helper. Table bounds remain unproven.

        org     $00ff8ca6

record_resource_table          equ     $00ffc6cc

lookup_record_detail_value:
        ; Prepare the record-field scan.
        move.w    #$3,d5
        move.w    #$54,d4
lookup_record_detail_value_next_record_field:
        ; Compare the next record field.
        cmp.b     (a1,d4.w),d1
        beq.b     lookup_record_detail_value_lookup_value
        cmp.b     (a1,d4.w),d2
        beq.b     lookup_record_detail_value_lookup_value
        cmp.b     (a1,d4.w),d3
        beq.b     lookup_record_detail_value_lookup_value
        addq.w    #$1,d4
        dbra      d5,lookup_record_detail_value_next_record_field
        clr.w     d1
        rts
lookup_record_detail_value_lookup_value:
        ; Read the selected resource-table value.
        clr.w     d5
        move.b    (a1,d4.w),d5
        movea.l   record_resource_table.l,a2
        mulu.w    #$16,d5
        clr.w     d1
        move.b    $12(a2,d5.w),d1
        rts

lookup_record_detail_value_end:
        ifne    lookup_record_detail_value_end-lookup_record_detail_value-$3c
        fail    "lookup_record_detail_value size changed"
        endif
