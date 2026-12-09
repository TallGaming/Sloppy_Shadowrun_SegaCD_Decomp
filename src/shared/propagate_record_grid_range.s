; Propagate a record range through the paired scene grids.
; COM_42.P [0x5A20,0x5AE6); 198 bytes in 6 overlays.
; A2/A3 point to corresponding grid cells, D2/D3 are coordinates,
; D4 is the row stride, and D1 is the remaining range. Set the cell
; range byte and mark the paired word; recurse into eligible neighbors.
; The local caller reads the record at +$7F and the grid setup identifies
; the paired scene grids. Recursion depth and bounds are not established.

        org     $00ff5a20

grid_width                   equ     $00ffc3f4
grid_height                  equ     $00ffc3f6
skip_cell_helper             equ     $00ffc7d6
grid_cell_helper             equ     $00ff5d18

propagate_record_grid_range:
        ; Mark this grid cell and optionally call the existing cell helper.
        move.b    d1,$1(a2)
        ori.w     #$8000,(a3)
        tst.w     skip_cell_helper.l
        bne.b     .try_right
        bsr.w     grid_cell_helper
.try_right:
        ; Visit right when the range, boundary and prior cell value permit it.
        cmpi.w    #$2,d1
        bcs.b     .try_down
        move.w    grid_width.l,d0
        subq.w    #$1,d0
        cmp.w     d0,d2
        bcc.b     .try_down
        move.b    $3(a2),d0
        cmp.b     $1(a2),d0
        bcc.b     .try_down
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        addq.l    #$2,a2
        addq.l    #$2,a3
        addq.w    #$1,d2
        bsr.b     propagate_record_grid_range
        movem.l   (a7)+,d1-d5/a2-a3
.try_down:
        ; Visit down under the same range and cell-value rules.
        cmpi.w    #$2,d1
        bcs.b     .try_left
        move.w    grid_height.l,d0
        subq.w    #$1,d0
        cmp.w     d0,d3
        bcc.b     .try_left
        move.b    $1(a2,d4.w),d0
        cmp.b     $1(a2),d0
        bcc.b     .try_left
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        adda.w    d4,a2
        adda.w    d4,a3
        addq.w    #$1,d3
        bsr.b     propagate_record_grid_range
        movem.l   (a7)+,d1-d5/a2-a3
.try_left:
        ; Visit left.
        cmpi.w    #$2,d1
        bcs.b     .try_up
        tst.w     d2
        beq.b     .try_up
        move.b    -$1(a2),d0
        cmp.b     $1(a2),d0
        bcc.b     .try_up
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        subq.l    #$2,a2
        subq.l    #$2,a3
        subq.w    #$1,d2
        bsr.w     propagate_record_grid_range
        movem.l   (a7)+,d1-d5/a2-a3
.try_up:
        ; Visit up.
        cmpi.w    #$2,d1
        bcs.b     .return
        tst.w     d3
        beq.b     .return
        move.w    d4,d5
        neg.w     d5
        move.b    $1(a2,d5.w),d0
        cmp.b     $1(a2),d0
        bcc.b     .return
        movem.l   d1-d5/a2-a3,-(a7)
        subq.w    #$1,d1
        suba.w    d4,a2
        suba.w    d4,a3
        subq.w    #$1,d3
        bsr.w     propagate_record_grid_range
        movem.l   (a7)+,d1-d5/a2-a3
.return:
        rts

propagate_record_grid_range_end:
        ifne    propagate_record_grid_range_end-propagate_record_grid_range-$c6
        fail    "propagate_record_grid_range size changed"
        endif
