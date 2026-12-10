; Draw a tile strip in the COM_23 record-detail display.
; COM_23.P [0x7910,0x794C); 60 bytes in 2 game images.
; Use D4 to set both VDP tile runs, calling the existing VDP setup
; helper before each run. Matched record-detail routines call this
; function. Input and helper bounds remain unproven.

        org     $00ff7910

first_tile_word                equ     $00ff7b92
second_tile_word               equ     $00ff7b94
vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c68

draw_record_detail_tile_strip_com23:
        ; Prepare the tile-run count.
        move.w    d4,d6
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_detail_tile_strip_com23_first_tile_run:
        ; Write the first run.
        move.w    first_tile_word.l,vdp_data_port.l
        dbra      d6,draw_record_detail_tile_strip_com23_first_tile_run
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_detail_tile_strip_com23_second_tile_run:
        ; Write the second run.
        move.w    second_tile_word.l,vdp_data_port.l
        dbra      d4,draw_record_detail_tile_strip_com23_second_tile_run
        andi.w    #$f8ff,sr
        rts

draw_record_detail_tile_strip_com23_end:
        ifne    draw_record_detail_tile_strip_com23_end-draw_record_detail_tile_strip_com23-$3c
        fail    "draw_record_detail_tile_strip_com23 size changed"
        endif
