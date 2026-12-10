; Adjust cell bytes in a COM_23 scene-grid area.
; COM_23.P [0x5ACE,0x5B1E); 80 bytes in 2 game images.
; Scan the caller-provided grid rectangle and conditionally adjust the
; second byte of each cell. Matched scene-grid routines use the same
; width. Grid bounds remain unproven.

        org     $00ff5ace

grid_width                     equ     $00ffc2f4
grid_cell_limit                equ     $00ffc378

adjust_scene_grid_cell_bytes_com23:
        ; Prepare the scene-grid rectangle scan.
        movem.l   a2,-(a7)
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        move.w    grid_cell_limit.l,d1
        addq.w    #$1,d1
        subq.w    #$1,d4
        subq.w    #$1,d5
        move.w    d5,d7
adjust_scene_grid_cell_bytes_com23_next_grid_row:
        ; Scan the next grid row.
        movem.l   a2,-(a7)
        move.w    d4,d6
adjust_scene_grid_cell_bytes_com23_next_grid_cell:
        ; Adjust the next grid-cell byte.
        move.b    $1(a2),d0
        beq.b     adjust_scene_grid_cell_bytes_com23_check_cell_limit
        cmp.b     d0,d1
        bcc.b     adjust_scene_grid_cell_bytes_com23_clamp_cell
adjust_scene_grid_cell_bytes_com23_check_cell_limit:
        move.b    #$ff,d0
        bra.b     adjust_scene_grid_cell_bytes_com23_store_cell
adjust_scene_grid_cell_bytes_com23_clamp_cell:
        clr.b     d0
adjust_scene_grid_cell_bytes_com23_store_cell:
        move.b    d0,$1(a2)
        addq.l    #$2,a2
        dbra      d6,adjust_scene_grid_cell_bytes_com23_next_grid_cell
        movem.l   (a7)+,a2
        adda.w    d2,a2
        dbra      d7,adjust_scene_grid_cell_bytes_com23_next_grid_row
        addq.w    #$1,d4
        addq.w    #$1,d5
        movem.l   (a7)+,a2
        rts

adjust_scene_grid_cell_bytes_com23_end:
        ifne    adjust_scene_grid_cell_bytes_com23_end-adjust_scene_grid_cell_bytes_com23-$50
        fail    "adjust_scene_grid_cell_bytes_com23 size changed"
        endif
