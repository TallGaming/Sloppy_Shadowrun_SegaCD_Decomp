; Replace bits 13 and 14 of the scene-grid word in D1 with ones.
; Matched scene-row and scene-column writers call this entry.
; COM_24.P [0x5DD2,0x5DDC); 10 bytes in 7 verified copies.

        org     $00ff5dd2

set_scene_grid_cell_attributes:
        andi.w  #$9fff,d1
        ori.w   #$6000,d1
        rts

set_scene_grid_cell_attributes_end:
        ifne    set_scene_grid_cell_attributes_end-set_scene_grid_cell_attributes-$a
        fail    "set_scene_grid_cell_attributes size changed"
        endif
