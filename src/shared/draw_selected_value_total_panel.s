; Draw the selected value total in its paired record panel.
; COM_10.P [0x6060,0x6094), 52 bytes in 32 COM overlays.
; The words at $21AC00 and $21AC02 select the panel and value. If both
; are zero, branch to the matched fixed-panel entry at entry-$10. Otherwise
; prepare the panel with the matched helper at entry+$34, then tail-branch
; to the matched digit renderer at entry+$18C. D0, D1, D5 and condition
; codes can change; the helpers can change other registers. Panel and digit
; bounds are not proven.

        org     $00ff6060

first_total             equ     $0021ac00
second_total            equ     $0021ac02

draw_selected_value_total_panel:
        tst.w   first_total.l
        bne.b   .first_total
        tst.w   second_total.l
        beq.b   draw_selected_value_total_panel-$10
        move.w  #$0094,d0
        bsr.w   draw_selected_value_total_panel+$34
        move.w  second_total.l,d1
        bra.w   draw_selected_value_total_panel+$18c
.first_total:
        move.w  #$017c,d0
        bsr.w   draw_selected_value_total_panel+$34
        move.w  first_total.l,d1
        bra.w   draw_selected_value_total_panel+$18c

draw_selected_value_total_panel_end:
        ifne    draw_selected_value_total_panel_end-draw_selected_value_total_panel-$34
        fail    "selected value total panel size changed"
        endif
