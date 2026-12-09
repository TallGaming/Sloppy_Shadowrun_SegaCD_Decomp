; Prepare the scene grid for the selected record.
; COM_42.P [0x5994,0x59C0); 44 bytes in 6 overlays.
; Read selected-record byte +$41 as the search radius. Call the matched
; area and grid-cell preparation helpers, then the existing grid setup
; and preserved renderer at +$6170. Queue the existing display command.
; The renderer and display-command helper remain outside this source.

        org     $00ff5994

selected_record                equ     $00ffc4b4
scene_search_radius            equ     $00ffc478
prepare_record_grid_search_area equ     $00ff5d4e
mark_scene_grid_blocking_cells equ     $00ff5dfe
prepare_record_grid_cursors    equ     $00ff59fc
preserved_scene_grid_renderer  equ     $00ff6170
queue_display_command          equ     $00ff3c7c

prepare_selected_record_scene_grid:
        ; Set the search radius from the selected record.
        movea.l   selected_record.l,a1
        clr.w     d0
        move.b    $41(a1),d0
        move.w    d0,scene_search_radius.l
        ; Prepare the grid and call the preserved scene renderer.
        bsr.w     prepare_record_grid_search_area
        bsr.w     mark_scene_grid_blocking_cells
        bsr.w     prepare_record_grid_cursors
        bsr.w     preserved_scene_grid_renderer
        ; Queue the existing display command.
        move.w    #$8b00,d0
        bsr.w     queue_display_command
        rts

prepare_selected_record_scene_grid_end:
        ifne    prepare_selected_record_scene_grid_end-prepare_selected_record_scene_grid-$2c
        fail    "prepare_selected_record_scene_grid size changed"
        endif
