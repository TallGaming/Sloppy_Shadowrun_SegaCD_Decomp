; Mark scene grid cells by their first byte.
; COM_42.P [0x5DFE,0x5E48); 74 bytes in 6 overlays.
; A2 addresses two-byte grid cells. D4/D5 give area width and height.
; For each cell, write zero to the second byte when the first byte is
; zero or in $40..$7F; write $FF otherwise. The scene search setup calls
; this before the matched grid path code. Grid bounds remain unproven.

        org     $00ff5dfe

grid_width                     equ     $00ffc3f4

mark_scene_grid_blocking_cells:
        ; Calculate the row stride and preserve the start address.
        movem.l   a2,-(a7)
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        subq.w    #$1,d4
        subq.w    #$1,d5
        move.w    d5,d7
mark_scene_grid_blocking_cells_next_row:
        movem.l   a2,-(a7)
        move.w    d4,d6
mark_scene_grid_blocking_cells_next_cell:
        ; Classify the first byte and store a mark in the second.
        move.b    (a2)+,d0
        beq.b     mark_scene_grid_blocking_cells_mark_open
        cmpi.b    #$40,d0
        bcs.b     mark_scene_grid_blocking_cells_mark_blocked
        cmpi.b    #$80,d0
        bcs.b     mark_scene_grid_blocking_cells_mark_open
mark_scene_grid_blocking_cells_mark_blocked:
        move.b    #$ff,d0
        bra.b     mark_scene_grid_blocking_cells_store_mark
mark_scene_grid_blocking_cells_mark_open:
        clr.b     d0
mark_scene_grid_blocking_cells_store_mark:
        ; Continue across the area, then restore its dimensions.
        move.b    d0,(a2)+
        dbra      d6,mark_scene_grid_blocking_cells_next_cell
        movem.l   (a7)+,a2
        adda.w    d2,a2
        dbra      d7,mark_scene_grid_blocking_cells_next_row
        addq.w    #$1,d4
        addq.w    #$1,d5
        movem.l   (a7)+,a2
        rts

mark_scene_grid_blocking_cells_end:
        ifne    mark_scene_grid_blocking_cells_end-mark_scene_grid_blocking_cells-$4a
        fail    "mark_scene_grid_blocking_cells size changed"
        endif
