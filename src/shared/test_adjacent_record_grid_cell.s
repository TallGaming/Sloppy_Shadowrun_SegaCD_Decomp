; Test the grid cell adjacent to the current record.
; COM_10.P [0x8C12,0x8C2A); 24 bytes in 30 game images.
; Read the record coordinates at +$42/+$43. Adjust the second
; coordinate by one according to the direction sign, then branch to
; the matched grid-cell blocker test. Coordinate bounds are unproven.

        org     $00ff8c12

direction_sign                 equ     $00ff8178
test_grid_cell_blocker         equ     $00ff8c84

test_adjacent_record_grid_cell:
        ; Select the adjacent record-grid coordinate.
        move.b    $43(a0),d1
        addq.b    #$1,d1
        tst.l     direction_sign.l
        bpl.b     test_adjacent_record_grid_cell_test_cell
        subq.b    #$2,d1
test_adjacent_record_grid_cell_test_cell:
        ; Pass the coordinates to the matched blocker test.
        move.b    $42(a0),d0
        bra.w     test_grid_cell_blocker

test_adjacent_record_grid_cell_end:
        ifne    test_adjacent_record_grid_cell_end-test_adjacent_record_grid_cell-$18
        fail    "test_adjacent_record_grid_cell size changed"
        endif
