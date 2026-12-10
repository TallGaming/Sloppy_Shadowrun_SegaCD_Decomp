; Derive record-panel totals for COM_60.
; COM_60.P [0xADAA,0xADE0); 54 bytes in 2 game images.
; Use the record-choice state and the overlay table to publish the
; record-panel totals. The matched record-selection panel calls this
; routine. Record and table bounds remain unproven.

        org     $00ffadaa

choice_value                   equ     $0021ab57
panel_input                    equ     $0021abf4
first_panel_total              equ     $0021ac00
second_panel_total             equ     $0021ac02
panel_value_table              equ     $00ffa5fc

derive_record_panel_totals_com60:
        ; Calculate the record-panel totals.
        clr.w     first_panel_total.l
        clr.w     second_panel_total.l
        move.w    panel_input.l,d0
        lsr.w     #$1,d0
        clr.w     d1
        move.b    choice_value.l,d1
        sub.w     d0,d1
        bpl.b     derive_record_panel_totals_com60_lookup_panel_value
        rts
derive_record_panel_totals_com60_lookup_panel_value:
        ; Look up the second panel value.
        clr.w     d0
        lea.l     panel_value_table.l,a2
        move.b    (a2,d1.w),d0
        move.w    d0,second_panel_total.l
        rts

derive_record_panel_totals_com60_end:
        ifne    derive_record_panel_totals_com60_end-derive_record_panel_totals_com60-$36
        fail    "derive_record_panel_totals_com60 size changed"
        endif
