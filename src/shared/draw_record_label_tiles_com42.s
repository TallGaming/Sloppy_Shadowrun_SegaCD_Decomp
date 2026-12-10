; Draw selected-record label tiles for the COM_42 family.
; COM_42.P [0x7D62,0x7DB6); 84 bytes in 6 game images.
; Use D0 to select an offset from the caller table in A3. Read tile
; words from the display resource and write them through the VDP.
; Matched record-detail routines supply the label table. Bounds are unproven.

        org     $00ff7d62

label_tile_resource            equ     $0020cbb0
vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c4c

draw_record_label_tiles_com42:
        ; Locate the selected label in the tile resource.
        lsl.w     #$1,d0
        move.w    (a3,d0.w),d1
        lea.l     label_tile_resource.l,a3
        adda.w    d1,a3
        move.w    #$5,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_label_tiles_com42_first_tile_group:
        ; Write the first group of tile words.
        move.w    (a3)+,d1
        addi.w    #$8000,d1
        move.w    d1,vdp_data_port.l
        dbra      d4,draw_record_label_tiles_com42_first_tile_group
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        move.w    #$5,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_label_tiles_com42_second_tile_group:
        ; Write the second group of tile words.
        move.w    (a3)+,d1
        addi.w    #$8000,d1
        move.w    d1,vdp_data_port.l
        dbra      d4,draw_record_label_tiles_com42_second_tile_group
        andi.w    #$f8ff,sr
        rts

draw_record_label_tiles_com42_end:
        ifne    draw_record_label_tiles_com42_end-draw_record_label_tiles_com42-$54
        fail    "draw_record_label_tiles_com42 size changed"
        endif
