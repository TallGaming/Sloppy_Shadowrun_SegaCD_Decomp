; Shadowrun Sega CD -- COM_50.P Prepare a panel from the two selected-record values.
;
; Canonical [0x6020,0x6082), 98 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5F94, +0x5FB0 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6020

first_record_value             equ     $0021ac34
second_record_value            equ     $0021ac36
display_pointer_table          equ     $00ffce86
append_word_to_16_slot_queue_entry equ     $00ff2f94
select_record_panel_base_entry equ     $00ff61c6

com_50_prepare_paired_record_values_6020:
        ; Prepare a panel from the two selected-record values.
        move.w    #$3,d5
        bsr.w     select_record_panel_base_entry
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.w    first_record_value.l,d1
        move.b    d1,$2(a3)
        move.w    d5,$4(a3)
        movem.l   d5,-(a7)
        lsl.w     #$1,d1
        add.w     d1,d5
        move.w    d5,$10(a3)
        addq.w    #$4,d5
        move.w    second_record_value.l,d1
        move.b    d1,$16(a3)
        move.w    d5,$18(a3)
        lsl.w     #$1,d1
        add.w     d1,d5
        move.w    d5,$24(a3)
        movem.l   (a7)+,d5
        addi.w    #$100,d5
        movem.l   d5,-(a7)
        addq.w    #$4,d5
        move.w    d5,$30(a3)
        lsr.w     #$2,d0
        bsr.w     append_word_to_16_slot_queue_entry
        movem.l   (a7)+,d5
        rts

com_50_prepare_paired_record_values_6020_end:
        ifne    com_50_prepare_paired_record_values_6020_end-$00ff6082
        fail    "com_50_prepare_paired_record_values_6020 size changed"
        endif
