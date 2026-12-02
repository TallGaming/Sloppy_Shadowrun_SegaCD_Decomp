; COM_68.P [B9C2,BB66), 420 bytes.
; Combined axis movement with rejected-cell rollback. Caller B968 follows
; a record direction/velocity selector; this body chooses vertical when
; velocity 12 is zero, otherwise horizontal. Save cell 41/42 at FFCF88/89,
; clear the old grid cell through maintained 5166, step, and screen via
; preserved BBAC. Rejection restores coordinates, reassigns cell using
; maintained 5196 and retries without consuming the step count at 28.
; Accepted steps wait, publish view scrolling through 21ABD0/2 if needed,
; and resume the saved callback at 38 after the last step. The maintained
; cell helpers and grid/view origins establish inferred game ownership.
; Helpers/data preserved; supplier and runtime unknown.
        org $FFB9C2
com_68_record_axis_step_with_rollback_b9c2:
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        tst.w     $12(a0)
        bne.w     .horizontal_step
.vertical_step:
        move.b    $41(a0),($ffcf88).l
        move.b    $42(a0),($ffcf89).l
        bsr.w     $ff5166
        bsr.w     $ff3f1e
        tst.w     $16(a0)
        bpl.s     .vertical_positive
        clr.b     $2c(a0)
        subq.b    #$1,$42(a0)
        tst.b     $2d(a0)
        beq.s     .screen_vertical
        move.b    #$7,d0
        add.b     ($21aba1).l,d0
        cmp.b     $42(a0),d0
        bcs.w     .screen_vertical
        move.b    #$1,$2c(a0)
        bra.w     .screen_vertical
.vertical_positive:
        clr.b     $2c(a0)
        addq.b    #$1,$42(a0)
        tst.b     $2d(a0)
        beq.s     .screen_vertical
        move.b    #$7,d0
        add.b     ($21aba1).l,d0
        cmp.b     $42(a0),d0
        bhi.s     .screen_vertical
        move.b    #$1,$2c(a0)
.screen_vertical:
        bsr.w     $ffbbac
        bcc.s     .accept_vertical
        move.b    ($ffcf88).l,$41(a0)
        move.b    ($ffcf89).l,$42(a0)
        bsr.w     $ff5196
        bra.w     .vertical_step
.accept_vertical:
        bsr.w     $ff5196
        move.w    #$10,d0
        bsr.w     $ff3f06
        bsr.w     $ff3f38
        tst.b     $2c(a0)
        beq.s     .finish_vertical_step
        move.w    $16(a0),($21abd2).l
        clr.w     ($21abd0).l
        jsr       ($ff3d62).l
.finish_vertical_step:
        bsr.w     $ff40cc
        bsr.w     $ff3f1e
        subq.w    #$1,$28(a0)
        bne.w     .vertical_step
        movea.l   $38(a0),a2
        jmp       (a2)
.horizontal_step:
        move.b    $41(a0),($ffcf88).l
        move.b    $42(a0),($ffcf89).l
        bsr.w     $ff5166
        bsr.w     $ff3f1e
        tst.w     $12(a0)
        bpl.s     .horizontal_positive
        clr.b     $2c(a0)
        subq.b    #$1,$41(a0)
        tst.b     $2d(a0)
        beq.s     .screen_horizontal
        move.b    #$a,d0
        add.b     ($21ab9f).l,d0
        cmp.b     $41(a0),d0
        bcs.w     .screen_horizontal
        move.b    #$1,$2c(a0)
        bra.w     .screen_horizontal
.horizontal_positive:
        clr.b     $2c(a0)
        addq.b    #$1,$41(a0)
        tst.b     $2d(a0)
        beq.s     .screen_horizontal
        move.b    #$a,d0
        add.b     ($21ab9f).l,d0
        cmp.b     $41(a0),d0
        bhi.s     .screen_horizontal
        move.b    #$1,$2c(a0)
.screen_horizontal:
        bsr.w     $ffbbac
        bcc.s     .accept_horizontal
        move.b    ($ffcf88).l,$41(a0)
        move.b    ($ffcf89).l,$42(a0)
        bsr.w     $ff5196
        bra.w     .horizontal_step
.accept_horizontal:
        bsr.w     $ff5196
        move.w    #$10,d0
        bsr.w     $ff3f06
        bsr.w     $ff3f38
        tst.b     $2c(a0)
        beq.s     .finish_horizontal_step
        move.w    $12(a0),($21abd0).l
        clr.w     ($21abd2).l
        jsr       ($ff3d62).l
.finish_horizontal_step:
        bsr.w     $ff40cc
        bsr.w     $ff3f1e
        subq.w    #$1,$28(a0)
        bne.w     .horizontal_step
        movea.l   $38(a0),a1
        jmp       (a1)
        ifne *-$FFBB66
        fail "com_68_record_axis_step_with_rollback_b9c2 end mismatch"
        endif
