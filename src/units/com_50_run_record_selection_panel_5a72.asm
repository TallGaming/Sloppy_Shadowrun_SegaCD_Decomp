; Shadowrun Sega CD -- COM_50.P record-selection run at +0x5A72
;
; Canonical [0x5A72,0x5AD8), 102 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4880, +0x4AF6 enter this routine. Its layout
; and selection state match the maintained COM_30 record-panel path.
; It saves the task continuation and calls the existing panel helpers.
; Record and helper bounds and runtime behavior remain unproven.

        org     $00ff5a72

record_panel_state             equ     $00ffbd30
wait_record_task               equ     $00ff3d3a
prepare_first_panel_value      equ     $00ffb0bc
prepare_second_panel_value     equ     $00ffb0ee
draw_record_value_counter      equ     $00ff5dda
build_record_result_list       equ     $00ff54d4
draw_record_count_panel        equ     $00ff5748
alternate_record_path          equ     $00ff5936
setup_selected_value_display   equ     $00ff5f50
resume_record_display          equ     $00ff5bda

com_50_run_record_selection_panel_5a72:
        ; Save the continuation and prepare the record panel.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.l    a1,$3c(a0)
        bsr.w     wait_record_task
        movea.l   $3c(a0),a1
        bsr.w     prepare_first_panel_value
        bsr.w     prepare_second_panel_value
        tst.w     record_panel_state.l
        bne.b     com_50_run_record_selection_panel_5a72_draw_record_count
        bsr.w     draw_record_value_counter
        bsr.w     wait_record_task
        movea.l   $3c(a0),a1
        cmpi.b    #$3,$47(a1)
        bne.b     com_50_run_record_selection_panel_5a72_draw_record_count
        bsr.w     build_record_result_list
        bsr.w     wait_record_task
        tst.b     $2c(a0)
        beq.b     com_50_run_record_selection_panel_5a72_continue_panel
        rts
com_50_run_record_selection_panel_5a72_draw_record_count:
        ; Draw the record count when required.
        bsr.w     draw_record_count_panel
com_50_run_record_selection_panel_5a72_continue_panel:
        ; Continue the selection-panel path.
        bsr.w     wait_record_task
        tst.w     record_panel_state.l
        bne.w     alternate_record_path
        bsr.w     setup_selected_value_display
        bsr.w     wait_record_task
        bra.w     resume_record_display

com_50_run_record_selection_panel_5a72_end:
        ifne    com_50_run_record_selection_panel_5a72_end-$00ff5ad8
        fail    "com_50_run_record_selection_panel_5a72 size changed"
        endif
