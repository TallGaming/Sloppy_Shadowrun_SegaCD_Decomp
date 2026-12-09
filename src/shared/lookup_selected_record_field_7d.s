; Find selected-record byte +$7D in a sentinel-terminated byte table.
; COM_10.P [0x53BC,0x53EC); 48 bytes in 32 overlays.
; The selected record pointer is at $21ABD4 and the table is at $FFCDE2.
; Store the zero-based index in word +$40 of A0, or zero at the $FF
; terminator. D0-D2, A2 and condition codes change. Table and record
; bounds are not established.

        org     $00ff53bc

selected_record         equ     $0021abd4
field_lookup_table      equ     $00ffcde2

lookup_selected_record_field_7d:
        movea.l selected_record.l,a2
        clr.w   d0
        move.b  $7d(a2),d0
        lea     field_lookup_table.l,a2
        clr.w   d1
.next_entry:
        move.b  (a2)+,d2
        cmpi.b  #$ff,d2
        beq.b   .not_found
        cmp.b   d2,d0
        beq.b   .found
        addq.w  #1,d1
        bra.b   .next_entry
.found:
        move.w  d1,$40(a0)
        rts
.not_found:
        clr.w   $40(a0)
        rts

lookup_selected_record_field_7d_end:
        ifne    lookup_selected_record_field_7d_end-lookup_selected_record_field_7d-$30
        fail    "selected record field 7d lookup size changed"
        endif
