; Shadowrun Sega CD -- COM_33.P record-panel totals at +0xAEDA
;
; Canonical [0xAEDA,0xAF10), 54 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5B26 enter this routine. Its layout
; and record-choice state match the maintained COM_30 panel-total path.
; It derives the panel totals using an existing overlay table.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ffaeda

choice_value                   equ     $0021ab57
panel_input                    equ     $0021abf4
first_panel_total              equ     $0021ac00
second_panel_total             equ     $0021ac02
panel_value_table              equ     $00ffa72c

com_33_record_panel_totals_aeda:
        ; Calculate the record-panel totals.
        clr.w     first_panel_total.l
        clr.w     second_panel_total.l
        move.w    panel_input.l,d0
        lsr.w     #$1,d0
        clr.w     d1
        move.b    choice_value.l,d1
        sub.w     d0,d1
        bpl.b     com_33_record_panel_totals_aeda_lookup_panel_value
        rts
com_33_record_panel_totals_aeda_lookup_panel_value:
        ; Look up the second panel value.
        clr.w     d0
        lea.l     panel_value_table.l,a2
        move.b    (a2,d1.w),d0
        move.w    d0,second_panel_total.l
        rts

com_33_record_panel_totals_aeda_end:
        ifne    com_33_record_panel_totals_aeda_end-$00ffaf10
        fail    "com_33_record_panel_totals_aeda size changed"
        endif
