; Draw a tile strip in the selected-record detail display.
; COM_42.P [0x7D26,0x7D62); 60 bytes in 6 game images.
; Use D4 to set both VDP tile runs, calling the existing VDP setup
; helper before each run. Matched record-detail routines call this
; function. Input and helper bounds remain unproven.

        org     $00ff7d26

first_tile_word                equ     $00ff7fa8
second_tile_word               equ     $00ff7faa
vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c4c

draw_record_detail_tile_strip_com42:
        ; Prepare the tile-run count.
        move.w    d4,d6
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_detail_tile_strip_com42_first_tile_run:
        ; Write the first run.
        move.w    first_tile_word.l,vdp_data_port.l
        dbra      d6,draw_record_detail_tile_strip_com42_first_tile_run
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_detail_tile_strip_com42_second_tile_run:
        ; Write the second run.
        move.w    second_tile_word.l,vdp_data_port.l
        dbra      d4,draw_record_detail_tile_strip_com42_second_tile_run
        andi.w    #$f8ff,sr
        rts

draw_record_detail_tile_strip_com42_end:
        ifne    draw_record_detail_tile_strip_com42_end-draw_record_detail_tile_strip_com42-$3c
        fail    "draw_record_detail_tile_strip_com42 size changed"
        endif
