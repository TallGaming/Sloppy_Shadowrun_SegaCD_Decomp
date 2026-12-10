; Shadowrun Sega CD -- COM_50.P draw selected-record attribute fill rows
;
; Canonical [0x72B0,0x72EC), 60 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x71FC, +0x720E enter this routine.
; The layout and game-record or grid data match the maintained draw_record_attribute_fill_rows path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff72b0

attribute_top_tile             equ     $00ff77d2
attribute_bottom_tile          equ     $00ff77d4
vdp_data_port           equ     $00c00000

com_50_draw_record_attribute_fill_rows_72b0:
        move.w  d4,d6
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_attribute_fill_rows_72b0-$637a
.top_row:
        move.w  attribute_top_tile.l,vdp_data_port.l
        dbra    d6,.top_row
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_attribute_fill_rows_72b0-$637a
.bottom_row:
        move.w  attribute_bottom_tile.l,vdp_data_port.l
        dbra    d4,.bottom_row
        andi.w  #$f8ff,sr
        rts

com_50_draw_record_attribute_fill_rows_72b0_end:
        ifne    com_50_draw_record_attribute_fill_rows_72b0_end-com_50_draw_record_attribute_fill_rows_72b0-$3c
        fail    "record attribute fill rows size changed"
        endif
