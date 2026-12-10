; Shadowrun Sega CD -- COM_32.P record-panel totals at +0xAE3A
;
; Canonical [0xAE3A,0xAE70), 54 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5B26 enter this routine. Its layout
; and record-choice state match the maintained COM_30 panel-total path.
; It derives the panel totals using an existing overlay table.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ffae3a

choice_value                   equ     $0021ab57
panel_input                    equ     $0021abf4
first_panel_total              equ     $0021ac00
second_panel_total             equ     $0021ac02
panel_value_table              equ     $00ffa68c

com_32_record_panel_totals_ae3a:
        ; Calculate the record-panel totals.
        clr.w     first_panel_total.l
        clr.w     second_panel_total.l
        move.w    panel_input.l,d0
        lsr.w     #$1,d0
        clr.w     d1
        move.b    choice_value.l,d1
        sub.w     d0,d1
        bpl.b     com_32_record_panel_totals_ae3a_lookup_panel_value
        rts
com_32_record_panel_totals_ae3a_lookup_panel_value:
        ; Look up the second panel value.
        clr.w     d0
        lea.l     panel_value_table.l,a2
        move.b    (a2,d1.w),d0
        move.w    d0,second_panel_total.l
        rts

com_32_record_panel_totals_ae3a_end:
        ifne    com_32_record_panel_totals_ae3a_end-$00ffae70
        fail    "com_32_record_panel_totals_ae3a size changed"
        endif
