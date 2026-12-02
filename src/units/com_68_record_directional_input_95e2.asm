; COM_68.P [95E2,9864), 642 bytes.
; Record movement input handler, called at 9388 in the local selected-record
; state workflow. Direction byte 43 changes input priority; FFC3F8 chooses
; a proposed cell 41/42 under grid bounds 21ABA2/4. Preserved 51FA screens
; moves; rejection undoes the cell change and tail-branches to preserved
; 412E. Accepted velocity +/-10000 drives view-edge tests against origin
; 21AB9E/A0, publishes direction bits at 21ABAA and scroll deltas 21ABD0/2.
; Accumulate button bits in record 2D across the animation; final exits
; send local codes 2/3 through 8FB0 and restore callback 38. These record,
; grid and view dependencies support inferred game ownership. Helpers/data
; preserved; exact field semantics, supplier and runtime unknown.
        org $FF95E2
com_68_record_directional_input_95e2:
        movem.l   (a7)+,d1
        move.l    d1,$38(a0)
        move.l    #$ff95f2,$2(a0)
.poll_input:
        btst      #$1,$43(a0)
        bne.s     .horizontal_priority
        move.b    ($ffc3f8).l,d0
        btst      #$0,d0
        bne.s     .up
        btst      #$1,d0
        bne.w     .down
        btst      #$2,d0
        bne.w     .left
        btst      #$3,d0
        bne.w     .right
        bra.s     .test_buttons
.horizontal_priority:
        move.b    ($ffc3f8).l,d0
        btst      #$2,d0
        bne.w     .left
        btst      #$3,d0
        bne.w     .right
        btst      #$0,d0
        bne.s     .up
        btst      #$1,d0
        bne.s     .down
.test_buttons:
        bsr.w     $ff40cc
        move.b    ($ffc3f9).l,d0
        or.b      $2d(a0),d0
        btst      #$6,d0
        bne.w     .exit_second
        btst      #$4,d0
        bne.w     .exit_first
        rts       
.up:
        move.b    #$6,$43(a0)
        bsr.w     $ff5302
        tst.b     $42(a0)
        beq.w     $ff412e
        subq.b    #$1,$42(a0)
        bsr.w     $ff51fa
        bcc.s     .accept_up
        addq.b    #$1,$42(a0)
        bra.w     $ff412e
.accept_up:
        clr.l     $12(a0)
        move.l    #$ffff0000,$16(a0)
        bra.w     .test_scroll
.down:
        move.b    #$2,$43(a0)
        bsr.w     $ff5302
        clr.w     d0
        move.b    $42(a0),d0
        addq.w    #$1,d0
        cmp.w     ($21aba4).l,d0
        bcc.w     $ff412e
        move.b    d0,$42(a0)
        bsr.w     $ff51fa
        bcc.s     .accept_down
        subq.b    #$1,$42(a0)
        bra.w     $ff412e
.accept_down:
        clr.l     $12(a0)
        move.l    #$10000,$16(a0)
        bra.w     .test_scroll
.left:
        move.b    #$4,$43(a0)
        bsr.w     $ff5302
        tst.b     $41(a0)
        beq.w     $ff412e
        subq.b    #$1,$41(a0)
        bsr.w     $ff51fa
        bcc.s     .accept_left
        addq.b    #$1,$41(a0)
        bra.w     $ff412e
.accept_left:
        move.l    #$ffff0000,$12(a0)
        clr.l     $16(a0)
        bra.w     .test_scroll
.right:
        move.b    #$0,$43(a0)
        bsr.w     $ff5302
        clr.w     d0
        move.b    $41(a0),d0
        addq.w    #$1,d0
        cmp.w     ($21aba2).l,d0
        bcc.w     $ff412e
        move.b    d0,$41(a0)
        bsr.w     $ff51fa
        bcc.s     .accept_right
        subq.b    #$1,$41(a0)
        bra.w     $ff412e
.accept_right:
        move.l    #$10000,$12(a0)
        clr.l     $16(a0)
        bra.w     .test_scroll
.test_scroll:
        tst.w     $12(a0)
        bne.w     .horizontal_scroll
        tst.w     $16(a0)
        bpl.s     .vertical_positive
        clr.b     $2c(a0)
        move.b    #$7,d0
        add.b     ($21aba1).l,d0
        cmp.b     $42(a0),d0
        bcs.w     .animate_move
        move.b    #$1,($21abaa).l
        move.b    #$1,$2c(a0)
        bra.w     .animate_move
.vertical_positive:
        clr.b     $2c(a0)
        move.b    #$7,d0
        add.b     ($21aba1).l,d0
        cmp.b     $42(a0),d0
        bhi.w     .animate_move
        move.b    #$2,($21abaa).l
        move.b    #$1,$2c(a0)
        bra.w     .animate_move
.horizontal_scroll:
        tst.w     $12(a0)
        bpl.s     .horizontal_positive
        clr.b     $2c(a0)
        move.b    #$a,d0
        add.b     ($21ab9f).l,d0
        cmp.b     $41(a0),d0
        bcs.s     .animate_move
        move.b    #$4,($21abaa).l
        move.b    #$1,$2c(a0)
        bra.w     .animate_move
.horizontal_positive:
        clr.b     $2c(a0)
        move.b    #$a,d0
        add.b     ($21ab9f).l,d0
        cmp.b     $41(a0),d0
        bhi.s     .animate_move
        move.b    #$8,($21abaa).l
        move.b    #$1,$2c(a0)
        bra.w     .animate_move
.animate_move:
        move.w    #$10,d0
        bsr.w     $ff3f06
        bsr.w     $ff3f38
        tst.b     $2c(a0)
        beq.s     .finish_move
        move.w    $12(a0),($21abd0).l
        move.w    $16(a0),($21abd2).l
        bsr.w     $ff3d62
.finish_move:
        bsr.w     $ff40cc
        move.b    ($ffc3f9).l,d0
        or.b      d0,$2d(a0)
        bsr.w     $ff3f1e
        move.l    #$ff95f2,$2(a0)
        bra.w     .poll_input
.exit_first:
        move.w    #$3,d0
        move.w    #$1,($ffce5a).l
        bra.s     .restore_callback
.exit_second:
        move.w    #$2,d0
.restore_callback:
        bsr.w     $ff8fb0
        clr.b     $2d(a0)
        clr.w     ($ffce14).l
        movea.l   $38(a0),a1
        move.l    a1,$2(a0)
        rts       
        ifne *-$FF9864
        fail "com_68_record_directional_input_95e2 end mismatch"
        endif
