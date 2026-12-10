; Shadowrun Sega CD -- COM_68.P Run the selected-record summary panel sequence.
;
; Canonical [0x5E26,0x5E78), 82 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4B7E, +0x4DC8 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5e26

first_record_pointer           equ     $0021abda
second_record_pointer          equ     $0021abde
selected_record_mode           equ     $0021ac17
append_word_to_16_slot_queue_entry equ     $00ff31e8
wait_for_timer_or_save_continuation_entry equ     $00ff3f1e
existing_overlay_helper_5ea2   equ     $00ff5ea2
com_68_draw_record_summary_panel_6420_entry equ     $00ff6420
existing_overlay_helper_657a   equ     $00ff657a
derive_record_panel_totals_com67_entry equ     $00ffae06

com_68_run_record_summary_panels_5e26:
        ; Run the selected-record summary panel sequence.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.w    #$29,d0
        bsr.w     append_word_to_16_slot_queue_entry
        move.w    #$2a,d0
        bsr.w     append_word_to_16_slot_queue_entry
        bsr.w     derive_record_panel_totals_com67_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        bsr.w     com_68_draw_record_summary_panel_6420_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        move.b    #$1,selected_record_mode.l
        move.l    first_record_pointer.l,second_record_pointer.l
        bsr.w     existing_overlay_helper_657a
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.b     $2c(a0)
        beq.b     .finish_panels
        rts
.finish_panels:
        bsr.w     wait_for_timer_or_save_continuation_entry
        bra.w     existing_overlay_helper_5ea2

com_68_run_record_summary_panels_5e26_end:
        ifne    com_68_run_record_summary_panels_5e26_end-$00ff5e78
        fail    "com_68_run_record_summary_panels_5e26 size changed"
        endif
