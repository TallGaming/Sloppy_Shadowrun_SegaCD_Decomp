; Shadowrun Sega CD -- draw a fixed tile frame
;
; COM_10.P [0x0C12,0x0CAC), 154 bytes, in 34 game images.
; Entry +$00 takes D5.W as a VDP destination and D6.W as a fill tile.
; Entry +$12 skips that fill and starts the fixed frame. Entry +$8E writes
; D7.W+1 copies of D6.W to the current VDP data address and returns.
; The frame uses tile indices $68A-$68C with different attribute bits.
; It writes the VDP data/control ports and changes D5-D7 and condition codes.
; The external VDP-address helper at entry+$324 remains preserved.

        org     $00ff0c12

vdp_data_port           equ     $00c00000
vdp_control_port        equ     $00c00004

draw_fixed_tile_frame:
        bsr.w   draw_fixed_tile_frame+$324
        move.w  #$0025,d7
.fill_initial_row:
        move.w  d6,vdp_data_port.l
        dbra    d7,.fill_initial_row

        ; Alternate entry +$12: begin the fixed frame without the fill.
draw_fixed_tile_frame_setup:
        move.w  #$8f80,vdp_control_port.l
        move.w  #$c000,d5
        bsr.w   draw_fixed_tile_frame+$324
        move.w  #$c68a,vdp_data_port.l
        move.w  #$c68c,d6
        move.w  #$0019,d7
        bsr.w   draw_fixed_tile_frame_fill_run
        move.w  #$d68a,vdp_data_port.l
        move.w  #$c04e,d5
        bsr.w   draw_fixed_tile_frame+$324
        move.w  #$ce8a,vdp_data_port.l
        move.w  #$ce8c,d6
        move.w  #$0019,d7
        bsr.w   draw_fixed_tile_frame_fill_run
        move.w  #$de8a,vdp_data_port.l

        ; Restore the VDP increment and draw the two long edges.
        move.w  #$8f02,vdp_control_port.l
        move.w  #$c002,d5
        bsr.w   draw_fixed_tile_frame+$324
        move.w  #$c68b,d6
        move.w  #$0025,d7
        bsr.w   draw_fixed_tile_frame_fill_run
        move.w  #$cd82,d5
        bsr.w   draw_fixed_tile_frame+$324
        move.w  #$d68b,d6
        move.w  #$0025,d7

        ; Alternate entry +$8E: write one run; the last edge falls through.
draw_fixed_tile_frame_fill_run:
        move.w  d6,vdp_data_port.l
        dbra    d7,draw_fixed_tile_frame_fill_run
        rts

draw_fixed_tile_frame_end:
        ifne    draw_fixed_tile_frame_end-draw_fixed_tile_frame-$9a
        fail    "fixed tile frame size changed"
        endif
