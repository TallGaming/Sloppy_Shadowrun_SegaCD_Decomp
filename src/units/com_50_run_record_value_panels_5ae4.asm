; Shadowrun Sega CD -- COM_50.P Run the selected-record value and total panel sequence.
;
; Canonical [0x5AE4,0x5B2C), 72 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4578, +0x475C, +0x4866, +0x4A84 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5ae4

first_record_total             equ     $0021ac00
selected_record_mode           equ     $0021ac17
append_word_to_16_slot_queue_entry equ     $00ff2f94
wait_for_timer_or_save_continuation_entry equ     $00ff3d3a
existing_overlay_helper_5b2c   equ     $00ff5b2c
existing_overlay_helper_5b98   equ     $00ff5b98
draw_second_record_total_panel_entry equ     $00ff5f86
draw_first_record_total_panel_entry equ     $00ff5fa2
draw_selected_value_total_panel_entry equ     $00ff60b0

com_50_run_record_value_panels_5ae4:
        ; Run the selected-record value and total panel sequence.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.w    #$29,d0
        bsr.w     append_word_to_16_slot_queue_entry
        move.w    #$2a,d0
        bsr.w     append_word_to_16_slot_queue_entry
        bsr.w     existing_overlay_helper_5b2c
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.b     selected_record_mode.l
        beq.b     .check_first_total
        bsr.w     draw_selected_value_total_panel_entry
        bra.b     .finish_panels
.check_first_total:
        tst.w     first_record_total.l
        bne.b     .draw_first_total
        bsr.w     draw_second_record_total_panel_entry
        bra.b     .finish_panels
.draw_first_total:
        bsr.w     draw_first_record_total_panel_entry
.finish_panels:
        bsr.w     wait_for_timer_or_save_continuation_entry
        bra.w     existing_overlay_helper_5b98

com_50_run_record_value_panels_5ae4_end:
        ifne    com_50_run_record_value_panels_5ae4_end-$00ff5b2c
        fail    "com_50_run_record_value_panels_5ae4 size changed"
        endif
