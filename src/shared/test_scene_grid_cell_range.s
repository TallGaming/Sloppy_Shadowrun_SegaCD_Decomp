; Test a record grid cell against the scene range.
; COM_42.P [0xAB98,0xABDA); 66 bytes in 6 overlays.
; Use record A0+$75/+$76 and the grid width to locate a cell in the
; scene search grid. Clear carry when its low byte is nonzero and no
; greater than the scene range at $FFC478 plus one; otherwise set carry.
; The matched record-grid search uses this range. Bounds are unproven.

        org     $00ffab98

grid_width                     equ     $00ffc3f4
search_grid                    equ     $0022c000
scene_range                    equ     $00ffc478

test_scene_grid_cell_range:
        ; Locate the record cell in the scene search grid.
        clr.w     d0
        move.b    $76(a0),d0
        move.w    grid_width.l,d1
        lsl.w     #$1,d1
        mulu.w    d1,d0
        clr.l     d1
        move.b    $75(a0),d1
        lsl.w     #$1,d1
        add.l     d1,d0
        lea.l     search_grid.l,a1
        adda.l    d0,a1
        ; Compare a nonzero cell value with the scene range.
        move.w    (a1),d0
        andi.w    #$ff,d0
        beq.b     test_scene_grid_cell_range_no_eligible_cell
        move.w    scene_range.l,d1
        addq.w    #$1,d1
        cmp.w     d0,d1
        bcs.b     test_scene_grid_cell_range_no_eligible_cell
        andi.w    #$fffe,sr
        rts
test_scene_grid_cell_range_no_eligible_cell:
        ; Return carry set if the cell does not qualify.
        ori.w     #$1,sr
        rts

test_scene_grid_cell_range_end:
        ifne    test_scene_grid_cell_range_end-test_scene_grid_cell_range-$42
        fail    "test_scene_grid_cell_range size changed"
        endif
