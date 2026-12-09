; Draw the selected-record result count in a panel.
; COM_10.P [0x5ED6,0x5F00); 42 bytes in 32 overlays.
; Byte $21AC17 selects panel base 1 when zero, or 0 otherwise. The helper
; at entry+$2A0 sets up panel $88; entry+$48 draws its contents. Add $200
; to D5 between them, then pass $21ABF2 to the digit renderer at entry+$316.
; Helper register effects and table and value bounds are not established.

        org     $00ff5ed6

selected_record_mode    equ     $0021ac17
qualifying_count        equ     $0021abf2

draw_record_result_value_panel:
        move.w  #$0088,d0
        move.w  #1,d5
        tst.b   selected_record_mode.l
        beq.b   .draw_panel
        move.w  #0,d5
.draw_panel:
        bsr.w   draw_record_result_value_panel+$2a0
        addi.w  #$0200,d5
        bsr.w   draw_record_result_value_panel+$48
        move.w  qualifying_count.l,d1
        bra.w   draw_record_result_value_panel+$316

draw_record_result_value_panel_end:
        ifne    draw_record_result_value_panel_end-draw_record_result_value_panel-$2a
        fail    "record result panel size changed"
        endif
