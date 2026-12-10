; Refresh the negative scene column for COM_23.
; COM_23.P [0x4450,0x448C); 60 bytes in 2 game images.
; Use the current scene-grid coordinates, update the scroll state and
; call the existing row or column helpers. The matched record scene-scroll
; routine calls this path. Grid and helper bounds remain unproven.

        org     $00ff4450

scene_cell_x                   equ     $00ffc2f0
scene_cell_y                   equ     $00ffc2f2
scroll_state_x                 equ     $00ffc31c
scroll_state_y                 equ     $00ffc31e
published_scroll_x             equ     $00ffc320
published_scroll_y             equ     $00ffc322
locate_scene_grid_cell         equ     $00ff46d2
prepare_scene_column           equ     $00ff44d4
update_scene_scroll            equ     $00ff41cc
publish_scene_column           equ     $00ff4560

refresh_negative_scene_column_com23:
        ; Prepare the negative scene column refresh.
        move.w    scene_cell_x.l,d0
        move.w    scene_cell_y.l,d1
        bsr.w     locate_scene_grid_cell
        bsr.w     prepare_scene_column
        move.w    scroll_state_x.l,d0
        subq.w    #$2,d0
        andi.w    #$3f,d0
        move.w    d0,scroll_state_x.l
        move.w    d0,published_scroll_x.l
        move.w    scroll_state_y.l,d1
        bsr.w     update_scene_scroll
        bsr.w     publish_scene_column
        rts

refresh_negative_scene_column_com23_end:
        ifne    refresh_negative_scene_column_com23_end-refresh_negative_scene_column_com23-$3c
        fail    "refresh_negative_scene_column_com23 size changed"
        endif
