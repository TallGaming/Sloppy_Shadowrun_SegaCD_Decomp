; COM_68.P [A7FE,A862), mode 1/2 selected-record value setup.
; Invoke preserved record decoder using byte 5A, publish seven values
; at 21AD8E..94, a local word with 21AC18 override, and lookup value
; FFCE00. Maintained A6DA scans the seven-byte list; 5A8A reaches this
; through mode dispatcher 5AA8. The record/list/mode lifecycle supports
; inferred game ownership; meanings/supplier/runtime remain unknown.
; Decoder, lookup table, callers and all input data preserved.
        org $FFA7FE
setup_mode_pair_record_values:
        bsr.w $FFB032
        move.b $5A(a1),d0
        bsr.w $FFAE4E
        move.l ($21AB08).l,($21AD8E).l
        move.w ($21AB10).l,($21AD92).l
        move.b ($21AB12).l,($21AD94).l
        clr.w d0
        move.b ($21AB0D).l,d0
        move.w d0,($21ABE6).l
        tst.w ($21AC18).l
        beq.b .lookup
        move.w #1,($21ABE6).l
.lookup:
        clr.w d2
        move.b ($21AB04).l,d2
        lea ($FFA674).l,a2
        clr.w d0
        move.b (a2,d2.w),d0
        move.w d0,($FFCE00).l
        rts
        ifne *-$FFA862
        fail "COM_68 mode pair values end mismatch"
        endif
