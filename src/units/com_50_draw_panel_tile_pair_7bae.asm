; Shadowrun Sega CD -- COM_50.P draw a tile pair for the record label
;
; Canonical [0x7BAE,0x7BEA), 60 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x7BA4 enter this routine.
; The layout and game-record or grid data match the maintained draw_panel_tile_pair path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7bae

panel_tile_base                equ     $00ff67da
vdp_data_port           equ     $00c00000

com_50_draw_panel_tile_pair_7bae:
        andi.w  #$00ff,d0
        lsl.w   #1,d0
        add.w   panel_tile_base.l,d0
        ori.w   #$0700,sr
        bsr.w   com_50_draw_panel_tile_pair_7bae-$6c78
        move.w  d0,vdp_data_port.l
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        addq.w  #1,d0
        ori.w   #$0700,sr
        bsr.w   com_50_draw_panel_tile_pair_7bae-$6c78
        move.w  d0,vdp_data_port.l
        andi.w  #$f8ff,sr
        subi.w  #$007e,d5
        rts

com_50_draw_panel_tile_pair_7bae_end:
        ifne    com_50_draw_panel_tile_pair_7bae_end-com_50_draw_panel_tile_pair_7bae-$3c
        fail    "panel tile pair size changed"
        endif
