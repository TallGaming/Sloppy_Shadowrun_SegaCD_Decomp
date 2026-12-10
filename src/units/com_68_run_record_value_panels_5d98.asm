; Shadowrun Sega CD -- COM_68.P Run the selected-record value and total panel sequence.
;
; Canonical [0x5D98,0x5DF4), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x487E, +0x4A4C, +0x4B56, +0x4D48 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5d98

first_record_total             equ     $0021ac00
selected_record_mode           equ     $0021ac17
append_word_to_16_slot_queue_entry equ     $00ff31e8
wait_for_timer_or_save_continuation_entry equ     $00ff3f1e
existing_overlay_helper_5df4   equ     $00ff5df4
existing_overlay_helper_5ea2   equ     $00ff5ea2
draw_second_record_total_panel_entry equ     $00ff6236
draw_first_record_total_panel_entry equ     $00ff6252
draw_selected_value_total_panel_entry equ     $00ff6360
existing_overlay_helper_657a   equ     $00ff657a

com_68_run_record_value_panels_5d98:
        ; Run the selected-record value and total panel sequence.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.w    #$29,d0
        bsr.w     append_word_to_16_slot_queue_entry
        move.w    #$2a,d0
        bsr.w     append_word_to_16_slot_queue_entry
        bsr.w     existing_overlay_helper_5df4
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.w     first_record_total.l
        bne.b     .draw_first_total
        tst.b     selected_record_mode.l
        bne.b     .draw_selected_total
        bsr.w     draw_second_record_total_panel_entry
        bra.b     .after_total_panel
.draw_selected_total:
        bsr.w     draw_selected_value_total_panel_entry
        bra.b     .after_total_panel
.draw_first_total:
        bsr.w     draw_first_record_total_panel_entry
.after_total_panel:
        bsr.w     wait_for_timer_or_save_continuation_entry
        bsr.w     existing_overlay_helper_657a
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.b     $2c(a0)
        beq.b     .finish_panels
        rts
.finish_panels:
        bsr.w     wait_for_timer_or_save_continuation_entry
        bra.w     existing_overlay_helper_5ea2

com_68_run_record_value_panels_5d98_end:
        ifne    com_68_run_record_value_panels_5d98_end-$00ff5df4
        fail    "com_68_run_record_value_panels_5d98 size changed"
        endif
