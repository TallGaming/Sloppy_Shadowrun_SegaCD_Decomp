; COM_68.P [46B0,4702): initialize a local record from a packed entry.
; Consume its first byte into record+08, then restore 58 snapshot bytes
; from FFC200 + entry[0]*40 into record+40. Override coordinates and
; selected fields from the remaining entry and invoke preserved helpers.
; Maintained 9210/8A48 call here; snapshot command 238E invokes the
; reciprocal category-filtered writer 244E. Game ownership inferred
; from this record/snapshot/cell lifecycle; meanings/runtime unknown.
        org $FF46B0
restore_record_snapshot:
        move.b (a2)+,$8(a0)
        clr.w d0
        move.b (a2),d0
        mulu.w #$40,d0
        andi.l #$FFFF,d0
        lea ($FFC200).l,a3
        adda.l d0,a3
        move.w #$39,d0
        movea.l a0,a4
        adda.l #$40,a4
.copy:
        move.b (a3)+,(a4)+
        dbra d0,.copy
        move.b $1(a2),$41(a0)
        move.b $2(a2),$42(a0)
        move.b $3(a2),$43(a0)
        move.b $6(a2),$46(a0)
        bsr.w $FF51D8
        bsr.w $FF52D8
        bsr.w $FF5302
        rts
        ifne *-$FF4702
        fail "COM_68 record snapshot restore end mismatch"
        endif
