; Shadowrun Sega CD -- COM_50.P draw a selected-record attribute bar
;
; Canonical [0x6FBE,0x7006), 72 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6F4E, +0x6F5E, +0x6F84, +0x6F94, +0x6FA4 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_attribute_bar path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6fbe

bar_top_empty_tile             equ     $00ff77ce
bar_bottom_empty_tile          equ     $00ff77d0
bar_top_filled_tile            equ     $00ff77d2
bar_bottom_filled_tile         equ     $00ff77d4

com_50_draw_record_attribute_bar_6fbe:
        move.w  #$0010,d3
        sub.w   d4,d3
        subq.w  #1,d4
        subq.w  #1,d3
        move.w  bar_top_filled_tile.l,d2
        move.w  bar_top_empty_tile.l,d1
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_attribute_bar_6fbe-$6088
        bsr.w   com_50_draw_record_attribute_bar_6fbe+$48
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        move.w  bar_bottom_filled_tile.l,d2
        move.w  bar_bottom_empty_tile.l,d1
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_attribute_bar_6fbe-$6088
        bsr.w   com_50_draw_record_attribute_bar_6fbe+$48
        andi.w  #$f8ff,sr
        rts

com_50_draw_record_attribute_bar_6fbe_end:
        ifne    com_50_draw_record_attribute_bar_6fbe_end-com_50_draw_record_attribute_bar_6fbe-$48
        fail    "record attribute bar size changed"
        endif
