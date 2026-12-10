; Shadowrun Sega CD -- COM_68.P Prepare a panel from the two selected-record values.
;
; Canonical [0x62D0,0x6332), 98 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6244, +0x6260 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff62d0

first_record_value             equ     $0021ac34
second_record_value            equ     $0021ac36
display_pointer_table          equ     $00ffce86
append_word_to_16_slot_queue_entry equ     $00ff31e8
com_68_select_record_panel_base_6476_entry equ     $00ff6476

com_68_prepare_paired_record_values_62d0:
        ; Prepare a panel from the two selected-record values.
        move.w    #$3,d5
        bsr.w     com_68_select_record_panel_base_6476_entry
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

com_68_prepare_paired_record_values_62d0_end:
        ifne    com_68_prepare_paired_record_values_62d0_end-$00ff6332
        fail    "com_68_prepare_paired_record_values_62d0 size changed"
        endif
