; Refresh the positive scene column for COM_42.
; COM_42.P [0x49EC,0x4A34); 72 bytes in 6 game images.
; Use the current scene-grid coordinates, update the scroll state and
; call the existing row or column helpers. The instruction structure
; matches the corresponding COM_23 record scene-scroll path. Grid and
; helper bounds remain unproven.

        org     $00ff49ec

scene_cell_x                   equ     $00ffc3f0
scene_cell_y                   equ     $00ffc3f2
scroll_state_x                 equ     $00ffc41c
scroll_state_y                 equ     $00ffc41e
published_scroll_x             equ     $00ffc420
published_scroll_y             equ     $00ffc422
locate_scene_grid_cell         equ     $00ff4c32
prepare_scene_column           equ     $00ff4a34
update_scene_scroll            equ     $00ff472c
publish_scene_column           equ     $00ff4ac0

refresh_positive_scene_column_com42:
        ; Prepare the positive scene column refresh.
        move.w    scene_cell_x.l,d0
        addi.w    #$14,d0
        move.w    scene_cell_y.l,d1
        bsr.w     locate_scene_grid_cell
        bsr.w     prepare_scene_column
        move.w    scroll_state_x.l,d0
        addq.w    #$2,d0
        andi.w    #$3f,d0
        move.w    d0,scroll_state_x.l
        addi.w    #$28,d0
        andi.w    #$3f,d0
        move.w    d0,published_scroll_x.l
        move.w    scroll_state_y.l,d1
        bsr.w     update_scene_scroll
        bsr.w     publish_scene_column
        rts

refresh_positive_scene_column_com42_end:
        ifne    refresh_positive_scene_column_com42_end-refresh_positive_scene_column_com42-$48
        fail    "refresh_positive_scene_column_com42 size changed"
        endif
