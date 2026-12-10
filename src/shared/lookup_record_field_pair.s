; Look up a selected record's two field values.
; COM_10.P [0xA6C0,0xA6E4), 36 bytes in the selected overlays. The
; matched COM_68 variant uses the same record field and result bytes.
; Save D0, A3 and A4, use record byte A1+$65 as the lookup index, and
; return the two result bytes in D1.W and D2.W. The helper and its bounds
; remain outside this unit.

        org     $00ffa6c0

record_field_result_one  equ     $0021ab66
record_field_result_two  equ     $0021ab67
existing_record_lookup   equ     $00ffaf42

lookup_record_field_pair:
        movem.l d0/a3-a4,-(a7)
        clr.w   d0
        move.b  $65(a1),d0
        bsr.w   existing_record_lookup
        clr.w   d1
        move.b  record_field_result_one.l,d1
        clr.w   d2
        move.b  record_field_result_two.l,d2
        movem.l (a7)+,d0/a3-a4
        rts

lookup_record_field_pair_end:
        ifne    lookup_record_field_pair_end-lookup_record_field_pair-$24
        fail    "record field pair lookup size changed"
        endif
