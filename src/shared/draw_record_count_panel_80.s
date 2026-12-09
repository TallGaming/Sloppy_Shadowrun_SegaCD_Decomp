; Draw the selected-record count in panel $80.
; COM_10.P [0x5EB8,0x5ED6); 30 bytes in 32 overlays.
; Select panel base one, set up the panel and its display record, then
; pass the count at $21ABF2 to the existing digit renderer. Helper effects
; and panel and count bounds are not established.

        org     $00ff5eb8

qualifying_count        equ     $0021abf2

draw_record_count_panel_80:
        move.w  #$0080,d0
        move.w  #1,d5
        bsr.w   draw_record_count_panel_80+$2be
        addi.w  #$0200,d5
        bsr.w   draw_record_count_panel_80+$66
        move.w  qualifying_count.l,d1
        bra.w   draw_record_count_panel_80+$334

draw_record_count_panel_80_end:
        ifne    draw_record_count_panel_80_end-draw_record_count_panel_80-$1e
        fail    "record count panel 80 size changed"
        endif
