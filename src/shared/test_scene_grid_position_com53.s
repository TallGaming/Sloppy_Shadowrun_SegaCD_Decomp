; Return the scene grid test in carry.
; COM_53/54/74.P [$725e,$7298)  |  58 bytes  |  entry evidence +$8dc4

        org      $00ff725e

scene_grid                     equ     $0022c000
grid_width                     equ     $00ffc3f4

test_scene_grid_position_com53:
        ; D0 is the column and D1 is the row. Each grid cell occupies two bytes.
        movem.l  d0-d2,-(a7)
        move.w   grid_width.l,d2
        lsl.w    #$1,d2
        mulu.w   d2,d1
        andi.l   #$ffff,d0
        lsl.w    #$1,d0
        add.l    d1,d0
        lea      scene_grid.l,a1
        adda.l   d0,a1

        ; Test the first byte. Preserve all three data registers on both exits.
        move.b   (a1),d0
        tst.b    d0
        beq.b    .empty_cell
        movem.l  (a7)+,d0-d2
        ori.w    #$1,sr
        rts

.empty_cell:
        movem.l  (a7)+,d0-d2
        andi.w   #$fffe,sr
        rts
