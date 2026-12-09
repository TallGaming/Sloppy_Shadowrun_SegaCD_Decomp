; Draw two selected-record attribute bars and their value.
; COM_10.P [0x6EF2,0x6F28), 54 bytes in 30 COM overlays.
; The bytes at $FFCF88/$FFCF89 provide the bar counts; the selected-record
; display caller supplies that state. Draw each bar with the matched helper
; at entry+$7C, then pass $FFCF86 to the matched two-digit renderer at
; entry+$312 with its lookup table at $FF7756. The tail branch preserves
; the caller return PC. D0, D4, D5, A3 and condition codes can change;
; helper effects and input bounds are not fully known.

        org     $00ff6ef2

first_attribute_count   equ     $00ffcf88
second_attribute_count  equ     $00ffcf89
attribute_value         equ     $00ffcf86
digit_table             equ     $00ff7756

draw_record_attribute_bars_and_value:
        clr.w   d4
        move.b  first_attribute_count.l,d4
        move.w  #$c31e,d5
        bsr.w   draw_record_attribute_bars_and_value+$7c
        clr.w   d4
        move.b  second_attribute_count.l,d4
        move.w  #$c41e,d5
        bsr.w   draw_record_attribute_bars_and_value+$7c
        clr.l   d0
        move.b  attribute_value.l,d0
        move.w  #$c232,d5
        lea     digit_table.l,a3
        bra.w   draw_record_attribute_bars_and_value+$312

draw_record_attribute_bars_and_value_end:
        ifne    draw_record_attribute_bars_and_value_end-draw_record_attribute_bars_and_value-$36
        fail    "record attribute bars and value size changed"
        endif
