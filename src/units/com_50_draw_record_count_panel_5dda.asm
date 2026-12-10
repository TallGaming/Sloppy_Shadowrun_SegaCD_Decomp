; Shadowrun Sega CD -- COM_50.P Prepare a panel and draw the selected-record count.
;
; Canonical [0x5DDA,0x5E2C), 82 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5A96 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5dda

record_counter                 equ     $0021abf0
display_pointer_table          equ     $00ffce86
append_word_to_16_slot_queue_entry equ     $00ff2f94
select_record_panel_base_entry equ     $00ff61c6
com_50_draw_record_value_digits_623c_entry equ     $00ff623c

com_50_draw_record_count_panel_5dda:
        ; Prepare a panel and draw the selected-record count.
        move.w    #$b0,d0
        move.w    #$0,d5
        bsr.w     select_record_panel_base_entry
        movem.l   d5,-(a7)
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.w    d5,$8(a3)
        addi.w    #$100,d5
        move.w    d5,$14(a3)
        addi.w    #$14,d5
        lsr.w     #$2,d0
        bsr.w     append_word_to_16_slot_queue_entry
        move.w    record_counter.l,d1
        bsr.w     com_50_draw_record_value_digits_623c_entry
        movem.l   (a7)+,d5
        move.w    #$a4,d0
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.w    d5,$4(a3)
        rts

com_50_draw_record_count_panel_5dda_end:
        ifne    com_50_draw_record_count_panel_5dda_end-$00ff5e2c
        fail    "com_50_draw_record_count_panel_5dda size changed"
        endif
