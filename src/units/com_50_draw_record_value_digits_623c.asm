; Shadowrun Sega CD -- COM_50.P draw a selected-record two-digit value
;
; Canonical [0x623C,0x629E), 98 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5D82, +0x5DBE, +0x5E10, +0x5ECE enter this routine.
; The layout and game-record or grid data match the maintained draw_record_value_digits path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff623c

vdp_data_port           equ     $00c00000
digit_tile_table        equ     com_50_draw_record_value_digits_623c+$62

com_50_draw_record_value_digits_623c:
        movem.l a1,-(a7)
        clr.l   d2
        move.w  d1,d2
        move.w  #$0020,d1
        divu.w  #10,d2
        move.l  d2,d3
        swap    d3
        tst.w   d2
        bne.b   .index_digits
        move.w  #10,d2
.index_digits:
        lsl.w   #2,d2
        lsl.w   #2,d3
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_value_digits_623c-$5306
        move.w  digit_tile_table(pc,d2.w),vdp_data_port.l
        move.w  digit_tile_table(pc,d3.w),vdp_data_port.l
        andi.w  #$f8ff,sr

        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_value_digits_623c-$5306
        move.w  digit_tile_table+2(pc,d2.w),vdp_data_port.l
        move.w  digit_tile_table+2(pc,d3.w),vdp_data_port.l
        andi.w  #$f8ff,sr
        movem.l (a7)+,a1
        rts

com_50_draw_record_value_digits_623c_end:
        ifne    com_50_draw_record_value_digits_623c_end-com_50_draw_record_value_digits_623c-$62
        fail    "record value digit size changed"
        endif
