; Update cells in a COM_23 scene-grid area.
; COM_23.P [0x59D6,0x5A26); 80 bytes in 2 game images.
; Scan the caller-provided grid rectangle and conditionally update cell
; bytes through the existing helper. Matched scene-grid routines use
; the same width. Grid and helper bounds remain unproven.

        org     $00ff59d6

grid_width                     equ     $00ffc2f4
grid_cell_state                equ     $00ffc3b9
update_grid_cell               equ     $00ff5a26

update_scene_grid_cells_com23:
        ; Prepare the scene-grid rectangle scan.
        movem.l   a2,-(a7)
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        subq.w    #$1,d4
        subq.w    #$1,d5
        move.w    d5,d7
update_scene_grid_cells_com23_next_grid_row:
        ; Scan the next grid row.
        movem.l   a2,-(a7)
        move.w    d4,d6
update_scene_grid_cells_com23_next_grid_cell:
        ; Inspect the next grid cell.
        move.b    (a2)+,d0
        beq.b     update_scene_grid_cells_com23_advance_grid_cell
        cmpi.b    #$ff,d0
        beq.b     update_scene_grid_cells_com23_advance_grid_cell
        cmpi.b    #$40,d0
        bcc.b     update_scene_grid_cells_com23_store_grid_cell
        cmp.b     grid_cell_state.l,d0
        beq.b     update_scene_grid_cells_com23_store_grid_cell
        bsr.w     update_grid_cell
update_scene_grid_cells_com23_store_grid_cell:
        clr.b     d0
update_scene_grid_cells_com23_advance_grid_cell:
        move.b    d0,(a2)+
        dbra      d6,update_scene_grid_cells_com23_next_grid_cell
        movem.l   (a7)+,a2
        adda.w    d2,a2
        dbra      d7,update_scene_grid_cells_com23_next_grid_row
        addq.w    #$1,d4
        addq.w    #$1,d5
        movem.l   (a7)+,a2
        rts

update_scene_grid_cells_com23_end:
        ifne    update_scene_grid_cells_com23_end-update_scene_grid_cells_com23-$50
        fail    "update_scene_grid_cells_com23 size changed"
        endif
