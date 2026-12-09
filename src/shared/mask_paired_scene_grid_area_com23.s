; Mask the paired scene grids for COM_23 and COM_24.
; COM_23.P [0x5B36,0x5BB4); 126 bytes in 2 overlays.
; Use the clipped scene-grid cursor and the two grid base pointers to
; locate corresponding cells. Apply D2.W to the search-grid words and
; D3.W to scene-grid words across the stored area width and height.
; The matched search-area routine publishes the cursors and dimensions.
; Grid bounds remain unproven.

        org     $00ff5b36

scene_grid_cursor              equ     $00ffc386
scene_grid_base                equ     $00ffc748
search_grid_base               equ     $00ffc74c
area_width                     equ     $00ffc37e
area_height                    equ     $00ffc380
grid_width                     equ     $00ffc2f4

mask_paired_scene_grid_area_com23:
        ; Locate the corresponding search-grid area.
        movea.l   scene_grid_cursor.l,a2
        suba.l    scene_grid_base.l,a2
        adda.l    search_grid_base.l,a2
        move.w    area_width.l,d4
        move.w    area_height.l,d5
        subq.w    #$1,d4
        subq.w    #$1,d5
mask_paired_scene_grid_area_com23_next_search_row:
        movem.l   a2,-(a7)
        move.w    d4,d6
mask_paired_scene_grid_area_com23_next_search_cell:
        ; Apply the first mask to each search-grid word.
        move.w    (a2),d0
        and.w     d2,d0
        move.w    d0,(a2)+
        dbra      d6,mask_paired_scene_grid_area_com23_next_search_cell
        movem.l   (a7)+,a2
        adda.w    grid_width.l,a2
        adda.w    grid_width.l,a2
        dbra      d5,mask_paired_scene_grid_area_com23_next_search_row
        ; Return to the scene-grid cursor and load the area dimensions.
        movea.l   scene_grid_cursor.l,a2
        move.w    area_width.l,d4
        move.w    area_height.l,d5
        subq.w    #$1,d4
        subq.w    #$1,d5
mask_paired_scene_grid_area_com23_next_scene_row:
        movem.l   a2,-(a7)
        move.w    d4,d6
mask_paired_scene_grid_area_com23_next_scene_cell:
        ; Apply the second mask to each scene-grid word.
        and.w     d3,(a2)+
        dbra      d6,mask_paired_scene_grid_area_com23_next_scene_cell
        movem.l   (a7)+,a2
        adda.w    grid_width.l,a2
        adda.w    grid_width.l,a2
        dbra      d5,mask_paired_scene_grid_area_com23_next_scene_row
        rts

mask_paired_scene_grid_area_com23_end:
        ifne    mask_paired_scene_grid_area_com23_end-mask_paired_scene_grid_area_com23-$7e
        fail    "mask_paired_scene_grid_area_com23 size changed"
        endif
