; Shadowrun Sega CD -- draw a tile frame or its alternate interior
;
; Canonical span: COM_10.P [0x0FE8,0x10F2), 266 bytes, in 31 overlays.
; D2.W and D3.W supply the frame dimensions, D4.W the first interior tile,
; and D5.W the VDP destination. The helper at entry+$2258 returns the row
; stride in D1.W from $FFC3F0 and its local table at entry+$226C. The helper
; at entry-$B2 sets the VDP write address from D5.W and preserves D7.
; D0-D5 and A0-A6 are preserved. D6 and D7 may change; condition codes and
; VDP address/data state change. $FFCFAC selects the alternate interior path.
; The frame path writes tile IDs $E680-$E687 to the VDP data port at $C00000.
; The address helper writes the VDP control port at $C00004.

        org     $00ff0fe8

vdp_data_port           equ     $00c00000
alternate_frame_mode    equ     $00ffcfac

draw_tile_frame:
        movem.l d0-d5,-(a7)
        bsr.w   draw_tile_frame+$2258
        tst.w   alternate_frame_mode.l
        bne.w   .alternate_interior
        subq.w  #2,d2
        subq.w  #1,d3
        lsr.w   #1,d3
        subq.w  #1,d3

        ; Draw the top row: left corner, horizontal run, right corner.
        bsr.w   draw_tile_frame-$b2
        move.w  #$e680,vdp_data_port.l
        move.w  #$e681,d6
        move.w  d2,d0
.top_edge:
        move.w  d6,vdp_data_port.l
        dbra    d0,.top_edge
        move.w  #$e682,vdp_data_port.l

        ; Each loop draws two interior rows with their side tiles.
        add.w   d1,d5
.interior_pair:
        bsr.w   draw_tile_frame-$b2
        move.w  #$e683,vdp_data_port.l
        move.w  d4,d6
        move.w  d2,d0
.first_interior_row:
        move.w  d6,vdp_data_port.l
        addq.w  #2,d6
        dbra    d0,.first_interior_row
        move.w  #$e684,vdp_data_port.l
        addq.w  #1,d4
        add.w   d1,d5
        bsr.w   draw_tile_frame-$b2
        move.w  #$e683,vdp_data_port.l
        move.w  d4,d6
        move.w  d2,d0
.second_interior_row:
        move.w  d6,vdp_data_port.l
        addq.w  #2,d6
        dbra    d0,.second_interior_row
        move.w  #$e684,vdp_data_port.l
        move.w  d6,d4
        subq.w  #1,d4
        add.w   d1,d5
        dbra    d3,.interior_pair

        ; Draw the bottom row and restore the caller's data registers.
        bsr.w   draw_tile_frame-$b2
        move.w  #$e685,vdp_data_port.l
        move.w  #$e686,d6
        move.w  d2,d0
.bottom_edge:
        move.w  d6,vdp_data_port.l
        dbra    d0,.bottom_edge
        move.w  #$e687,vdp_data_port.l
        movem.l (a7)+,d0-d5
        rts

        ; Alternate mode skips the border and writes only paired tile rows.
.alternate_interior:
        subq.w  #2,d2
        subq.w  #1,d3
        lsr.w   #1,d3
        subq.w  #1,d3
        addi.w  #$0082,d5
.alternate_pair:
        movem.l d4,-(a7)
        bsr.w   draw_tile_frame-$b2
        move.w  d2,d7
.alternate_first_row:
        move.w  d4,vdp_data_port.l
        addq.w  #2,d4
        dbra    d7,.alternate_first_row
        movem.l (a7)+,d4
        addq.w  #1,d4
        add.w   d1,d5
        bsr.w   draw_tile_frame-$b2
        move.w  d2,d7
.alternate_second_row:
        move.w  d4,vdp_data_port.l
        addq.w  #2,d4
        dbra    d7,.alternate_second_row
        subq.w  #1,d4
        add.w   d1,d5
        dbra    d3,.alternate_pair
        movem.l (a7)+,d0-d5
        rts

draw_tile_frame_end:
        ifne    draw_tile_frame_end-draw_tile_frame-$10a
        fail    "tile frame size changed"
        endif
