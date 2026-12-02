; COM_68.P [8346,8382), table A446 entry 2 at A44E.
; Visit 32 records of 80 bytes at FFD000. Keep inactive records and
; categories 1,3,2; clear each other record's cell through maintained
; 5166, then invoke preserved record cleanup 3EDC.
; The specific category/cell lifecycle supports inferred game ownership.
; Category meanings, supplier and runtime remain unknown.
        org $FF8346
cleanup_categories:
        lea ($FFD000).l,a0
        move.w #$1F,d6
.record:
        tst.w 0(a0)
        beq.b .next
        cmpi.b #1,$47(a0)
        beq.b .next
        cmpi.b #3,$47(a0)
        beq.b .next
        cmpi.b #2,$47(a0)
        beq.b .next
        bsr.w $FF5166
        bsr.w $FF3EDC
.next:
        adda.l #$80,a0
        dbra d6,.record
        rts
        ifne *-$FF8382
        fail "COM_68 category cleanup end mismatch"
        endif
