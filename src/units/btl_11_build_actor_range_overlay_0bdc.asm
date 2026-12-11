; Build the selected actor's bounded battle-grid range overlay.
; BTL_11.D +$0BDC, vector slot $24. A0 points to the selected record.
; The routine clamps a window to the grid, marks cells by their distance and
; occupancy, and publishes the clipped display rectangle. It writes a RAM
; buffer at $23E800; the display-transfer helpers remain separate.

        org     $00210bdc

build_actor_range_overlay:
        move.w  $0021aaf2.l,d1
        move.w  d1,d4
        move.w  d1,d5
        clr.w   d2
        move.b  $42(a0),d2
        move.w  d2,$0021ad6a.l
        sub.w   d1,d2
        cmp.w   $0021ad9e.l,d2
        bge.b   .x_min_ready
        clr.w   d2
        clr.w   d4
        move.b  $42(a0),d4
.x_min_ready:
        clr.w   d3
        move.b  $43(a0),d3
        move.w  d3,$0021ad6c.l
        sub.w   d1,d3
        cmp.w   $0021ada2.l,d3
        bge.b   .y_min_ready
        clr.w   d3
        clr.w   d5
        move.b  $43(a0),d5
.y_min_ready:
        move.w  d2,$0021ad5a.l
        move.w  d3,$0021ad5c.l
        lsl.w   #1,d2
        lsl.w   #1,d3
        mulu.w  $0021aba2.l,d3
        movea.l $00ffcfb4.l,a2
        add.w   d2,d3
        adda.w  d3,a2
        move.l  a2,$0021ad62.l
        movea.l $00ffcfb0.l,a3
        adda.w  d3,a3
        move.l  a3,$0021ad66.l
        addq.w  #1,d4
        clr.w   d0
        move.b  $42(a0),d0
        add.w   d1,d0
        cmp.w   $0021ada0.l,d0
        bcs.b   .x_max_ready
        move.w  $0021ada0.l,d0
        subq.w  #1,d0
.x_max_ready:
        sub.b   $42(a0),d0
        add.w   d0,d4
        move.w  d4,$0021ad5e.l
        addq.w  #1,d5
        clr.w   d0
        move.b  $43(a0),d0
        add.w   d1,d0
        cmp.w   $0021ada4.l,d0
        bcs.b   .y_max_ready
        move.w  $0021ada4.l,d0
        subq.w  #1,d0
.y_max_ready:
        sub.b   $43(a0),d0
        add.w   d0,d5
        move.w  d5,$0021ad60.l

        ; Visit each cell in the bounded window.
        movea.l $0021ad62.l,a1
        lea     $0023e800.l,a2
        move.w  $0021ad5e.l,d1
        move.w  $0021ad60.l,d2
        subq.w  #1,d1
        subq.w  #1,d2
        move.w  $0021ad5a.l,d4
        move.w  $0021ad5c.l,d5
        clr.w   d6
        clr.w   d7
        move.b  $42(a0),d6
        move.b  $43(a0),d7
.row:
        move.w  d1,d3
        movem.l a1,-(a7)
        movem.l d4,-(a7)
.cell:
        move.w  d6,d0
        sub.w   d4,d0
        bpl.b   .x_distance_ready
        neg.w   d0
.x_distance_ready:
        swap    d4
        move.w  d7,d4
        sub.w   d5,d4
        bpl.b   .y_distance_ready
        neg.w   d4
.y_distance_ready:
        add.w   d4,d0
        swap    d4
        cmp.w   $0021aaf2.l,d0
        bhi.b   .outside_range
        move.b  $1(a1),d0
        beq.b   .outside_range
        cmpi.b  #$fe,d0
        bcs.b   .inside_range
.outside_range:
        move.w  #$8000,(a2)+
        bra.b   .next_cell
.inside_range:
        move.w  #$c693,(a2)+
.next_cell:
        addq.l  #2,a1
        addq.w  #1,d4
        dbra    d3,.cell
        movem.l (a7)+,d4
        movem.l (a7)+,a1
        adda.w  $0021aba2.l,a1
        adda.w  $0021aba2.l,a1
        addq.w  #1,d5
        dbra    d2,.row

        ; Publish the window position and clip it to the visible grid.
        move.w  $0021ad5a.l,d2
        move.w  $0021ad5c.l,d3
        sub.w   $0021ab9e.l,d2
        sub.w   $0021aba0.l,d3
        movem.l d2-d3,-(a7)
        move.w  d2,d4
        move.w  d3,d5
        lsl.w   #2,d2
        lsl.w   #8,d3
        add.w   d3,d2
        addi.w  #$c000,d2
        move.w  d2,$00ffceb4.l
        movem.l (a7)+,d2-d3
        move.b  $0021ad5f.l,$00ffceb6.l
        move.b  $0021ad61.l,$00ffceb7.l
        add.w   $0021ad5e.l,d4
        add.w   $0021ad60.l,d5
        cmpi.w  #$14,d4
        bcs.b   .width_ready
        move.w  #$14,d4
        sub.w   d2,d4
        move.b  d4,$00ffceb6.l
.width_ready:
        cmpi.w  #$e,d5
        bcs.b   .height_ready
        move.w  #$e,d5
        sub.w   d3,d5
        move.b  d5,$00ffceb7.l
.height_ready:
        rts

build_actor_range_overlay_end:
        ifne    build_actor_range_overlay_end-build_actor_range_overlay-$1d4
        fail    "actor range overlay size changed"
        endif
