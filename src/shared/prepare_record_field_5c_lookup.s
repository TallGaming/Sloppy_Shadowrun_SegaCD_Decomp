; Select record byte +$5C and pass it to the existing state lookup.
; A1 is the record pointer supplied by the matched lookup caller.
; COM_10.P [0xA684,0xA68E); 10 bytes in 31 verified copies.

        org     $00ffa684

lookup_record_state     equ     $00ffa6b6

prepare_record_field_5c_lookup:
        clr.w   d1
        move.b  $5c(a1),d1
        bra.w   lookup_record_state

prepare_record_field_5c_lookup_end:
        ifne    prepare_record_field_5c_lookup_end-prepare_record_field_5c_lookup-$a
        fail    "prepare_record_field_5c_lookup size changed"
        endif
