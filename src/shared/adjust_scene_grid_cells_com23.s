; Adjust cells in a COM_23 scene-grid area.
; COM_23.P [0x598C,0x59D6); 74 bytes in 2 game images.
; Scan the caller-provided grid rectangle and conditionally adjust cell
; bytes. Matched scene-grid routines use the same width. Grid bounds
; remain unproven.

        org     $00ff598c

grid_width                     equ     $00ffc2f4

adjust_scene_grid_cells_com23:
        ; Prepare the scene-grid rectangle scan.
        movem.l   a2,-(a7)
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        subq.w    #$1,d4
        subq.w    #$1,d5
        move.w    d5,d7
adjust_scene_grid_cells_com23_next_grid_row:
        ; Scan the next grid row.
        movem.l   a2,-(a7)
        move.w    d4,d6
adjust_scene_grid_cells_com23_next_grid_cell:
        ; Inspect the next grid cell.
        move.b    (a2)+,d0
        beq.b     adjust_scene_grid_cells_com23_advance_cell
        cmpi.b    #$40,d0
        bcs.b     adjust_scene_grid_cells_com23_adjust_cell
        cmpi.b    #$80,d0
        bcs.b     adjust_scene_grid_cells_com23_advance_cell
adjust_scene_grid_cells_com23_adjust_cell:
        move.b    #$ff,d0
        bra.b     adjust_scene_grid_cells_com23_store_cell
adjust_scene_grid_cells_com23_advance_cell:
        clr.b     d0
adjust_scene_grid_cells_com23_store_cell:
        move.b    d0,(a2)+
        dbra      d6,adjust_scene_grid_cells_com23_next_grid_cell
        movem.l   (a7)+,a2
        adda.w    d2,a2
        dbra      d7,adjust_scene_grid_cells_com23_next_grid_row
        addq.w    #$1,d4
        addq.w    #$1,d5
        movem.l   (a7)+,a2
        rts

adjust_scene_grid_cells_com23_end:
        ifne    adjust_scene_grid_cells_com23_end-adjust_scene_grid_cells_com23-$4a
        fail    "adjust_scene_grid_cells_com23 size changed"
        endif
