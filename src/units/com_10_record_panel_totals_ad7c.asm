; Shadowrun Sega CD -- COM_10.P record-panel totals at +0xAD7C
;
; Canonical [0xAD7C,0xADB2), 54 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5B26 enter this routine. Its layout
; and record-choice state match the maintained COM_30 panel-total path.
; It derives the panel totals using an existing overlay table.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ffad7c

choice_value                   equ     $0021ab57
panel_input                    equ     $0021abf4
first_panel_total              equ     $0021ac00
second_panel_total             equ     $0021ac02
panel_value_table              equ     $00ffa5ce

com_10_record_panel_totals_ad7c:
        ; Calculate the record-panel totals.
        clr.w     first_panel_total.l
        clr.w     second_panel_total.l
        move.w    panel_input.l,d0
        lsr.w     #$1,d0
        clr.w     d1
        move.b    choice_value.l,d1
        sub.w     d0,d1
        bpl.b     com_10_record_panel_totals_ad7c_lookup_panel_value
        rts
com_10_record_panel_totals_ad7c_lookup_panel_value:
        ; Look up the second panel value.
        clr.w     d0
        lea.l     panel_value_table.l,a2
        move.b    (a2,d1.w),d0
        move.w    d0,second_panel_total.l
        rts

com_10_record_panel_totals_ad7c_end:
        ifne    com_10_record_panel_totals_ad7c_end-$00ffadb2
        fail    "com_10_record_panel_totals_ad7c size changed"
        endif
