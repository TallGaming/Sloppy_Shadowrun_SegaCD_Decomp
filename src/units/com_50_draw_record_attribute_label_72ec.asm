; Shadowrun Sega CD -- COM_50.P draw a selected-record attribute label
;
; Canonical [0x72EC,0x7348), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x7222, +0x7236 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_attribute_label path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff72ec

display_pointer_table   equ     $00ffce86
vdp_data_port           equ     $00c00000

com_50_draw_record_attribute_label_72ec:
        lsl.w   #1,d0
        move.w  0(a3,d0.w),d1
        movea.l display_pointer_table.l,a3
        move.w  #$0160,d4
        movea.l 0(a3,d4.w),a3
        adda.w  d1,a3
        move.w  #5,d4
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_attribute_label_72ec-$63b6
.first_row:
        move.w  (a3)+,d1
        addi.w  #$8000,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,.first_row
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        move.w  #5,d4
        ori.w   #$0700,sr
        bsr.w   com_50_draw_record_attribute_label_72ec-$63b6
.second_row:
        move.w  (a3)+,d1
        addi.w  #$8000,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,.second_row
        andi.w  #$f8ff,sr
        rts

com_50_draw_record_attribute_label_72ec_end:
        ifne    com_50_draw_record_attribute_label_72ec_end-com_50_draw_record_attribute_label_72ec-$5c
        fail    "record attribute label size changed"
        endif
