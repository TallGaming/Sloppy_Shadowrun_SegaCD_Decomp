; Shadowrun Sega CD -- COM_68.P draw a selected-record attribute bar
;
; Canonical [0x71C2,0x720A), 72 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x7152, +0x7162, +0x7188, +0x7198, +0x71A8 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_attribute_bar path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff71c2

bar_top_empty_tile             equ     $00ff79ba
bar_bottom_empty_tile          equ     $00ff79bc
bar_top_filled_tile            equ     $00ff79be
bar_bottom_filled_tile         equ     $00ff79c0

com_68_draw_record_attribute_bar_71c2:
        move.w  #$0010,d3
        sub.w   d4,d3
        subq.w  #1,d4
        subq.w  #1,d3
        move.w  bar_top_filled_tile.l,d2
        move.w  bar_top_empty_tile.l,d1
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_attribute_bar_71c2-$62ae
        bsr.w   com_68_draw_record_attribute_bar_71c2+$48
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        move.w  bar_bottom_filled_tile.l,d2
        move.w  bar_bottom_empty_tile.l,d1
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_attribute_bar_71c2-$62ae
        bsr.w   com_68_draw_record_attribute_bar_71c2+$48
        andi.w  #$f8ff,sr
        rts

com_68_draw_record_attribute_bar_71c2_end:
        ifne    com_68_draw_record_attribute_bar_71c2_end-com_68_draw_record_attribute_bar_71c2-$48
        fail    "record attribute bar size changed"
        endif
