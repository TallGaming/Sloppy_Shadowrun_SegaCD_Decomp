; Shadowrun Sega CD -- com 50 test neighbor grid column 8c4a.
;
; Reference COM_50.P [0x8C4A,0x8C62), 24 bytes.
; All 1 game occurrences have mapped direct callers and call
; the matched test_grid_cell_blocker game-grid routine. Grid bounds remain unproven.

        org     $00ff8c4a

column_direction               equ     $00ff81c4
test_grid_cell_blocker         equ     $00ff8cd4

com_50_test_neighbor_grid_column_8c4a:
        ; Select a neighboring column, then return the blocker result.
        move.b  $42(a0),d0
        addq.b  #1,d0
        tst.l   column_direction.l
        bpl.b   .test_cell
        subq.b  #2,d0
.test_cell:
        move.b  $43(a0),d1
        bra.w   test_grid_cell_blocker

com_50_test_neighbor_grid_column_8c4a_end:
        ifne    com_50_test_neighbor_grid_column_8c4a_end-$00ff8c62
        fail    "com_50_test_neighbor_grid_column_8c4a size changed"
        endif
