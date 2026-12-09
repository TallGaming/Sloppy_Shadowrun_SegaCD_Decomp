; Search a bounded record grid in the supplied direction order.
; COM_42.P [0x5BEA,0x5CD4); 234 bytes in 6 overlays.
; A2 addresses the current cell; D2/D3 are X/Y and D4 is row stride.
; A3 receives coordinate pairs. D6/D7 are the inclusive right/bottom
; bounds. D1 is set when the target is found. A cell byte marks visits.
; The caller at +$5BE0 prepares the order, cursor and area bounds.
; Recursion depth, grid bounds and output capacity are not established.

        org     $00ff5bea

area_left                    equ     $00ffc47a
area_top                     equ     $00ffc47c
target_x                     equ     $00ffc4e6
target_y                     equ     $00ffc4e7
direction_order              equ     $00ffc4e8

search_record_grid_path:
        ; Mark the cell and append its coordinates before testing the target.
        move.b    #$1,$1(a2)
        move.b    d2,(a3)+
        move.b    d3,(a3)+
        lea.l     direction_order.l,a4
        cmp.b     target_x.l,d2
        bne.b     .next_direction
        cmp.b     target_y.l,d3
        bne.b     .next_direction
        move.w    #$1,d1
.next_direction:
        ; Dispatch the next direction from the caller-prepared order.
        move.b    (a4),d0
        beq.b     .step_right
        cmpi.b    #$1,d0
        beq.b     .step_down
        cmpi.b    #$2,d0
        beq.b     .step_left
        cmpi.b    #$3,d0
        beq.b     .step_up
        bra.w     .path_exhausted
.step_right:
        ; Test the right neighbor; preserve traversal state across recursion.
        tst.w     d1
        bne.w     .return
        cmp.w     d6,d2
        bcc.b     .advance_after_right
        tst.b     $3(a2)
        bne.b     .advance_after_right
        movem.l   d2-d4/a2/a4,-(a7)
        addq.l    #$2,a2
        addq.w    #$1,d2
        bsr.b     search_record_grid_path
        movem.l   (a7)+,d2-d4/a2/a4
.advance_after_right:
        bra.w     .advance_direction
.step_down:
        ; Test the lower neighbor.
        tst.w     d1
        bne.w     .return
        cmp.w     d7,d3
        bcc.b     .advance_after_down
        tst.b     $1(a2,d4.w)
        bne.b     .advance_after_down
        movem.l   d2-d4/a2/a4,-(a7)
        adda.w    d4,a2
        addq.w    #$1,d3
        bsr.b     search_record_grid_path
        movem.l   (a7)+,d2-d4/a2/a4
.advance_after_down:
        bra.w     .advance_direction
.step_left:
        ; Test the left neighbor.
        tst.w     d1
        bne.w     .return
        cmp.w     area_left.l,d2
        beq.b     .advance_after_left
        tst.b     -$1(a2)
        bne.b     .advance_after_left
        movem.l   d2-d4/a2/a4,-(a7)
        subq.l    #$2,a2
        subq.w    #$1,d2
        bsr.w     search_record_grid_path
        movem.l   (a7)+,d2-d4/a2/a4
.advance_after_left:
        bra.w     .advance_direction
.step_up:
        ; Test the upper neighbor.
        tst.w     d1
        bne.w     .return
        cmp.w     area_top.l,d3
        beq.b     .advance_after_up
        move.w    d4,d5
        neg.w     d5
        tst.b     $1(a2,d5.w)
        bne.b     .advance_after_up
        movem.l   d2-d4/a2/a4,-(a7)
        suba.w    d4,a2
        subq.w    #$1,d3
        bsr.w     search_record_grid_path
        movem.l   (a7)+,d2-d4/a2/a4
.advance_after_up:
        bra.w     .advance_direction
.advance_direction:
        ; Try the next direction unless a recursive call found the target.
        addq.l    #$1,a4
        tst.w     d1
        bne.b     .return
        bra.w     .next_direction
.path_exhausted:
        ; Remove this coordinate pair when the search did not find a path.
        tst.w     d1
        bne.b     .return
        subq.l    #$2,a3
        rts
.return:
        rts

search_record_grid_path_end:
        ifne    search_record_grid_path_end-search_record_grid_path-$ea
        fail    "search_record_grid_path size changed"
        endif
