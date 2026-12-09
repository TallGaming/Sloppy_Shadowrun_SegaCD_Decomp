; Draw the first selected-record total when it is nonzero.
; COM_10.P [0x5F52,0x5F6E); 28 bytes in 32 overlays.
; A zero word at $21AC00 branches to the mapped fallback at entry+$106.
; Otherwise set up panel $90 and pass the word to the digit renderer.
; Helper effects and panel and value bounds are not established.

        org     $00ff5f52

first_record_total      equ     $0021ac00

draw_first_record_total_panel:
        tst.w   first_record_total.l
        beq.w   draw_first_record_total_panel+$106
        move.w  #$0090,d0
        bsr.w   draw_first_record_total_panel+$7e
        move.w  first_record_total.l,d1
        bra.w   draw_first_record_total_panel+$29a

draw_first_record_total_panel_end:
        ifne    draw_first_record_total_panel_end-draw_first_record_total_panel-$1c
        fail    "first record total panel size changed"
        endif
