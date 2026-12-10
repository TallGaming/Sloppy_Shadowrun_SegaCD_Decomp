; Derive signed byte deltas between paired resource fields.
; COM_10.P [0x33B2,0x33D6); 36 bytes in 43 game images.
; The matched record-slot setup passes the resource pointer in $0E(A1).
; For 48 bytes, subtract the first field from the second, shift right
; three bits, and replace the second field. Resource bounds are unproven.

        org     $00ff33b2

derive_resource_field_deltas:
        ; Locate the two fields in the selected record resource.
        movea.l   $e(a1),a2
        movea.l   a2,a3
        adda.l    #$2,a2
        adda.l    #$32,a3
        move.w    #$2f,d0
derive_resource_field_deltas_next_field:
        ; Replace each second-field byte with its scaled delta.
        move.b    (a3),d1
        sub.b     (a2)+,d1
        asr.b     #$3,d1
        move.b    d1,(a3)+
        dbra      d0,derive_resource_field_deltas_next_field
        rts

derive_resource_field_deltas_end:
        ifne    derive_resource_field_deltas_end-derive_resource_field_deltas-$24
        fail    "derive_resource_field_deltas size changed"
        endif
