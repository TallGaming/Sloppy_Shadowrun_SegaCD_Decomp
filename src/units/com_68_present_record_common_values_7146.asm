; Shadowrun Sega CD -- COM_68.P Draw common values from the selected-record work area.
;
; Canonical [0x7146,0x717C), 54 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x7124 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7146

record_field_table             equ     $00ff7992
record_value_88                equ     $00ffcf88
record_value_8a                equ     $00ffcf8a
record_value_8b                equ     $00ffcf8b
com_68_draw_record_attribute_bar_71c2_entry equ     $00ff71c2
com_68_draw_record_decimal_value_7450_entry equ     $00ff7450

com_68_present_record_common_values_7146:
        ; Draw common values from the selected-record work area.
        clr.w     d4
        move.b    record_value_8a.l,d4
        move.w    #$c31e,d5
        bsr.w     com_68_draw_record_attribute_bar_71c2_entry
        clr.w     d4
        move.b    record_value_8b.l,d4
        move.w    #$c41e,d5
        bsr.w     com_68_draw_record_attribute_bar_71c2_entry
        clr.l     d0
        move.b    record_value_88.l,d0
        move.w    #$c232,d5
        lea.l     record_field_table.l,a3
        bra.w     com_68_draw_record_decimal_value_7450_entry

com_68_present_record_common_values_7146_end:
        ifne    com_68_present_record_common_values_7146_end-$00ff717c
        fail    "com_68_present_record_common_values_7146 size changed"
        endif
