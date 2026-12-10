; Draw selected-record label tiles for COM_23.
; COM_23.P [0x794C,0x79A0); 84 bytes in 2 game images.
; Use D0 to select a caller-table offset, read the label tile resource,
; and write its tile words through the VDP. Matched record-detail
; routines supply the label table. Bounds remain unproven.

        org     $00ff794c

label_tile_resource            equ     $0020cbb0
vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c68

draw_record_label_tiles_com23:
        ; Locate the selected label tile resource.
        lsl.w     #$1,d0
        move.w    (a3,d0.w),d1
        lea.l     label_tile_resource.l,a3
        adda.w    d1,a3
        move.w    #$5,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_label_tiles_com23_first_tile_group:
        ; Write the first group of tile words.
        move.w    (a3)+,d1
        addi.w    #$8000,d1
        move.w    d1,vdp_data_port.l
        dbra      d4,draw_record_label_tiles_com23_first_tile_group
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        move.w    #$5,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_label_tiles_com23_second_tile_group:
        ; Write the second group of tile words.
        move.w    (a3)+,d1
        addi.w    #$8000,d1
        move.w    d1,vdp_data_port.l
        dbra      d4,draw_record_label_tiles_com23_second_tile_group
        andi.w    #$f8ff,sr
        rts

draw_record_label_tiles_com23_end:
        ifne    draw_record_label_tiles_com23_end-draw_record_label_tiles_com23-$54
        fail    "draw_record_label_tiles_com23 size changed"
        endif
