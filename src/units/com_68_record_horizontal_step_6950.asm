; COM_68.P [6950,6A30),224 bytes.
; Horizontal counterpart of maintained vertical step 6870,in this overlay only.
; Callers 685C/6864 choose axis order from target 28/29 and current 41/42.
; Save return callback at 3C; step horizontal position using signed fixed-point
; velocity 12,direction 0/4 and distance 26. View edge 21AB9F+10 triggers
; scroll publication through 21ABD0/2. These record/grid/view dependencies
; support inferred game ownership. Helpers preserved; supplier/runtime unknown.
; Explicit branch widths,MOVEM masks and absolute widths retain exact encoding.
        org $FF6950
com_68_record_horizontal_step_6950:
        movem.l   (a7)+,d0
        move.l    d0,$3c(a0)
        clr.l     $16(a0)
        move.b    $28(a0),d0
        sub.b     $41(a0),d0
        beq.w     .at_6a2a
        bmi.s     .at_6982
        andi.w    #$ff,d0
        move.w    d0,$26(a0)
        move.l    #$10000,$12(a0)
        move.b    #$0,$43(a0)
        bra.s     .at_699a
.at_6982:
        neg.b     d0
        andi.w    #$ff,d0
        move.w    d0,$26(a0)
        move.l    #$ffff0000,$12(a0)
        move.b    #$4,$43(a0)
.at_699a:
        bsr.w     $ff5302
.at_699e:
        bsr.w     $ff3f1e
        tst.w     $12(a0)
        bpl.s     .at_69d2
        clr.b     $2c(a0)
        subq.b    #$1,$41(a0)
        tst.b     $40(a0)
        bne.s     .at_69f6
        move.b    #$a,d0
        add.b     ($21ab9f).l,d0
        cmp.b     $41(a0),d0
        bcs.w     .at_69f6
        move.b    #$1,$2c(a0)
        bra.w     .at_69f6
.at_69d2:
        clr.b     $2c(a0)
        addq.b    #$1,$41(a0)
        tst.b     $40(a0)
        bne.s     .at_69f6
        move.b    #$a,d0
        add.b     ($21ab9f).l,d0
        cmp.b     $41(a0),d0
        bhi.s     .at_69f6
        move.b    #$1,$2c(a0)
.at_69f6:
        move.w    #$10,d0
        bsr.w     $ff3f06
        bsr.w     $ff3f38
        tst.b     $2c(a0)
        beq.s     .at_6a1a
        move.w    $12(a0),($21abd0).l
        clr.w     ($21abd2).l
        bsr.w     $ff3d62
.at_6a1a:
        bsr.w     $ff40cc
        bsr.w     $ff3f1e
        subq.w    #$1,$26(a0)
        bne.w     .at_699e
.at_6a2a:
        movea.l   $3c(a0),a1
        jmp       (a1)
        ifne *-$FF6A30
        fail "com_68_record_horizontal_step_6950 end mismatch"
        endif
