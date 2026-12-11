; Select record byte +$5E and pass it to the existing state lookup.
; A1 is the record pointer supplied by the matched field caller.
; COM_10.P [0xA6A2,0xA6AC); 10 bytes in 30 verified copies.

        org     $00ffa6a2

lookup_record_state     equ     $00ffa6b6

prepare_record_field_5e_lookup:
        clr.w   d1
        move.b  $5e(a1),d1
        bra.w   lookup_record_state

prepare_record_field_5e_lookup_end:
        ifne    prepare_record_field_5e_lookup_end-prepare_record_field_5e_lookup-$a
        fail    "prepare_record_field_5e_lookup size changed"
        endif
