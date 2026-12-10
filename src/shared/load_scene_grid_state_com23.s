; Load table-driven scene-grid state for COM_23.
; COM_23.P [0x925E,0x92BA); 92 bytes in 2 game images.
; Read the indexed overlay table into shared state, including the grid
; limit used by matched scene-grid routines. Table and index bounds
; remain unproven.

        org     $00ff925e

scene_state_table              equ     $00ff8ba2
scene_state_index              equ     $00ffc622
scene_state_25                 equ     $00ffc625
scene_state_26                 equ     $00ffc626
scene_state_27                 equ     $00ffc627
scene_state_29                 equ     $00ffc629
scene_state_2b                 equ     $00ffc62b
scene_state_2d                 equ     $00ffc62d
scene_state_2f                 equ     $00ffc62f
scene_state_31                 equ     $00ffc631
scene_state_33                 equ     $00ffc633
grid_cell_limit                equ     $00ffc378

load_scene_grid_state_com23:
        ; Load the selected scene-grid state.
        move.w    scene_state_index.l,d0
        lsl.w     #$3,d0
        lea.l     scene_state_table.l,a2
        move.b    (a2,d0.w),scene_state_25.l
        move.b    $1(a2,d0.w),scene_state_27.l
        move.b    $2(a2,d0.w),scene_state_29.l
        move.b    $3(a2,d0.w),scene_state_2b.l
        move.b    $4(a2,d0.w),scene_state_2d.l
        move.b    $5(a2,d0.w),scene_state_2f.l
        move.b    $6(a2,d0.w),scene_state_31.l
        move.b    $7(a2,d0.w),scene_state_33.l
        move.w    scene_state_26.l,d1
        move.w    d1,grid_cell_limit.l
        rts

load_scene_grid_state_com23_end:
        ifne    load_scene_grid_state_com23_end-load_scene_grid_state_com23-$5c
        fail    "load_scene_grid_state_com23 size changed"
        endif
