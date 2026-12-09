; Draw the selected-record count in panel $78.
; COM_10.P [0x5E9A,0x5EB8); 30 bytes in 32 overlays.
; Select panel base zero, set up the panel and its display record, then
; pass the count at $21ABF2 to the existing digit renderer. Helper effects
; and panel and count bounds are not established.

        org     $00ff5e9a

qualifying_count        equ     $0021abf2

draw_record_count_panel_78:
        move.w  #$0078,d0
        move.w  #0,d5
        bsr.w   draw_record_count_panel_78+$2dc
        addi.w  #$0200,d5
        bsr.w   draw_record_count_panel_78+$84
        move.w  qualifying_count.l,d1
        bra.w   draw_record_count_panel_78+$352

draw_record_count_panel_78_end:
        ifne    draw_record_count_panel_78_end-draw_record_count_panel_78-$1e
        fail    "record count panel 78 size changed"
        endif
