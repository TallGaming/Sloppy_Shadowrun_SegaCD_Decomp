; Shadowrun Sega CD -- COM_68.P draw a tile pair for the record label
;
; Canonical [0x7D70,0x7DAC), 60 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x7D66 enter this routine.
; The layout and game-record or grid data match the maintained draw_panel_tile_pair path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7d70

panel_tile_base                equ     $00ff6aae
vdp_data_port           equ     $00c00000

com_68_draw_panel_tile_pair_7d70:
        andi.w  #$00ff,d0
        lsl.w   #1,d0
        add.w   panel_tile_base.l,d0
        ori.w   #$0700,sr
        bsr.w   com_68_draw_panel_tile_pair_7d70-$6e5c
        move.w  d0,vdp_data_port.l
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        addq.w  #1,d0
        ori.w   #$0700,sr
        bsr.w   com_68_draw_panel_tile_pair_7d70-$6e5c
        move.w  d0,vdp_data_port.l
        andi.w  #$f8ff,sr
        subi.w  #$007e,d5
        rts

com_68_draw_panel_tile_pair_7d70_end:
        ifne    com_68_draw_panel_tile_pair_7d70_end-com_68_draw_panel_tile_pair_7d70-$3c
        fail    "panel tile pair size changed"
        endif
