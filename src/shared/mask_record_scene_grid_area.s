; Apply masks to a record area in the paired scene grids.
; COM_42.P [0x5FA8,0x6026); 126 bytes in 6 overlays.
; The matched search-area routine publishes the area and cursor. D2.W
; and D3.W are masks. The first pass applies D2 to the corresponding
; area at $22C000; the second applies D3 at the $224000 cursor.
; This mirrors the already matched grid rectangle path. Area and grid
; bounds and nonzero dimensions are not established.

        org     $00ff5fa8

grid_width                   equ     $00ffc3f4
area_width                   equ     $00ffc47e
area_height                  equ     $00ffc480
scene_grid_cursor            equ     $00ffc486

mask_record_scene_grid_area:
        ; Translate the scene-grid cursor to the paired search grid.
        movea.l   scene_grid_cursor.l,a2
        suba.l    #$224000,a2
        adda.l    #$22c000,a2
        move.w    area_width.l,d4
        move.w    area_height.l,d5
        subq.w    #$1,d4
        subq.w    #$1,d5
mask_record_scene_grid_area_search_grid_row:
        ; Mask each word in the first grid rectangle.
        movem.l   a2,-(a7)
        move.w    d4,d6
mask_record_scene_grid_area_search_grid_cell:
        move.w    (a2),d0
        and.w     d2,d0
        move.w    d0,(a2)+
        dbra      d6,mask_record_scene_grid_area_search_grid_cell
        movem.l   (a7)+,a2
        adda.w    grid_width.l,a2
        adda.w    grid_width.l,a2
        dbra      d5,mask_record_scene_grid_area_search_grid_row
        ; Repeat at the scene-grid cursor with the second mask.
        movea.l   scene_grid_cursor.l,a2
        move.w    area_width.l,d4
        move.w    area_height.l,d5
        subq.w    #$1,d4
        subq.w    #$1,d5
mask_record_scene_grid_area_scene_grid_row:
        movem.l   a2,-(a7)
        move.w    d4,d6
mask_record_scene_grid_area_scene_grid_cell:
        and.w     d3,(a2)+
        dbra      d6,mask_record_scene_grid_area_scene_grid_cell
        movem.l   (a7)+,a2
        adda.w    grid_width.l,a2
        adda.w    grid_width.l,a2
        dbra      d5,mask_record_scene_grid_area_scene_grid_row
        rts

mask_record_scene_grid_area_end:
        ifne    mask_record_scene_grid_area_end-mask_record_scene_grid_area-$7e
        fail    "mask_record_scene_grid_area size changed"
        endif
