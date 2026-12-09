; Draw a two-row tile pair for a selected panel value.
; COM_10.P [0x7B5E,0x7B9A), 60 bytes in 30 COM overlays.
; D0.B selects a pair relative to the tile-base word at $FF678A; D5.W is
; the first VDP address. Emit the base tile and the following tile in two
; rows through $C00000. D5 advances by $80 between rows and then moves
; back by $7E. The helper at entry-$6C28 sets the VDP address. One mapped
; panel path derives the value from $21AB03, which the matched SRUN_A
; panel-field renderer also reads. D0, D5 and condition codes change;
; helper effects are not fully known. Each row sets and clears the
; interrupt mask. Tile and table bounds are not proven.

        org     $00ff7b5e

panel_tile_base         equ     $00ff678a
vdp_data_port           equ     $00c00000

draw_panel_tile_pair:
        andi.w  #$00ff,d0
        lsl.w   #1,d0
        add.w   panel_tile_base.l,d0
        ori.w   #$0700,sr
        bsr.w   draw_panel_tile_pair-$6c28
        move.w  d0,vdp_data_port.l
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        addq.w  #1,d0
        ori.w   #$0700,sr
        bsr.w   draw_panel_tile_pair-$6c28
        move.w  d0,vdp_data_port.l
        andi.w  #$f8ff,sr
        subi.w  #$007e,d5
        rts

draw_panel_tile_pair_end:
        ifne    draw_panel_tile_pair_end-draw_panel_tile_pair-$3c
        fail    "panel tile pair size changed"
        endif
