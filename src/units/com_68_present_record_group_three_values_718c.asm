; Shadowrun Sega CD -- COM_68.P Draw group-three values from the selected-record work area.
;
; Canonical [0x718C,0x71C2), 54 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x713A enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff718c

record_field_table             equ     $00ff7992
record_value_89                equ     $00ffcf89
record_value_8c                equ     $00ffcf8c
record_value_8d                equ     $00ffcf8d
com_68_draw_record_attribute_bar_71c2_entry equ     $00ff71c2
com_68_draw_record_decimal_value_7450_entry equ     $00ff7450

com_68_present_record_group_three_values_718c:
        ; Draw group-three values from the selected-record work area.
        clr.w     d4
        move.b    record_value_8c.l,d4
        move.w    #$c69e,d5
        bsr.w     com_68_draw_record_attribute_bar_71c2_entry
        clr.w     d4
        move.b    record_value_8d.l,d4
        move.w    #$c79e,d5
        bsr.w     com_68_draw_record_attribute_bar_71c2_entry
        clr.l     d0
        move.b    record_value_89.l,d0
        move.w    #$c5b2,d5
        lea.l     record_field_table.l,a3
        bra.w     com_68_draw_record_decimal_value_7450_entry

com_68_present_record_group_three_values_718c_end:
        ifne    com_68_present_record_group_three_values_718c_end-$00ff71c2
        fail    "com_68_present_record_group_three_values_718c size changed"
        endif
