; COM_68.P [9B3C,9C02): derive record-relative view bounds.
; Callers 98E2/9AE0/B686 update the same selected-record/grid lifecycle.
; Convert record coordinates 41/42 against overlay origin 21AB9E/A0 and
; low position nibbles, publish quadrant flags and clamped edge extents.
; Preserved 9C02 converts coordinate pairs; 31E8 handles final state 8900.
; Overlay record/view coupling supports inferred game ownership; precise
; field/helper meanings, supplier and runtime unknown. Helpers preserved.
        org $FF9B3C
record_view_bounds:
        clr.w d2
        move.b $41(a0),d2
        sub.w ($21AB9E).l,d2
        lsl.w #1,d2
        move.w $A(a0),d0
        andi.w #$F,d0
        lsr.w #3,d0
        add.w d0,d2
        clr.w d3
        move.b $42(a0),d3
        sub.w ($21ABA0).l,d3
        lsl.w #1,d3
        move.w $E(a0),d0
        andi.w #$F,d0
        lsr.w #3,d0
        add.w d0,d3
        clr.w d0
        cmpi.w #$E,d3
        bcs.s .test_x
        move.w #1,d0
.test_x:
        cmpi.w #$14,d2
        bcs.s .publish_flags
        ori.w #2,d0
.publish_flags:
        move.w d0,($FFCFD0).l
        move.b d0,$9(a0)
        move.w d2,d0
        addq.w #1,d0
        move.w #1,d1
        bsr.w $FF9C02
        move.w d0,($21AC24).l
        move.w d3,d0
        subq.w #1,d0
        bpl.s .top
        clr.w d0
.top:
        move.b d0,($21AC26).l
        move.w d3,d0
        subq.w #1,d0
        move.w #$18,d6
        sub.w d0,d6
        tst.w d6
        bpl.s .bottom
        clr.w d6
.bottom:
        move.b d6,($21AC27).l
        move.w #1,d0
        move.w d3,d1
        addq.w #1,d1
        bsr.w $FF9C02
        move.w d0,($21AC28).l
        move.w d2,d0
        subq.w #1,d0
        bpl.s .left
        clr.w d0
.left:
        move.b d0,($21AC2A).l
        move.w d2,d0
        move.w #$24,d6
        sub.w d0,d6
        tst.w d6
        bpl.s .right
        clr.w d6
.right:
        move.b d6,($21AC2B).l
        move.w #$8900,d0
        bra.w $FF31E8
        ifne *-$FF9C02
        fail "COM_68 record view bounds end mismatch"
        endif
