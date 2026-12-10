; Run the record-selection panel for COM_30.
; COM_30.P [0x5A22,0x5A88); 102 bytes in 2 game images.
; Save the task continuation and call the matched record-value, result
; list and display helpers. The overlay uses its own relative helper
; targets. Record and display bounds remain unproven.

        org     $00ff5a22

record_panel_state             equ     $00ffbd30
wait_record_task               equ     $00ff3cea
prepare_first_panel_value      equ     $00ffae5e
prepare_second_panel_value     equ     $00ffae90
draw_record_value_counter      equ     $00ff5d8a
build_record_result_list       equ     $00ff5484
draw_record_count_panel        equ     $00ff56f8
alternate_record_path          equ     $00ff58e6
setup_selected_value_display   equ     $00ff5f00
resume_record_display          equ     $00ff5b8a

run_record_selection_panel_com30:
        ; Save the continuation and prepare the record panel.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.l    a1,$3c(a0)
        bsr.w     wait_record_task
        movea.l   $3c(a0),a1
        bsr.w     prepare_first_panel_value
        bsr.w     prepare_second_panel_value
        tst.w     record_panel_state.l
        bne.b     run_record_selection_panel_com30_draw_record_count
        bsr.w     draw_record_value_counter
        bsr.w     wait_record_task
        movea.l   $3c(a0),a1
        cmpi.b    #$3,$47(a1)
        bne.b     run_record_selection_panel_com30_draw_record_count
        bsr.w     build_record_result_list
        bsr.w     wait_record_task
        tst.b     $2c(a0)
        beq.b     run_record_selection_panel_com30_continue_panel
        rts
run_record_selection_panel_com30_draw_record_count:
        ; Draw the record count when required.
        bsr.w     draw_record_count_panel
run_record_selection_panel_com30_continue_panel:
        ; Continue the selection-panel path.
        bsr.w     wait_record_task
        tst.w     record_panel_state.l
        bne.w     alternate_record_path
        bsr.w     setup_selected_value_display
        bsr.w     wait_record_task
        bra.w     resume_record_display

run_record_selection_panel_com30_end:
        ifne    run_record_selection_panel_com30_end-run_record_selection_panel_com30-$66
        fail    "run_record_selection_panel_com30 size changed"
        endif
