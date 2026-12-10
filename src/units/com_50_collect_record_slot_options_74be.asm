; Shadowrun Sega CD -- COM_50.P collect the record slot options
;
; Canonical [0x74BE,0x7502), 68 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6CC8 enter this routine.
; The layout and game-record or grid data match the maintained collect_record_slot_options path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff74be

selected_record        equ     $0021abd4
slot_table_pointer     equ     $00ffcfee
option_buffer          equ     $0023e800
selected_option        equ     $00ffced4
option_count                   equ     $00ff67d4

com_50_collect_record_slot_options_74be:
        movea.l selected_record.l,a1
        move.b  $5b(a1),d4
        movea.l slot_table_pointer.l,a2
        lea     option_buffer.l,a3
        move.w  #7,d6
        clr.w   d5
        clr.w   d0
.slot:
        move.b  (a2)+,d1
        beq.b   .next_slot
        move.b  d0,(a3)+
        cmp.b   d4,d0
        bne.b   .write_value
        move.w  d5,selected_option.l
.write_value:
        move.b  d1,(a3)+
        addq.w  #1,d5
.next_slot:
        addq.w  #1,d0
        dbra    d6,.slot
        move.b  #$ff,(a3)
        move.w  d5,option_count.l
        rts

com_50_collect_record_slot_options_74be_end:
        ifne    com_50_collect_record_slot_options_74be_end-com_50_collect_record_slot_options_74be-$44
        fail    "record slot options size changed"
        endif
