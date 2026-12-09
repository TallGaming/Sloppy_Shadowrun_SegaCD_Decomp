; Draw the two rows of a selected-record attribute bar.
; COM_10.P [0x6F6E,0x6FB6), 72 bytes in 30 overlays.
; D4.W supplies the filled count and D5.W the first VDP address. The
; helper at entry+$48 emits D4 filled and 16-D4 empty tile words per row
; when the respective loop counts are nonnegative. Four words at $FF777E
; supply the row tiles. The address helper at entry-$6038 sets the VDP
; address; the emitter writes $C00000. D1-D6 and condition codes change.
; The interrupt mask is set for each row and then cleared. Input bounds
; are not proven; the external helpers remain separate.

        org     $00ff6f6e

bar_top_empty_tile      equ     $00ff777e
bar_bottom_empty_tile   equ     $00ff7780
bar_top_filled_tile     equ     $00ff7782
bar_bottom_filled_tile  equ     $00ff7784

draw_record_attribute_bar:
        move.w  #$0010,d3
        sub.w   d4,d3
        subq.w  #1,d4
        subq.w  #1,d3
        move.w  bar_top_filled_tile.l,d2
        move.w  bar_top_empty_tile.l,d1
        ori.w   #$0700,sr
        bsr.w   draw_record_attribute_bar-$6038
        bsr.w   draw_record_attribute_bar+$48
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        move.w  bar_bottom_filled_tile.l,d2
        move.w  bar_bottom_empty_tile.l,d1
        ori.w   #$0700,sr
        bsr.w   draw_record_attribute_bar-$6038
        bsr.w   draw_record_attribute_bar+$48
        andi.w  #$f8ff,sr
        rts

draw_record_attribute_bar_end:
        ifne    draw_record_attribute_bar_end-draw_record_attribute_bar-$48
        fail    "record attribute bar size changed"
        endif
