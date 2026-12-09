; Draw the first selected-record value panel.
; COM_10.P [0x5CFA,0x5D4E), 84 bytes in 31 COM overlays.
;
; The mode words at $21ABEC/$21AAE4 select panel offset $74 or $1AC.
; The panel uses the selected-record value at $21AC34 and the counter
; at $21ABF0. The pointer table at $FFCE86 supplies its display record.
; The final store updates word +$04 of the record at table offset $A4.
; D0, D1, D2, D3, D5, A3 and condition codes change. D4, D6, D7, A0-A2
; and A4-A6 are preserved; A7 is balanced. D5 is saved across the draw
; helpers. The digit renderer clears the interrupt mask after each row.
; entry+$47C selects the base, entry+$E2 prepares the value panel, and
; entry+$4F2 draws digits through $C00000 and sets the VDP address via
; $C00004. The queue at $FFC93A can be full. Table and digit bounds
; are not proven; the COM_50 helper encodings differ.

        org     $00ff5cfa

grid_mode               equ     $0021abec
selection_mode          equ     $0021aae4
selected_record_value   equ     $0021ac34
record_counter          equ     $0021abf0
display_pointer_table   equ     $00ffce86

draw_selected_record_value_panel:
        move.w  #$0074,d0
        cmpi.w  #4,grid_mode.l
        bne.b   .draw_panel
        cmpi.w  #4,selection_mode.l
        bne.b   .draw_panel
        move.w  #$01ac,d0
.draw_panel:
        move.w  selected_record_value.l,d1
        move.w  #0,d5
        bsr.w   draw_selected_record_value_panel+$47c
        movem.l d5,-(a7)
        bsr.w   draw_selected_record_value_panel+$e2
        move.w  record_counter.l,d1
        bsr.w   draw_selected_record_value_panel+$4f2
        movem.l (a7)+,d5
        move.w  #$00a4,d0
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$04(a3)
        rts

draw_selected_record_value_panel_end:
        ifne    draw_selected_record_value_panel_end-draw_selected_record_value_panel-$54
        fail    "selected record value panel size changed"
        endif
