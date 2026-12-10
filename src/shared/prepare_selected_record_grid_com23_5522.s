; Shadowrun Sega CD -- Prepare the selected record and its grid display state.
;
; Reference COM_23.P [0x5522,0x554E), 44 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff5522

grid_cell_limit                equ     $00ffc378
selected_record                equ     $00ffc3b4
existing_action_helper_36da    equ     $00ff36da
existing_action_helper_558a    equ     $00ff558a
prepare_record_grid_search_area_com23_entry equ     $00ff58dc
adjust_scene_grid_cells_com23_entry equ     $00ff598c
existing_action_helper_5cfe    equ     $00ff5cfe

prepare_selected_record_grid_com23_5522:
        ; Prepare the selected record and its grid display state.
        movea.l   selected_record.l,a1
        clr.w     d0
        move.b    $41(a1),d0
        move.w    d0,grid_cell_limit.l
        bsr.w     prepare_record_grid_search_area_com23_entry
        bsr.w     adjust_scene_grid_cells_com23_entry
        bsr.w     existing_action_helper_558a
        bsr.w     existing_action_helper_5cfe
        move.w    #$8b00,d0
        bsr.w     existing_action_helper_36da
        rts

prepare_selected_record_grid_com23_5522_end:
        ifne    prepare_selected_record_grid_com23_5522_end-$00ff554e
        fail    "prepare_selected_record_grid_com23_5522 size changed"
        endif
