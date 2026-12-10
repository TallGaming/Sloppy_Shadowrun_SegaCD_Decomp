; Shadowrun Sega CD -- COM_68.P Run the selected-record result and count panel sequence.
;
; Canonical [0x5D26,0x5D8C), 102 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4B70, +0x4DBA enter this routine.
; The record display, result-list and count-panel callees are matched.
; External conditional branches use mapped overlay continuations.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5d26

overlay_record_table           equ     $00ffbd30
wait_for_timer_or_save_continuation_entry equ     $00ff3f1e
com_68_record_display_task_578a_entry equ     $00ff578a
com_68_build_record_result_list_59fe_entry equ     $00ff59fe
existing_overlay_helper_5bea   equ     $00ff5bea
existing_overlay_helper_5ea2   equ     $00ff5ea2
existing_overlay_helper_608a   equ     $00ff608a
draw_record_count_panel_b4_entry equ     $00ff6200
existing_overlay_helper_adac   equ     $00ffadac
existing_overlay_helper_adde   equ     $00ffadde

com_68_run_record_result_count_panels_5d26:
        ; Run the selected-record result and count panel sequence.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.l    a1,$3c(a0)
        bsr.w     wait_for_timer_or_save_continuation_entry
        movea.l   $3c(a0),a1
        bsr.w     existing_overlay_helper_adac
        bsr.w     existing_overlay_helper_adde
        tst.w     overlay_record_table.l
        bne.b     .build_result_list
        bsr.w     existing_overlay_helper_608a
        bsr.w     wait_for_timer_or_save_continuation_entry
        movea.l   $3c(a0),a1
        cmpi.b    #$4,$40(a1)
        bcc.b     .build_result_list
        bsr.w     com_68_record_display_task_578a_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.b     $2c(a0)
        beq.b     .wait_for_panel
        rts
.build_result_list:
        bsr.w     com_68_build_record_result_list_59fe_entry
.wait_for_panel:
        bsr.w     wait_for_timer_or_save_continuation_entry
        tst.w     overlay_record_table.l
        bne.w     existing_overlay_helper_5bea
        bsr.w     draw_record_count_panel_b4_entry
        bsr.w     wait_for_timer_or_save_continuation_entry
        bra.w     existing_overlay_helper_5ea2

com_68_run_record_result_count_panels_5d26_end:
        ifne    com_68_run_record_result_count_panels_5d26_end-$00ff5d8c
        fail    "com_68_run_record_result_count_panels_5d26 size changed"
        endif
