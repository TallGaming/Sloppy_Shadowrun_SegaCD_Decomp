; Classify scene grid cells with the existing record helper.
; COM_42.P [0x5E48,0x5E98); 80 bytes in 6 overlays.
; A2 addresses two-byte grid cells. D4/D5 give the area width and height.
; For each first cell byte, preserve zero and $FF; for other values below
; $40, call the matched record-grid helper unless the value equals the
; comparison byte at $FFC4B9. Write zero for all nonzero values except $FF.
; Grid bounds and helper effects remain unproven.

        org     $00ff5e48

grid_width                     equ     $00ffc3f4
comparison_record_byte             equ     $00ffc4b9
sample_record_grid_line        equ     $00ff5e98

classify_scene_grid_record_cells:
        ; Calculate the row stride and preserve the start address.
        movem.l   a2,-(a7)
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        subq.w    #$1,d4
        subq.w    #$1,d5
        move.w    d5,d7
classify_scene_grid_record_cells_next_row:
        movem.l   a2,-(a7)
        move.w    d4,d6
classify_scene_grid_record_cells_next_cell:
        ; Classify each cell using its record identifier.
        move.b    (a2)+,d0
        beq.b     classify_scene_grid_record_cells_store_classification
        cmpi.b    #$ff,d0
        beq.b     classify_scene_grid_record_cells_store_classification
        cmpi.b    #$40,d0
        bcc.b     classify_scene_grid_record_cells_clear_classification
        cmp.b     comparison_record_byte.l,d0
        beq.b     classify_scene_grid_record_cells_clear_classification
        bsr.w     sample_record_grid_line
classify_scene_grid_record_cells_clear_classification:
        clr.b     d0
classify_scene_grid_record_cells_store_classification:
        ; Store the result and continue across the grid area.
        move.b    d0,(a2)+
        dbra      d6,classify_scene_grid_record_cells_next_cell
        movem.l   (a7)+,a2
        adda.w    d2,a2
        dbra      d7,classify_scene_grid_record_cells_next_row
        addq.w    #$1,d4
        addq.w    #$1,d5
        movem.l   (a7)+,a2
        rts

classify_scene_grid_record_cells_end:
        ifne    classify_scene_grid_record_cells_end-classify_scene_grid_record_cells-$50
        fail    "classify_scene_grid_record_cells size changed"
        endif
