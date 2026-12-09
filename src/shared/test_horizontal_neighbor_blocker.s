; Test the horizontal neighbor of a record against the grid.
; COM_10.P [0x8BFA,0x8C12); 24 bytes in 30 overlays.
; Take X from A0+$42 and add one, or subtract one when $FF8174 is
; negative. Take Y from A0+$43 and tail-call the existing grid test.
; The grid helper, coordinate bounds and result are not established here.

        org     $00ff8bfa

horizontal_direction    equ     $00ff8174

test_horizontal_neighbor_blocker:
        move.b  $42(a0),d0
        addq.b  #1,d0
        tst.l   horizontal_direction.l
        bpl.b   .read_y
        subq.b  #2,d0
.read_y:
        move.b  $43(a0),d1
        bra.w   test_horizontal_neighbor_blocker+$8a

test_horizontal_neighbor_blocker_end:
        ifne    test_horizontal_neighbor_blocker_end-test_horizontal_neighbor_blocker-$18
        fail    "horizontal neighbor test size changed"
        endif
