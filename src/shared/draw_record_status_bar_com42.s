; Draw a selected-record status bar for the COM_42 family.
; COM_42.P [0x7B02,0x7B4A); 72 bytes in 6 game images.
; Convert the input status value into two lengths and pass the selected
; tile words to the VDP helpers. Matched record-status displays call this
; routine. The input range and helper effects remain unproven.

        org     $00ff7b02

first_status_tile              equ     $00ff7fa4
second_status_tile             equ     $00ff7fa6
first_empty_tile               equ     $00ff7fa8
second_empty_tile              equ     $00ff7faa
prepare_vdp_write              equ     $00ff0c4c
write_status_tiles             equ     $00ff7b4a

draw_record_status_bar_com42:
        ; Calculate the filled and remaining status-bar lengths.
        move.w    #$10,d3
        sub.w     d4,d3
        subq.w    #$1,d4
        subq.w    #$1,d3
        move.w    first_empty_tile.l,d2
        move.w    first_status_tile.l,d1
        ori.w     #$700,sr
        ; Write the first bar segment.
        bsr.w     prepare_vdp_write
        bsr.w     write_status_tiles
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        move.w    second_empty_tile.l,d2
        move.w    second_status_tile.l,d1
        ori.w     #$700,sr
        ; Write the second bar segment.
        bsr.w     prepare_vdp_write
        bsr.w     write_status_tiles
        andi.w    #$f8ff,sr
        rts

draw_record_status_bar_com42_end:
        ifne    draw_record_status_bar_com42_end-draw_record_status_bar_com42-$48
        fail    "draw_record_status_bar_com42 size changed"
        endif
