; Compute the bounded battle-grid window around the current actor.
; BTL_11.D +$0B20, vector slot $00. A1 supplies the actor coordinates.
; The routine stores the bounded origin, two grid pointers, and the inclusive
; window width and height. It does not transfer or render the grid.

        org     $00210b20

compute_actor_grid_window:
        move.w  $00ffce00.l,d1
        move.w  d1,d4
        move.w  d1,d5
        clr.w   d2
        move.b  $42(a1),d2
        sub.w   d1,d2
        cmp.w   $0021ad9e.l,d2
        bge.b   .x_min_ready
        clr.w   d2
        clr.w   d4
        move.b  $42(a1),d4
.x_min_ready:
        clr.w   d3
        move.b  $43(a1),d3
        sub.w   d1,d3
        cmp.w   $0021ada2.l,d3
        bge.b   .y_min_ready
        clr.w   d3
        clr.w   d5
        move.b  $43(a1),d5
.y_min_ready:
        move.w  d2,$00ffce02.l
        move.w  d3,$00ffce04.l
        lsl.w   #1,d2
        lsl.w   #1,d3
        mulu.w  $0021aba2.l,d3
        movea.l $00ffcfb4.l,a2
        add.w   d2,d3
        adda.w  d3,a2
        move.l  a2,$00ffce0a.l
        movea.l $00ffcfb0.l,a3
        adda.w  d3,a3
        move.l  a3,$00ffce0e.l
        addq.w  #1,d4
        clr.w   d0
        move.b  $42(a1),d0
        add.w   d1,d0
        cmp.w   $0021ada0.l,d0
        bcs.b   .x_max_ready
        move.w  $0021ada0.l,d0
        subq.w  #1,d0
.x_max_ready:
        sub.b   $42(a1),d0
        add.w   d0,d4
        move.w  d4,$00ffce06.l
        addq.w  #1,d5
        clr.w   d0
        move.b  $43(a1),d0
        add.w   d1,d0
        cmp.w   $0021ada4.l,d0
        bcs.b   .y_max_ready
        move.w  $0021ada4.l,d0
        subq.w  #1,d0
.y_max_ready:
        sub.b   $43(a1),d0
        add.w   d0,d5
        move.w  d5,$00ffce08.l
        rts

compute_actor_grid_window_end:
        ifne    compute_actor_grid_window_end-compute_actor_grid_window-$bc
        fail    "actor grid window size changed"
        endif
