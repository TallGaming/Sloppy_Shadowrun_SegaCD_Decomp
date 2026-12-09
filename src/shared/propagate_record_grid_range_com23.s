; Propagate a record range through the paired COM_23 grids.
; COM_23.P [0x55AE,0x5674); 198 bytes in 2 overlays.
; A2/A3 point to corresponding grid cells, D2/D3 are coordinates,
; D4 is the row stride, and D1 is the remaining range. Set the range
; byte and mark the paired word; recurse into eligible neighbors. The
; COM_42 equivalent is matched. Recursion depth and bounds are unproven.

        org     $00ff55ae

grid_width                     equ     $00ffc2f4
grid_height                    equ     $00ffc2f6
skip_cell_helper               equ     $00ffc73c
grid_cell_helper               equ     $00ff58a6

propagate_record_grid_range_com23:
        ; Mark this cell and optionally call the existing cell helper.
        move.b    d1,$1(a2)
        ori.w     #$8000,(a3)
        tst.w     skip_cell_helper.l
        bne.b     propagate_record_grid_range_com23_try_right
        bsr.w     grid_cell_helper
propagate_record_grid_range_com23_try_right:
        ; Visit the right neighbor when range and boundary permit it.
        cmpi.w    #$2,d1
        bcs.b     propagate_record_grid_range_com23_try_down
        move.w    grid_width.l,d0
        subq.w    #$1,d0
        cmp.w     d0,d2
        bcc.b     propagate_record_grid_range_com23_try_down
        move.b    $3(a2),d0
        cmp.b     $1(a2),d0
        bcc.b     propagate_record_grid_range_com23_try_down
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        addq.l    #$2,a2
        addq.l    #$2,a3
        addq.w    #$1,d2
        bsr.b     propagate_record_grid_range_com23
        movem.l   (a7)+,d1-d5/a2-a3
propagate_record_grid_range_com23_try_down:
        ; Visit the lower neighbor.
        cmpi.w    #$2,d1
        bcs.b     propagate_record_grid_range_com23_try_left
        move.w    grid_height.l,d0
        subq.w    #$1,d0
        cmp.w     d0,d3
        bcc.b     propagate_record_grid_range_com23_try_left
        move.b    $1(a2,d4.w),d0
        cmp.b     $1(a2),d0
        bcc.b     propagate_record_grid_range_com23_try_left
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        adda.w    d4,a2
        adda.w    d4,a3
        addq.w    #$1,d3
        bsr.b     propagate_record_grid_range_com23
        movem.l   (a7)+,d1-d5/a2-a3
propagate_record_grid_range_com23_try_left:
        ; Visit the left neighbor.
        cmpi.w    #$2,d1
        bcs.b     propagate_record_grid_range_com23_try_up
        tst.w     d2
        beq.b     propagate_record_grid_range_com23_try_up
        move.b    -$1(a2),d0
        cmp.b     $1(a2),d0
        bcc.b     propagate_record_grid_range_com23_try_up
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        subq.l    #$2,a2
        subq.l    #$2,a3
        subq.w    #$1,d2
        bsr.w     propagate_record_grid_range_com23
        movem.l   (a7)+,d1-d5/a2-a3
propagate_record_grid_range_com23_try_up:
        ; Visit the upper neighbor.
        cmpi.w    #$2,d1
        bcs.b     propagate_record_grid_range_com23_return
        tst.w     d3
        beq.b     propagate_record_grid_range_com23_return
        move.w    d4,d5
        neg.w     d5
        move.b    $1(a2,d5.w),d0
        cmp.b     $1(a2),d0
        bcc.b     propagate_record_grid_range_com23_return
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        suba.w    d4,a2
        suba.w    d4,a3
        subq.w    #$1,d3
        bsr.w     propagate_record_grid_range_com23
        movem.l   (a7)+,d1-d5/a2-a3
propagate_record_grid_range_com23_return:
        rts

propagate_record_grid_range_com23_end:
        ifne    propagate_record_grid_range_com23_end-propagate_record_grid_range_com23-$c6
        fail    "propagate_record_grid_range_com23 size changed"
        endif
