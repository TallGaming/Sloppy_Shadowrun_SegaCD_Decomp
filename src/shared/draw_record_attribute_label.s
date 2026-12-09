; Shadowrun Sega CD -- draw a selected-record attribute label
;
; COM_10.P [0x729C,0x72F8); 92 bytes in 30 COM overlays.
; D0.W selects a signed word offset from the table at A3; the offset is
; added to the label data pointer at [$FFCE86+$160]. D5.W is the VDP
; address. Emit six words for each of two rows to $C00000, adding $8000
; to each tile word; D5.W advances by $80 between rows. The external VDP
; address helper at entry-$6366 writes $C00004 and preserves D7.
; D0, D1, D4, D5, A3 and condition codes change; other registers are
; preserved. Each row sets the interrupt mask to 7 and then clears it.
; The caller's 11-word offset tables at $FF72F8 and $FF730E match in all
; 30 copies. Input bounds and the label data pointer bounds are unproven.

        org     $00ff729c

display_pointer_table   equ     $00ffce86
vdp_data_port           equ     $00c00000

draw_record_attribute_label:
        lsl.w   #1,d0
        move.w  0(a3,d0.w),d1
        movea.l display_pointer_table.l,a3
        move.w  #$0160,d4
        movea.l 0(a3,d4.w),a3
        adda.w  d1,a3
        move.w  #5,d4
        ori.w   #$0700,sr
        bsr.w   draw_record_attribute_label-$6366
.first_row:
        move.w  (a3)+,d1
        addi.w  #$8000,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,.first_row
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        move.w  #5,d4
        ori.w   #$0700,sr
        bsr.w   draw_record_attribute_label-$6366
.second_row:
        move.w  (a3)+,d1
        addi.w  #$8000,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,.second_row
        andi.w  #$f8ff,sr
        rts

draw_record_attribute_label_end:
        ifne    draw_record_attribute_label_end-draw_record_attribute_label-$5c
        fail    "record attribute label size changed"
        endif
