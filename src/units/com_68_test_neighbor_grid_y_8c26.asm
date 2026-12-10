; Shadowrun Sega CD -- com 68 test neighbor grid y 8c26.
;
; COM_68.P [0x8C26,0x8C3E), 24 bytes; mapped direct
; callers at +0x8BC0, +0x8BE6. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff8c26

record_y_direction            equ     $00ffcf8c
test_grid_coordinate_step     equ     $00ff8d04

com_68_test_neighbor_grid_y_8c26:
        ; Select the neighboring row and return its grid test result.
        move.b  $42(a0),d1
        addq.b  #1,d1
        tst.l   record_y_direction.l
        bpl.b   .test_coordinate
        subq.b  #2,d1
.test_coordinate:
        move.b  $41(a0),d0
        bra.w   test_grid_coordinate_step

com_68_test_neighbor_grid_y_8c26_end:
        ifne    com_68_test_neighbor_grid_y_8c26_end-$00ff8c3e
        fail    "com_68_test_neighbor_grid_y_8c26 size changed"
        endif
