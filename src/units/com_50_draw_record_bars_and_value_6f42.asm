; Shadowrun Sega CD -- COM_50.P Draw two selected-record bars and a decimal work value.
;
; Canonical [0x6F42,0x6F78), 54 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6F20 enter this routine.
; The called bar and decimal helpers are matched game routines.
; The table at +0x77A6 is used by the matched record-field path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6f42

record_field_table_com50       equ     $00ff77a6
decimal_work_value             equ     $00ffcf86
record_value_88                equ     $00ffcf88
record_value_89                equ     $00ffcf89
com_50_draw_record_attribute_bar_6fbe_entry equ     $00ff6fbe
com_50_draw_record_decimal_value_7254_entry equ     $00ff7254

com_50_draw_record_bars_and_value_6f42:
        ; Draw two selected-record bars and a decimal work value.
        clr.w     d4
        move.b    record_value_88.l,d4
        move.w    #$c31e,d5
        bsr.w     com_50_draw_record_attribute_bar_6fbe_entry
        clr.w     d4
        move.b    record_value_89.l,d4
        move.w    #$c41e,d5
        bsr.w     com_50_draw_record_attribute_bar_6fbe_entry
        clr.l     d0
        move.b    decimal_work_value.l,d0
        move.w    #$c232,d5
        lea.l     record_field_table_com50.l,a3
        bra.w     com_50_draw_record_decimal_value_7254_entry

com_50_draw_record_bars_and_value_6f42_end:
        ifne    com_50_draw_record_bars_and_value_6f42_end-$00ff6f78
        fail    "com_50_draw_record_bars_and_value_6f42 size changed"
        endif
