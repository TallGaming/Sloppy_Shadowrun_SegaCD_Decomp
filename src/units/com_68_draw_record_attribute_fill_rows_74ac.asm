; Shadowrun Sega CD -- COM_68.P draw selected-record attribute fill rows
;
; Canonical [0x74AC,0x74E8), 60 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x73F8, +0x740A enter this routine.
; The layout and game-record or grid data match the maintained draw_record_attribute_fill_rows path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff74ac

attribute_top_tile             equ     $00ff79be
attribute_bottom_tile          equ     $00ff79c0
vdp_data_port           equ     $00c00000

com_68_draw_record_attribute_fill_rows_74ac:
        move.w  d4,d6
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_attribute_fill_rows_74ac-$6598
.top_row:
        move.w  attribute_top_tile.l,vdp_data_port.l
        dbra    d6,.top_row
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_attribute_fill_rows_74ac-$6598
.bottom_row:
        move.w  attribute_bottom_tile.l,vdp_data_port.l
        dbra    d4,.bottom_row
        andi.w  #$f8ff,sr
        rts

com_68_draw_record_attribute_fill_rows_74ac_end:
        ifne    com_68_draw_record_attribute_fill_rows_74ac_end-com_68_draw_record_attribute_fill_rows_74ac-$3c
        fail    "record attribute fill rows size changed"
        endif
