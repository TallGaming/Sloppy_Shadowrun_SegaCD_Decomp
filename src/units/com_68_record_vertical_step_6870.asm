; COM_68.P [6870,6950): step record vertically to byte target 29.
; Caller entries 6858/6868 come from the local record-movement dispatcher.
; Consume return address into callback 3C, compute signed vertical distance
; from current cell 42, select direction 2/6 and fixed-point step +/-10000.
; Crossing the view boundary at origin 21ABA1+7 publishes scroll delta
; 21ABD0/2. This record/grid/view protocol supports inferred game ownership.
; Scheduler/scroll helpers preserved; field semantics, supplier/runtime unknown.
        org $FF6870
record_vertical_step:
        movem.l (a7)+,d0
        move.l d0,$3C(a0)
        clr.l $12(a0)
        move.b $29(a0),d0
        sub.b $42(a0),d0
        beq.w .resume
        bmi.s .negative
        andi.w #$FF,d0
        move.w d0,$26(a0)
        move.l #$10000,$16(a0)
        move.b #2,$43(a0)
        bra.s .prepare
.negative:
        neg.b d0
        andi.w #$FF,d0
        move.w d0,$26(a0)
        move.l #$FFFF0000,$16(a0)
        move.b #6,$43(a0)
.prepare:
        bsr.w $FF5302
.step:
        bsr.w $FF3F1E
        tst.w $16(a0)
        bpl.s .positive
        clr.b $2C(a0)
        subq.b #1,$42(a0)
        tst.b $40(a0)
        bne.s .wait
        move.b #7,d0
        add.b ($21ABA1).l,d0
        cmp.b $42(a0),d0
        bcs.w .wait
        move.b #1,$2C(a0)
        bra.w .wait
.positive:
        clr.b $2C(a0)
        addq.b #1,$42(a0)
        tst.b $40(a0)
        bne.s .wait
        move.b #7,d0
        add.b ($21ABA1).l,d0
        cmp.b $42(a0),d0
        bhi.s .wait
        move.b #1,$2C(a0)
.wait:
        move.w #$10,d0
        bsr.w $FF3F06
        bsr.w $FF3F38
        tst.b $2C(a0)
        beq.s .continue
        clr.w ($21ABD0).l
        move.w $16(a0),($21ABD2).l
        bsr.w $FF3D62
.continue:
        bsr.w $FF40CC
        bsr.w $FF3F1E
        subq.w #1,$26(a0)
        bne.w .step
.resume:
        movea.l $3C(a0),a2
        jmp (a2)
        ifne *-$FF6950
        fail "COM_68 record vertical step end mismatch"
        endif
