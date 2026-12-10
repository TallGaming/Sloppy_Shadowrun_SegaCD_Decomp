; Shadowrun Sega CD -- COM_68.P Prepare a panel and draw the selected-record count.
;
; Canonical [0x608A,0x60DC), 82 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5D4A enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff608a

record_counter                 equ     $0021abf0
display_pointer_table          equ     $00ffce86
append_word_to_16_slot_queue_entry equ     $00ff31e8
com_68_select_record_panel_base_6476_entry equ     $00ff6476
com_68_draw_record_value_digits_64ec_entry equ     $00ff64ec

com_68_draw_record_count_panel_608a:
        ; Prepare a panel and draw the selected-record count.
        move.w    #$b0,d0
        move.w    #$0,d5
        bsr.w     com_68_select_record_panel_base_6476_entry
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
        bsr.w     com_68_draw_record_value_digits_64ec_entry
        movem.l   (a7)+,d5
        move.w    #$a4,d0
        movea.l   display_pointer_table.l,a3
        movea.l   (a3,d0.w),a3
        move.w    d5,$4(a3)
        rts

com_68_draw_record_count_panel_608a_end:
        ifne    com_68_draw_record_count_panel_608a_end-$00ff60dc
        fail    "com_68_draw_record_count_panel_608a size changed"
        endif
