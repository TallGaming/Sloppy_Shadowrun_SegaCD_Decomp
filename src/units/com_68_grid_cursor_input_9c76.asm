; COM_68.P [9C76,9E42), 460 bytes.
; Record grid-cursor input loop. Caller 9C44 belongs to the selected-record
; cursor workflow; input bytes FFC3FA/F9 choose four directions or two exits.
; Bounds 21ABA2/4 limit cell 41/42; preserved 9E42 screens a proposed cell
; and rejected moves undo it. Accepted moves use +/-80000 velocity and
; view-origin margins to request scrolling through 21ABD0/2. Saved callback
; 38 is restored on exit, with distinct flags FFCE5A or 21ABE4. These grid,
; record and view dependencies support inferred game ownership. Helpers
; preserved; precise field meanings, supplier and runtime unknown.
        org $FF9C76
com_68_grid_cursor_input_9c76:
        movem.l   (a7)+,d1
        move.l    d1,$38(a0)
        move.l    #$ff9c86,$2(a0)
.poll_input:
        bsr.w     $ff523c
        move.b    ($ffc3fa).l,d0
        btst      #$2,d0
        bne.w     .left
        btst      #$3,d0
        bne.w     .right
        btst      #$0,d0
        bne.s     .up
        btst      #$1,d0
        bne.s     .down
        move.b    ($ffc3f9).l,d0
        btst      #$6,d0
        bne.w     .exit_second
        btst      #$4,d0
        bne.w     .exit_first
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
        bcs.s     .at_9d00
        move.b    #$1,$2c(a0)
.at_9d00:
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
        bcc.s     .at_9d4c
        move.b    #$1,$2c(a0)
.at_9d4c:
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
        bcs.s     .at_9d8c
        move.b    #$1,$2c(a0)
.at_9d8c:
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
        bcc.s     .at_9dd8
        move.b    #$1,$2c(a0)
.at_9dd8:
        bra.w     .animate_move
.animate_move:
        move.w    #$2,d0
        bsr.w     $ff3f06
        tst.b     $2c(a0)
        beq.s     .continue_input
        move.w    $12(a0),($21abd0).l
        move.w    $16(a0),($21abd2).l
        bsr.w     $ff3d62
.continue_input:
        bsr.w     $ff3f1e
        bsr.w     $ff6a70
        move.l    #$ff9c86,$2(a0)
        bra.w     .poll_input
.exit_first:
        move.w    #$1,($ffce5a).l
        clr.w     ($ffce14).l
        movea.l   $38(a0),a1
        move.l    a1,$2(a0)
        rts       
.exit_second:
        move.w    #$1,($21abe4).l
        clr.w     ($ffce14).l
        movea.l   $38(a0),a1
        move.l    a1,$2(a0)
        rts       
        ifne *-$FF9E42
        fail "com_68_grid_cursor_input_9c76 end mismatch"
        endif
