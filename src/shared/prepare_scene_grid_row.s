; Prepare a scene-grid row.
; COM_23.P [0x45DA,0x4600); 38 bytes in 8 game images.
; Read 21 consecutive grid words and pass each word to the applicable
; cell helper. Matched scene-scroll routines call this path. Grid and
; output-buffer bounds remain unproven.

        org     $00ff45da

scene_cell_output              equ     $0023e700
scene_tile_data                equ     $00228000
prepare_negative_grid_cell     equ     $00ff4620
prepare_nonnegative_grid_cell  equ     $00ff4600

prepare_scene_grid_row:
        ; Prepare the scene-row buffers.
        lea.l     scene_cell_output.l,a2
        lea.l     scene_tile_data.l,a3
        move.w    #$14,d6
prepare_scene_grid_row_next_grid_cell:
        ; Process the next grid cell.
        move.w    (a1)+,d0
        bpl.b     prepare_scene_grid_row_nonnegative_cell
        bsr.w     prepare_negative_grid_cell
        bra.b     prepare_scene_grid_row_advance_grid_cell
prepare_scene_grid_row_nonnegative_cell:
        bsr.w     prepare_nonnegative_grid_cell
prepare_scene_grid_row_advance_grid_cell:
        ; Advance to the next output cell.
        addq.l    #$4,a2
        dbra      d6,prepare_scene_grid_row_next_grid_cell
        rts

prepare_scene_grid_row_end:
        ifne    prepare_scene_grid_row_end-prepare_scene_grid_row-$26
        fail    "prepare_scene_grid_row size changed"
        endif
