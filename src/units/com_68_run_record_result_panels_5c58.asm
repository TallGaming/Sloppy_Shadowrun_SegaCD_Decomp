; Shadowrun Sega CD -- COM_68.P Run the selected-record result and panel sequence.
;
; Canonical [0x5C58,0x5CC2), 106 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x487A, +0x4A48, +0x4B52, +0x4D44 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5c58

second_record_pointer          equ     $0021abde
record_state_f2                equ     $0021abf2
record_state_f8                equ     $0021abf8
overlay_record_table           equ     $00ffbd30
wait_for_timer_or_save_continuation_entry equ     $00ff3f1e
com_68_record_display_task_578a_entry equ     $00ff578a
com_68_build_record_result_list_59fe_entry equ     $00ff59fe
existing_overlay_helper_5bea   equ     $00ff5bea
existing_overlay_helper_5cc2   equ     $00ff5cc2
existing_overlay_helper_5cf4   equ     $00ff5cf4
existing_overlay_helper_5ea2   equ     $00ff5ea2
com_68_mode_selected_value_display_6110_entry equ     $00ff6110
draw_record_result_value_panel_entry equ     $00ff61d6

com_68_run_record_result_panels_5c58:
        ; Run the selected-record result and panel sequence.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.l    a1,$3c(a0)
        bsr.w     existing_overlay_helper_5cc2
        bsr.w     existing_overlay_helper_5cf4
        tst.w     overlay_record_table.l
        bne.b     .build_result_list
        bsr.w     com_68_mode_selected_value_display_6110_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        movea.l   second_record_pointer.l,a1
        cmpi.b    #$4,$40(a1)
        bcc.b     .build_result_list
        bsr.w     com_68_record_display_task_578a_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.b     $2c(a0)
        beq.b     .after_result_list
        rts
.build_result_list:
        bsr.w     com_68_build_record_result_list_59fe_entry
.after_result_list:
        move.w    record_state_f2.l,record_state_f8.l
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.w     overlay_record_table.l
        bne.w     existing_overlay_helper_5bea
        bsr.w     draw_record_result_value_panel_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        bra.w     existing_overlay_helper_5ea2

com_68_run_record_result_panels_5c58_end:
        ifne    com_68_run_record_result_panels_5c58_end-$00ff5cc2
        fail    "com_68_run_record_result_panels_5c58 size changed"
        endif
