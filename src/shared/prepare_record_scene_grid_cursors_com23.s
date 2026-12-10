; Prepare record scene-grid cursors for COM_23.
; COM_23.P [0x5862,0x58A6); 68 bytes in 2 game images.
; Use record coordinates +$75/+$76, the current grid width and the
; scene and search-grid bases to prepare the grid cursors. Matched
; COM_23 grid routines use the same state. Bounds remain unproven.

        org     $00ff5862

grid_cell_limit                equ     $00ffc378
grid_width                     equ     $00ffc2f4
scene_grid_base                equ     $00ffc748
search_grid_base               equ     $00ffc74c

prepare_record_scene_grid_cursors_com23:
        ; Calculate the record scene-grid cursors.
        move.w    grid_cell_limit.l,d1
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        lsl.w     #$1,d2
        lsl.w     #$1,d3
        mulu.w    grid_width.l,d3
        add.w     d3,d2
        movea.l   search_grid_base.l,a2
        adda.w    d2,a2
        movea.l   scene_grid_base.l,a3
        adda.w    d2,a3
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        move.w    grid_width.l,d4
        lsl.w     #$1,d4
        rts

prepare_record_scene_grid_cursors_com23_end:
        ifne    prepare_record_scene_grid_cursors_com23_end-prepare_record_scene_grid_cursors_com23-$44
        fail    "prepare_record_scene_grid_cursors_com23 size changed"
        endif
