; Find selected-record byte +$7E in a sentinel-terminated byte table.
; COM_10.P [0x540E,0x543E); 48 bytes in 32 overlays.
; The selected record pointer is at $21ABD4 and the table is at $FFCDEA.
; Store the zero-based index in word +$40 of A0, or zero at the $FF
; terminator. D0-D2, A2 and condition codes change. Table and record
; bounds are not established.

        org     $00ff540e

selected_record         equ     $0021abd4
field_lookup_table      equ     $00ffcdea

lookup_selected_record_field_7e:
        movea.l selected_record.l,a2
        clr.w   d0
        move.b  $7e(a2),d0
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

lookup_selected_record_field_7e_end:
        ifne    lookup_selected_record_field_7e_end-lookup_selected_record_field_7e-$30
        fail    "selected record field 7e lookup size changed"
        endif
