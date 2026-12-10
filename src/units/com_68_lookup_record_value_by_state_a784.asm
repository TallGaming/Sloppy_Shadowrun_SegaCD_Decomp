; Shadowrun Sega CD -- selected-record value lookup.
;
; Reference COM_68.P [0xA784,0xA7A6), 34 bytes;
; all 1 occurrences have mapped direct callers. The COM_68
; callers lie in the mapped +$5BF4 path, entered at +$5B7E and linked to
; matched selected-record mode fields. Table bounds remain unproven.

        org     $00ffa784

record_value_index             equ     $0021ac1c
overlay_record_value_table     equ     $00ffa7a6
query_record_value_state       equ     $00ffa710

com_68_lookup_record_value_by_state_a784:
        ; Select one of two table entries from the current value state.
        bsr.b   query_record_value_state
        tst.w   d1
        beq.b   .lookup_value
        move.w  #1,d1
.lookup_value:
        move.w  record_value_index.l,d0
        lsl.w   #1,d0
        add.w   d1,d0
        lea.l   overlay_record_value_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        rts

com_68_lookup_record_value_by_state_a784_end:
        ifne    com_68_lookup_record_value_by_state_a784_end-$00ffa7a6
        fail    "com_68_lookup_record_value_by_state_a784 size changed"
        endif
