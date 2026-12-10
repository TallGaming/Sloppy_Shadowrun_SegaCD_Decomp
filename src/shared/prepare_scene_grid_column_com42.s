; Prepare a scene-grid column for COM_42.
; COM_42.P [0x4A34,0x4A66); 50 bytes in 6 game images.
; Read 15 grid words at the current grid width and pass each word to
; the applicable cell helper. Matched scene-scroll routines call this
; path. Grid and output-buffer bounds remain unproven.

        org     $00ff4a34

scene_cell_output              equ     $0023e700
scene_tile_data                equ     $00228000
grid_width                     equ     $00ffc3f4
prepare_negative_grid_cell     equ     $00ff4a86
prepare_nonnegative_grid_cell  equ     $00ff4a66

prepare_scene_grid_column_com42:
        ; Prepare the scene-column buffers.
        lea.l     scene_cell_output.l,a2
        lea.l     scene_tile_data.l,a3
        move.w    #$e,d6
        clr.l     d4
        move.w    grid_width.l,d4
        lsl.w     #$1,d4
prepare_scene_grid_column_com42_next_grid_cell:
        ; Process the next grid cell.
        move.w    (a1),d0
        bpl.b     prepare_scene_grid_column_com42_nonnegative_cell
        bsr.w     prepare_negative_grid_cell
        bra.b     prepare_scene_grid_column_com42_advance_grid_cell
prepare_scene_grid_column_com42_nonnegative_cell:
        bsr.w     prepare_nonnegative_grid_cell
prepare_scene_grid_column_com42_advance_grid_cell:
        ; Advance to the next output and grid cell.
        adda.l    d4,a1
        addq.l    #$4,a2
        dbra      d6,prepare_scene_grid_column_com42_next_grid_cell
        rts

prepare_scene_grid_column_com42_end:
        ifne    prepare_scene_grid_column_com42_end-prepare_scene_grid_column_com42-$32
        fail    "prepare_scene_grid_column_com42 size changed"
        endif
