; Mark grid cells that exceed the scene record range.
; COM_42.P [0x5F40,0x5F90); 80 bytes in 6 overlays.
; A2 addresses two-byte grid cells. D4/D5 give area width and height.
; Compare each second byte with the range at $FFC478 plus one. Store
; zero for nonzero values at or below the limit, otherwise store $FF.
; The caller then starts the matched record path search. Bounds remain
; unproven.

        org     $00ff5f40

grid_width                     equ     $00ffc3f4
record_range                   equ     $00ffc478

mark_scene_grid_range_limit:
        ; Calculate the row stride and record range limit.
        movem.l   a2,-(a7)
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        move.w    record_range.l,d1
        addq.w    #$1,d1
        subq.w    #$1,d4
        subq.w    #$1,d5
        move.w    d5,d7
mark_scene_grid_range_limit_next_row:
        movem.l   a2,-(a7)
        move.w    d4,d6
mark_scene_grid_range_limit_next_cell:
        ; Convert each cell range byte into an open or blocked mark.
        move.b    $1(a2),d0
        beq.b     mark_scene_grid_range_limit_mark_blocked
        cmp.b     d0,d1
        bcc.b     mark_scene_grid_range_limit_mark_open
mark_scene_grid_range_limit_mark_blocked:
        move.b    #$ff,d0
        bra.b     mark_scene_grid_range_limit_store_mark
mark_scene_grid_range_limit_mark_open:
        clr.b     d0
mark_scene_grid_range_limit_store_mark:
        ; Store the mark and advance to the next cell.
        move.b    d0,$1(a2)
        addq.l    #$2,a2
        dbra      d6,mark_scene_grid_range_limit_next_cell
        movem.l   (a7)+,a2
        adda.w    d2,a2
        dbra      d7,mark_scene_grid_range_limit_next_row
        addq.w    #$1,d4
        addq.w    #$1,d5
        movem.l   (a7)+,a2
        rts

mark_scene_grid_range_limit_end:
        ifne    mark_scene_grid_range_limit_end-mark_scene_grid_range_limit-$50
        fail    "mark_scene_grid_range_limit size changed"
        endif
