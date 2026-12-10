; Prepare the record search scene grid.
; COM_42.P [0x59C6,0x59E0); 26 bytes in 6 game images.
; Call the matched search-area, cell-classification and cursor helpers,
; then call the preserved scene-grid renderer and publish the display
; mode. The renderer remains separate and unenrolled.

        org     $00ff59c6

prepare_record_grid_search_area equ     $00ff5d4e
classify_scene_grid_record_cells equ     $00ff5e48
prepare_alternate_record_grid_cursor equ     $00ff5ae6
preserved_scene_grid_renderer  equ     $00ff6170
publish_display_mode           equ     $00ff3c7c

prepare_record_search_scene_grid:
        ; Prepare and display the record search grid.
        bsr.w     prepare_record_grid_search_area
        bsr.w     classify_scene_grid_record_cells
        bsr.w     prepare_alternate_record_grid_cursor
        bsr.w     preserved_scene_grid_renderer
        move.w    #$8b00,d0
        bsr.w     publish_display_mode
        rts

prepare_record_search_scene_grid_end:
        ifne    prepare_record_search_scene_grid_end-prepare_record_search_scene_grid-$1a
        fail    "prepare_record_search_scene_grid size changed"
        endif
