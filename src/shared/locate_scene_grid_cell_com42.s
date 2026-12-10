; Locate a cell in the scene grid.
; COM_42.P [0x4C32,0x4C50); 30 bytes in 6 game images.
; Use D0, D1 and the matched scene-grid width to calculate the word
; address in the grid at $224000. Coordinate and grid bounds remain
; unproven.

        org     $00ff4c32

grid_width                     equ     $00ffc3f4
scene_grid_base                equ     $00224000

locate_scene_grid_cell_com42:
        ; Calculate the scene-grid cell address.
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        mulu.w    d2,d1
        lsl.w     #$1,d0
        andi.l    #$ffff,d0
        add.l     d1,d0
        lea.l     scene_grid_base.l,a1
        adda.l    d0,a1
        rts

locate_scene_grid_cell_com42_end:
        ifne    locate_scene_grid_cell_com42_end-locate_scene_grid_cell_com42-$1e
        fail    "locate_scene_grid_cell_com42 size changed"
        endif
