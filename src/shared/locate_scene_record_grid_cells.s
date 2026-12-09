; Locate a record in both scene grids.
; COM_42.P [0x5CD4,0x5D18); 68 bytes in 6 overlays.
; A1 points to a record with grid coordinates at +$75/+$76. Use the
; grid width to locate corresponding cells in $22C000 and $224000.
; Return the range in D1, coordinates in D2/D3, row stride in D4, and
; the cell pointers in A2/A3. The matched grid propagation routine
; uses these values. Record and grid bounds remain unproven.

        org     $00ff5cd4

record_range                   equ     $00ffc478
grid_width                     equ     $00ffc3f4
search_grid                    equ     $0022c000
paired_grid                    equ     $00224000

locate_scene_record_grid_cells:
        ; Calculate the byte offset from record coordinates.
        move.w    record_range.l,d1
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        lsl.w     #$1,d2
        lsl.w     #$1,d3
        mulu.w    grid_width.l,d3
        add.w     d3,d2
        ; Set the corresponding pointers in the paired grids.
        lea.l     search_grid.l,a2
        adda.w    d2,a2
        lea.l     paired_grid.l,a3
        adda.w    d2,a3
        ; Return the coordinates, range and row stride.
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        move.w    grid_width.l,d4
        lsl.w     #$1,d4
        rts

locate_scene_record_grid_cells_end:
        ifne    locate_scene_record_grid_cells_end-locate_scene_record_grid_cells-$44
        fail    "locate_scene_record_grid_cells size changed"
        endif
