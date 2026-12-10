; Shadowrun Sega CD -- COM_68.P draw a selected-record two-digit value
;
; Canonical [0x64EC,0x654E), 98 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6032, +0x606E, +0x60C0, +0x617E enter this routine.
; The layout and game-record or grid data match the maintained draw_record_value_digits path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff64ec

vdp_data_port           equ     $00c00000
digit_tile_table        equ     com_68_draw_record_value_digits_64ec+$62

com_68_draw_record_value_digits_64ec:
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
        bsr.w   com_68_draw_record_value_digits_64ec-$55d8
        move.w  digit_tile_table(pc,d2.w),vdp_data_port.l
        move.w  digit_tile_table(pc,d3.w),vdp_data_port.l
        andi.w  #$f8ff,sr

        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_value_digits_64ec-$55d8
        move.w  digit_tile_table+2(pc,d2.w),vdp_data_port.l
        move.w  digit_tile_table+2(pc,d3.w),vdp_data_port.l
        andi.w  #$f8ff,sr
        movem.l (a7)+,a1
        rts

com_68_draw_record_value_digits_64ec_end:
        ifne    com_68_draw_record_value_digits_64ec_end-com_68_draw_record_value_digits_64ec-$62
        fail    "record value digit size changed"
        endif
