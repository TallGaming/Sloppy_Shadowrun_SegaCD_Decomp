; COM_68.P [AC64,ACB0): mode-four selected-record value.
; A nonzero byte 21AB59 is returned directly. Otherwise select record
; byte 48 or 4D using 21AB54, add preserved helper A7CA's D1.w and
; local word 21AD4C, then replace negative/unsigned-below-two values by 2.
; Publish D0.w at 21ABF0. Preserve word-width arithmetic and upper D0.
; Rooted mode handler 4A92 calls here; 5BF4 branches here for mode 4.
; Game ownership inferred from mode/selected-record/table flow;
; field meanings, supplier and runtime unknown; helpers remain preserved.
        org $FFAC64
mode_four_record_value:
        clr.w d0
        move.b ($21AB59).l,d0
        bne.b .publish
        movea.l ($21ABDE).l,a2
        clr.w d0
        tst.b ($21AB54).l
        beq.b .alternate
        move.b $48(a2),d0
        bra.b .combine
.alternate:
        move.b $4D(a2),d0
.combine:
        movea.l ($21ABDA).l,a1
        bsr.w $FFA7CA
        add.w d1,d0
        add.w ($21AD4C).l,d0
        tst.w d0
        bmi.b .minimum
        cmpi.w #2,d0
        bcc.b .publish
.minimum:
        move.w #2,d0
.publish:
        move.w d0,($21ABF0).l
        rts
        ifne *-$FFACB0
        fail "COM_68 mode four record value end mismatch"
        endif
