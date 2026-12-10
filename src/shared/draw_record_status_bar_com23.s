; Draw a selected-record status bar for COM_23.
; COM_23.P [0x76EC,0x7734); 72 bytes in 2 game images.
; Convert the input status value into two lengths and pass the selected
; tile words to the VDP helpers. Matched record-status displays call
; this routine. Input and helper bounds remain unproven.

        org     $00ff76ec

first_status_tile              equ     $00ff7b8e
second_status_tile             equ     $00ff7b90
first_empty_tile               equ     $00ff7b92
second_empty_tile              equ     $00ff7b94
prepare_vdp_write              equ     $00ff0c68
draw_record_status_bar_segments equ     $00ff7734

draw_record_status_bar_com23:
        ; Calculate and draw the status-bar segments.
        move.w    #$10,d3
        sub.w     d4,d3
        subq.w    #$1,d4
        subq.w    #$1,d3
        move.w    first_empty_tile.l,d2
        move.w    first_status_tile.l,d1
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
        bsr.w     draw_record_status_bar_segments
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        move.w    second_empty_tile.l,d2
        move.w    second_status_tile.l,d1
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
        bsr.w     draw_record_status_bar_segments
        andi.w    #$f8ff,sr
        rts

draw_record_status_bar_com23_end:
        ifne    draw_record_status_bar_com23_end-draw_record_status_bar_com23-$48
        fail    "draw_record_status_bar_com23 size changed"
        endif
