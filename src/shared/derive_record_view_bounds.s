; Shadowrun Sega CD -- derive view-relative bounds for a record
;
; COM_10.P [0x9AE2,0x9BC6), 228 bytes, in 30 COM overlays.
; Input: A0 points to a record. Bytes +$42/+$43 contain its X/Y grid cells;
; words +$0A/+$0E supply the low position nibbles. $21AB9E/$21ABA0 contain
; the scene grid origin. D2/D3 become view-relative half-cell coordinates.
; The routine writes quadrant flags to $FFCFCE and record +$09, then writes
; view descriptors at $21AC24-$21AC2B. It uses D0, D1 and D6 as scratch.
; The helper at entry+$E4 takes D0.W/D1.W and returns D0.W; the tail branch
; at entry-$6B4E receives D0.W=$8900. Both helper bodies are identical in
; all 30 copies. Other helper side effects and runtime behavior are unknown.

        org     $00ff9ae2

grid_origin_x           equ     $0021ab9e
grid_origin_y           equ     $0021aba0
view_flags              equ     $00ffcfce
horizontal_descriptor   equ     $0021ac24
vertical_edge_start     equ     $0021ac26
vertical_edge_remaining equ     $0021ac27
vertical_descriptor     equ     $0021ac28
horizontal_edge_start   equ     $0021ac2a
horizontal_edge_remain  equ     $0021ac2b

derive_record_view_bounds:
        clr.w   d2
        move.b  $42(a0),d2
        sub.w   grid_origin_x.l,d2
        lsl.w   #1,d2
        move.w  $0a(a0),d0
        andi.w  #$000f,d0
        lsr.w   #3,d0
        add.w   d0,d2
        clr.w   d3
        move.b  $43(a0),d3
        sub.w   grid_origin_y.l,d3
        lsl.w   #1,d3
        move.w  $0e(a0),d0
        andi.w  #$000f,d0
        lsr.w   #3,d0
        add.w   d0,d3

        ; Set flags for the upper and left portions of the view.
        clr.w   d0
        cmpi.w  #$000e,d3
        bcc.b   .test_x
        move.w  #1,d0
.test_x:
        cmpi.w  #$0014,d2
        bcc.b   .publish_flags
        ori.w   #2,d0
.publish_flags:
        move.w  d0,view_flags.l
        move.b  d0,$09(a0)
        move.w  d2,d0
        addq.w  #1,d0
        move.w  #1,d1
        bsr.w   derive_record_view_bounds+$e4
        move.w  d0,horizontal_descriptor.l

        ; At the rightmost X position, clear the vertical edge descriptor.
        cmpi.w  #$0026,d2
        bne.b   .vertical_edges
        clr.w   vertical_edge_start.l
        bra.w   .finish
.vertical_edges:
        move.w  d3,d0
        subq.w  #1,d0
        bpl.b   .vertical_start
        clr.w   d0
.vertical_start:
        move.b  d0,vertical_edge_start.l
        move.w  d3,d0
        subq.w  #1,d0
        move.w  #$0018,d6
        sub.w   d0,d6
        tst.w   d6
        bpl.b   .vertical_remaining
        clr.w   d6
.vertical_remaining:
        move.b  d6,vertical_edge_remaining.l
        move.w  #1,d0
        move.w  d3,d1
        addq.w  #1,d1
        bsr.w   derive_record_view_bounds+$e4
        move.w  d0,vertical_descriptor.l

        ; At the bottom Y position, clear the horizontal edge descriptor.
        cmpi.w  #$001a,d3
        bne.b   .horizontal_edges
        clr.w   horizontal_edge_start.l
        bra.b   .finish
.horizontal_edges:
        move.w  d2,d0
        subq.w  #1,d0
        bpl.b   .horizontal_start
        clr.w   d0
.horizontal_start:
        move.b  d0,horizontal_edge_start.l
        move.w  d2,d0
        move.w  #$0025,d6
        sub.w   d0,d6
        tst.w   d6
        bpl.b   .horizontal_remaining
        clr.w   d6
.horizontal_remaining:
        move.b  d6,horizontal_edge_remain.l
.finish:
        move.w  #$8900,d0
        bra.w   derive_record_view_bounds-$6b4e

derive_record_view_bounds_end:
        ifne    derive_record_view_bounds_end-derive_record_view_bounds-$e4
        fail    "record view bounds size changed"
        endif
