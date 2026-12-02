; COM_68.P [8D74,8DF6), grid coordinate triplet generation.
; Seed the current coordinate, choose a direction from FFC01E, and generate
; three subsequent pairs. Preserved 8D04 can reject each step; rejected
; output is backed up while the running coordinates continue. Retain byte wrap.
; Overlay grid state supports inferred game ownership; runtime unobserved.
        org $FF8D74
build_grid_coordinate_run:
        move.w #$FFFF,($FFCF88).l
        move.b ($FFBFE4).l,d0
        move.b ($FFBFE5).l,d1
        move.b d0,($21AD74).l
        move.b d1,($21AD75).l
        move.b #$FF,d2
        move.b #0,d3
        move.w #2,d6
        lea ($21AD76).l,a1
        cmpi.b #0,($FFC01E).l
        beq.s .loop
        move.b #1,d2
        cmpi.b #4,($FFC01E).l
        beq.s .loop
        clr.b d2
        move.b #$FF,d3
        cmpi.b #2,($FFC01E).l
        beq.s .loop
        move.b #1,d3
.loop:
        add.b d2,d0
        add.b d3,d1
        move.b d0,(a1)+
        move.b d1,(a1)+
        tst.w ($FFCF88).l
        beq.s .continue
        bsr.w $FF8D04
        bcc.s .continue
        sub.b d2,-2(a1)
        sub.b d3,-1(a1)
.continue:
        dbra d6,.loop
        rts
        ifne *-$FF8DF6
        fail "COM_68 grid coordinate run end mismatch"
        endif
