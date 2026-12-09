; Test a scene grid cell for COM_23 and COM_24.
; COM_23.P [0x8122,0x81BE); 156 bytes in 2 overlays.
; D0/D1 supply grid coordinates. Reject $FF and coordinates outside
; the grid, then inspect the first byte of the indexed search cell.
; Values below five pass; $05..$3F and $80..$FF fail. Values $40..$7F
; pass and update the saved cell value and change flag when different.
; Carry clears on pass and sets on failure. Grid bounds are unproven.

        org     $00ff8122

grid_width                     equ     $00ffc2f4
grid_height                    equ     $00ffc2f6
search_grid                    equ     $00ffc74c
saved_cell_value               equ     $00ffc600
cell_value_changed             equ     $00ffc6d8

test_scene_grid_cell_com23:
        ; Reject sentinel or out-of-range coordinates.
        movem.l   d0-d1,-(a7)
        cmpi.b    #$ff,d0
        beq.w     test_scene_grid_cell_com23_cell_fails
        cmp.w     grid_width.l,d0
        bcc.w     test_scene_grid_cell_com23_cell_fails
        cmpi.b    #$ff,d1
        beq.w     test_scene_grid_cell_com23_cell_fails
        cmp.w     grid_height.l,d1
        bcc.w     test_scene_grid_cell_com23_cell_fails
        ; Locate the grid cell and classify its first byte.
        andi.l    #$ff,d0
        andi.l    #$ff,d1
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        mulu.w    d2,d1
        lsl.l     #$1,d0
        add.l     d1,d0
        movea.l   search_grid.l,a1
        adda.l    d0,a1
        cmpi.b    #$5,(a1)
        bcs.b     test_scene_grid_cell_com23_cell_passes
        cmpi.b    #$80,(a1)
        bcc.b     test_scene_grid_cell_com23_cell_fails
        cmpi.b    #$40,(a1)
        bcc.b     test_scene_grid_cell_com23_check_saved_cell
        clr.w     d0
        move.b    (a1),d0
        cmp.w     saved_cell_value.l,d0
        beq.b     test_scene_grid_cell_com23_cell_fails
        bra.w     test_scene_grid_cell_com23_cell_fails
test_scene_grid_cell_com23_cell_passes:
        ; Return carry clear when the cell passes.
        movem.l   (a7)+,d0-d1
        andi.w    #$fffe,sr
        rts
test_scene_grid_cell_com23_cell_fails:
        ; Return carry set when the cell fails.
        movem.l   (a7)+,d0-d1
        ori.w     #$1,sr
        rts
test_scene_grid_cell_com23_check_saved_cell:
        ; Update the saved cell value and change flag when needed.
        clr.w     d1
        move.b    (a1),d1
        cmp.w     saved_cell_value.l,d1
        beq.b     test_scene_grid_cell_com23_cell_passes
        move.w    d1,saved_cell_value.l
        move.b    #$1,cell_value_changed.l
        bra.b     test_scene_grid_cell_com23_cell_passes

test_scene_grid_cell_com23_end:
        ifne    test_scene_grid_cell_com23_end-test_scene_grid_cell_com23-$9c
        fail    "test_scene_grid_cell_com23 size changed"
        endif
