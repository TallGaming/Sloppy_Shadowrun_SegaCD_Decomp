; Draw selected-record status fields.
; COM_42.P [0x7A5E,0x7A86); 40 bytes in 6 overlays.
; Read the selected record at $FFC4B4 and call the first status display
; helper. Compare record byte +$7A with two and four, then dispatch the
; existing display helpers along the original branches. The matched
; record-details path uses this selected record. Helper effects are
; unproven.

        org     $00ff7a5e

selected_record                equ     $00ffc4b4
draw_first_status              equ     $00ff7a86
draw_second_status_variant     equ     $00ff7abc
draw_second_status             equ     $00ff7acc

draw_selected_record_status:
        ; Draw the first status and test the selected record type.
        movea.l   selected_record.l,a1
        bsr.w     draw_first_status
        cmpi.b    #$2,$7a(a1)
        bcs.b     draw_selected_record_status_return
        cmpi.b    #$4,$7a(a1)
        bcc.b     draw_selected_record_status_return
        beq.b     draw_selected_record_status_second_status_variant
        ; Dispatch the original status-display branch.
        bsr.w     draw_second_status
        bra.b     draw_selected_record_status_return
draw_selected_record_status_second_status_variant:
        bsr.w     draw_second_status_variant
draw_selected_record_status_return:
        rts

draw_selected_record_status_end:
        ifne    draw_selected_record_status_end-draw_selected_record_status-$28
        fail    "draw_selected_record_status size changed"
        endif
