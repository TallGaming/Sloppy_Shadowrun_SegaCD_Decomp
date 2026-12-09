; Draw the second selected-record total when it is nonzero.
; COM_10.P [0x5F36,0x5F52); 28 bytes in 32 overlays.
; A zero word at $21AC02 branches to the mapped fallback at entry+$122.
; Otherwise set up panel $8C and pass the word to the digit renderer.
; Helper effects and panel and value bounds are not established.

        org     $00ff5f36

second_record_total     equ     $0021ac02

draw_second_record_total_panel:
        tst.w   second_record_total.l
        beq.w   draw_second_record_total_panel+$122
        move.w  #$008c,d0
        bsr.w   draw_second_record_total_panel+$9a
        move.w  second_record_total.l,d1
        bra.w   draw_second_record_total_panel+$2b6

draw_second_record_total_panel_end:
        ifne    draw_second_record_total_panel_end-draw_second_record_total_panel-$1c
        fail    "second record total panel size changed"
        endif
