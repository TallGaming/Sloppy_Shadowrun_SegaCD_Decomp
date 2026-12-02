; COM_68.P [9956,9B3C), 486 bytes.
; Grid-cursor movement from live input or recorded bytes. Caller 9932
; enters this record workflow. Mode byte 2D selects live FFC3FA/F9 or
; one byte from record stream 3C, advancing the stored cursor. Four
; direction paths update cell 41/42 within 21ABA2/4, screen via 9E42 and
; undo rejected moves. Accepted motion updates maintained view bounds
; 9B3C and scroll deltas 21ABD0/2. Exit restores callback 38; live-input
; confirmation also invokes maintained selection validation 9E92. This
; record/grid/input coupling supports inferred game ownership. Helpers,
; data and alternate cursor routine 9C76 remain independent; supplier/runtime unknown.
        org $FF9956
com_68_grid_cursor_live_or_stream_9956:
        movem.l   (a7)+,d1
        move.l    d1,$38(a0)
        move.l    #$ff9966,$2(a0)
.poll_input:
        bsr.w     $ff523c
        tst.b     $2d(a0)
        beq.s     .live_input
        movea.l   $3c(a0),a1
        move.b    (a1)+,d0
        move.b    d0,d1
        move.l    a1,$3c(a0)
        bra.s     .dispatch_input
.live_input:
        move.b    ($ffc3fa).l,d0
        move.b    ($ffc3f9).l,d1
.dispatch_input:
        btst      #$2,d0
        bne.w     .left
        btst      #$3,d0
        bne.w     .right
        btst      #$0,d0
        bne.s     .up
        btst      #$1,d0
        bne.s     .down
        btst      #$6,d1
        bne.w     .confirm
        btst      #$4,d1
        bne.w     .cancel
        rts       
.up:
        clr.b     $2c(a0)
        tst.b     $42(a0)
        bne.s     .try_up
        rts       
.try_up:
        subq.b    #$1,$42(a0)
        bsr.w     $ff9e42
        bcc.s     .accept_up
        addq.b    #$1,$42(a0)
        rts       
.accept_up:
        clr.l     $12(a0)
        move.l    #$fff80000,$16(a0)
        move.w    ($21aba0).l,d0
        addq.w    #$1,d0
        cmp.b     $42(a0),d0
        bcs.s     .at_99f4
        move.b    #$1,$2c(a0)
.at_99f4:
        bra.w     .animate_move
.down:
        clr.b     $2c(a0)
        clr.w     d0
        move.b    $42(a0),d0
        addq.w    #$1,d0
        cmp.w     ($21aba4).l,d0
        bcs.s     .try_down
        rts       
.try_down:
        move.b    d0,$42(a0)
        bsr.w     $ff9e42
        bcc.s     .accept_down
        subq.b    #$1,$42(a0)
        rts       
.accept_down:
        clr.l     $12(a0)
        move.l    #$80000,$16(a0)
        move.w    ($21aba0).l,d0
        addi.w    #$b,d0
        cmp.b     $42(a0),d0
        bcc.s     .at_9a40
        move.b    #$1,$2c(a0)
.at_9a40:
        bra.w     .animate_move
.left:
        clr.b     $2c(a0)
        tst.b     $41(a0)
        bne.s     .try_left
        rts       
.try_left:
        subq.b    #$1,$41(a0)
        bsr.w     $ff9e42
        bcc.s     .accept_left
        addq.b    #$1,$41(a0)
        rts       
.accept_left:
        clr.l     $16(a0)
        move.l    #$fff80000,$12(a0)
        move.w    ($21ab9e).l,d0
        addq.w    #$1,d0
        cmp.b     $41(a0),d0
        bcs.s     .at_9a80
        move.b    #$1,$2c(a0)
.at_9a80:
        bra.w     .animate_move
.right:
        clr.b     $2c(a0)
        clr.w     d0
        move.b    $41(a0),d0
        addq.w    #$1,d0
        cmp.w     ($21aba2).l,d0
        bcs.s     .try_right
        rts       
.try_right:
        move.b    d0,$41(a0)
        bsr.w     $ff9e42
        bcc.s     .accept_right
        subq.b    #$1,$41(a0)
        rts       
.accept_right:
        clr.l     $16(a0)
        move.l    #$80000,$12(a0)
        move.w    ($21ab9e).l,d0
        addi.w    #$11,d0
        cmp.b     $41(a0),d0
        bcc.s     .at_9acc
        move.b    #$1,$2c(a0)
.at_9acc:
        bra.w     .animate_move
.animate_move:
        move.w    #$2,d0
        bsr.w     $ff3f06
        bsr.w     $ff3f38
        bsr.w     $ff9c0e
        bsr.w     $ff9b3c
        tst.b     $2c(a0)
        beq.s     .continue_input
        move.w    $12(a0),($21abd0).l
        move.w    $16(a0),($21abd2).l
        bsr.w     $ff3d62
.continue_input:
        bsr.w     $ff3f1e
        move.l    #$ff9966,$2(a0)
        bra.w     .poll_input
.cancel:
        clr.w     ($ffce14).l
        movea.l   $38(a0),a1
        move.l    a1,$2(a0)
        rts       
.confirm:
        tst.b     $2d(a0)
        bne.s     .restore_callback
        bsr.w     $ff9e92
        bcc.s     .restore_callback
        rts       
.restore_callback:
        clr.w     ($ffce14).l
        movea.l   $38(a0),a1
        move.l    a1,$2(a0)
        rts       
        ifne *-$FF9B3C
        fail "com_68_grid_cursor_live_or_stream_9956 end mismatch"
        endif
