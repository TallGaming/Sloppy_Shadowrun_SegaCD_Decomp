; Select record byte +$60 and pass it to the existing state lookup.
; A1 is the record pointer supplied by the matched summary caller.
; COM_10.P [0xA698,0xA6A2); 10 bytes in 30 verified copies.

        org     $00ffa698

lookup_record_state     equ     $00ffa6b6

prepare_record_field_60_lookup:
        clr.w   d1
        move.b  $60(a1),d1
        bra.w   lookup_record_state

prepare_record_field_60_lookup_end:
        ifne    prepare_record_field_60_lookup_end-prepare_record_field_60_lookup-$a
        fail    "prepare_record_field_60_lookup size changed"
        endif
