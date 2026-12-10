; Shadowrun Sega CD -- COM_68.P draw a selected-record attribute label
;
; Canonical [0x74E8,0x7544), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x741E, +0x7432 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_attribute_label path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff74e8

display_pointer_table   equ     $00ffce86
vdp_data_port           equ     $00c00000

com_68_draw_record_attribute_label_74e8:
        lsl.w   #1,d0
        move.w  0(a3,d0.w),d1
        movea.l display_pointer_table.l,a3
        move.w  #$0160,d4
        movea.l 0(a3,d4.w),a3
        adda.w  d1,a3
        move.w  #5,d4
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_attribute_label_74e8-$65d4
.first_row:
        move.w  (a3)+,d1
        addi.w  #$8000,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,.first_row
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        move.w  #5,d4
        ori.w   #$0700,sr
        bsr.w   com_68_draw_record_attribute_label_74e8-$65d4
.second_row:
        move.w  (a3)+,d1
        addi.w  #$8000,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,.second_row
        andi.w  #$f8ff,sr
        rts

com_68_draw_record_attribute_label_74e8_end:
        ifne    com_68_draw_record_attribute_label_74e8_end-com_68_draw_record_attribute_label_74e8-$5c
        fail    "record attribute label size changed"
        endif
