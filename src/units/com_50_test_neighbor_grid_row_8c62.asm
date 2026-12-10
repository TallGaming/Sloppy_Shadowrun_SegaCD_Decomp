; Shadowrun Sega CD -- com 50 test neighbor grid row 8c62.
;
; Reference COM_50.P [0x8C62,0x8C7A), 24 bytes.
; All 1 game occurrences have mapped direct callers and call
; the matched test_grid_cell_blocker game-grid routine. Grid bounds remain unproven.

        org     $00ff8c62

row_direction                  equ     $00ff81c8
test_grid_cell_blocker         equ     $00ff8cd4

com_50_test_neighbor_grid_row_8c62:
        ; Select a neighboring row, then return the blocker result.
        move.b  $43(a0),d1
        addq.b  #1,d1
        tst.l   row_direction.l
        bpl.b   .test_cell
        subq.b  #2,d1
.test_cell:
        move.b  $42(a0),d0
        bra.w   test_grid_cell_blocker

com_50_test_neighbor_grid_row_8c62_end:
        ifne    com_50_test_neighbor_grid_row_8c62_end-$00ff8c7a
        fail    "com_50_test_neighbor_grid_row_8c62 size changed"
        endif
