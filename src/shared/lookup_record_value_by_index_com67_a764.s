; Shadowrun Sega CD -- selected-record value lookup.
;
; Reference COM_67.P [0xA764,0xA778), 20 bytes;
; all 2 occurrences have mapped direct callers. The COM_68
; callers lie in the mapped +$5BF4 path, entered at +$5B7E and linked to
; matched selected-record mode fields. Table bounds remain unproven.

        org     $00ffa764

record_value_index             equ     $0021ac1a
overlay_record_value_table     equ     $00ffa668

lookup_record_value_by_index_com67_a764:
        ; Return the table byte selected by the record-value index.
        move.w  record_value_index.l,d0
        lea.l   overlay_record_value_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

lookup_record_value_by_index_com67_a764_end:
        ifne    lookup_record_value_by_index_com67_a764_end-$00ffa778
        fail    "lookup_record_value_by_index_com67_a764 size changed"
        endif
