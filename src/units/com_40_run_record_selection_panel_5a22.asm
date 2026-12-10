; Shadowrun Sega CD -- COM_40.P record-selection run at +0x5A22
;
; Canonical [0x5A22,0x5A88), 102 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4830, +0x4AA6 enter this routine. Its layout
; and selection state match the maintained COM_30 record-panel path.
; It saves the task continuation and calls the existing panel helpers.
; Record and helper bounds and runtime behavior remain unproven.

        org     $00ff5a22

record_panel_state             equ     $00ffbd30
wait_record_task               equ     $00ff3cea
prepare_first_panel_value      equ     $00ffad9c
prepare_second_panel_value     equ     $00ffadce
draw_record_value_counter      equ     $00ff5d8a
build_record_result_list       equ     $00ff5484
draw_record_count_panel        equ     $00ff56f8
alternate_record_path          equ     $00ff58e6
setup_selected_value_display   equ     $00ff5f00
resume_record_display          equ     $00ff5b8a

com_40_run_record_selection_panel_5a22:
        ; Save the continuation and prepare the record panel.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.l    a1,$3c(a0)
        bsr.w     wait_record_task
        movea.l   $3c(a0),a1
        bsr.w     prepare_first_panel_value
        bsr.w     prepare_second_panel_value
        tst.w     record_panel_state.l
        bne.b     com_40_run_record_selection_panel_5a22_draw_record_count
        bsr.w     draw_record_value_counter
        bsr.w     wait_record_task
        movea.l   $3c(a0),a1
        cmpi.b    #$3,$47(a1)
        bne.b     com_40_run_record_selection_panel_5a22_draw_record_count
        bsr.w     build_record_result_list
        bsr.w     wait_record_task
        tst.b     $2c(a0)
        beq.b     com_40_run_record_selection_panel_5a22_continue_panel
        rts
com_40_run_record_selection_panel_5a22_draw_record_count:
        ; Draw the record count when required.
        bsr.w     draw_record_count_panel
com_40_run_record_selection_panel_5a22_continue_panel:
        ; Continue the selection-panel path.
        bsr.w     wait_record_task
        tst.w     record_panel_state.l
        bne.w     alternate_record_path
        bsr.w     setup_selected_value_display
        bsr.w     wait_record_task
        bra.w     resume_record_display

com_40_run_record_selection_panel_5a22_end:
        ifne    com_40_run_record_selection_panel_5a22_end-$00ff5a88
        fail    "com_40_run_record_selection_panel_5a22 size changed"
        endif
