; Shadowrun Sega CD -- com 68 test neighbor grid coordinate 8c0e.
;
; Reference COM_68.P [0x8C0E,0x8C26), 24 bytes in
; 1 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ff8c0e

record_direction               equ     $00ffcf88
test_grid_coordinate_step      equ     $00ff8d04

com_68_test_neighbor_grid_coordinate_8c0e:
        ; Select the neighboring grid coordinate and return its test result.
        move.b  $41(a0),d0
        addq.b  #1,d0
        tst.l   record_direction.l
        bpl.b   .test_coordinate
        subq.b  #2,d0
.test_coordinate:
        move.b  $42(a0),d1
        bra.w   test_grid_coordinate_step

com_68_test_neighbor_grid_coordinate_8c0e_end:
        ifne    com_68_test_neighbor_grid_coordinate_8c0e_end-$00ff8c26
        fail    "com_68_test_neighbor_grid_coordinate_8c0e size changed"
        endif
