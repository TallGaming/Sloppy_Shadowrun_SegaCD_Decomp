; Draw the selected-record count in panel $B4.
; COM_10.P [0x5F00,0x5F1E); 30 bytes in 32 overlays.
; Select panel base zero, set up the panel and its display record, then
; pass the count at $21ABF2 to the existing digit renderer. Helper effects
; and panel and count bounds are not established.

        org     $00ff5f00

qualifying_count        equ     $0021abf2

draw_record_count_panel_b4:
        move.w  #$00b4,d0
        move.w  #0,d5
        bsr.w   draw_record_count_panel_b4+$276
        addi.w  #$0200,d5
        bsr.w   draw_record_count_panel_b4+$1e
        move.w  qualifying_count.l,d1
        bra.w   draw_record_count_panel_b4+$2ec

draw_record_count_panel_b4_end:
        ifne    draw_record_count_panel_b4_end-draw_record_count_panel_b4-$1e
        fail    "record count panel b4 size changed"
        endif
