; Shadowrun Sega CD -- COM_50.P prepare selected-record category options
;
; Canonical [0x7456,0x74B2), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6BF0 enter this routine.
; The layout and game-record or grid data match the maintained prepare_record_category_options path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7456

category_selector      equ     $00ffcf85
category_table                 equ     $00ff74b2
option_buffer          equ     $0023e800
selected_record        equ     $0021abd4
option_count                   equ     $00ff67d4
selected_option        equ     $00ffced4

com_50_prepare_record_category_options_7456:
        move.b  category_selector.l,d0
        subq.b  #4,d0
        andi.w  #$ff,d0
        lsl.w   #2,d0
        lea     option_buffer.l,a3
        clr.w   d1
        move.b  category_table(pc,d0.w),d1
        move.w  d1,option_count.l
        ; Copy the table's four bytes and append the sentinel.
        move.b  category_table(pc,d0.w),(a3)+
        move.b  category_table+1(pc,d0.w),(a3)+
        move.b  category_table+2(pc,d0.w),(a3)+
        move.b  category_table+3(pc,d0.w),(a3)+
        move.b  #$ff,(a3)
        lea     option_buffer+1.l,a3
        movea.l selected_record.l,a1
        move.b  $77(a1),d0
        clr.w   d1
        move.w  #2,d6
.find_selected:
        cmp.b   (a3)+,d0
        beq.b   .publish
        addq.b  #1,d1
        dbra    d6,.find_selected
.publish:
        move.w  d1,selected_option.l
        rts

com_50_prepare_record_category_options_7456_end:
        ifne    com_50_prepare_record_category_options_7456_end-com_50_prepare_record_category_options_7456-$5c
        fail    "record category options size changed"
        endif
