; Refresh the positive scene row for COM_42.
; COM_42.P [0x4968,0x49B0); 72 bytes in 6 game images.
; Use the current scene-grid coordinates, update the scroll state and
; call the existing row or column helpers. The instruction structure
; matches the corresponding COM_23 record scene-scroll path. Grid and
; helper bounds remain unproven.

        org     $00ff4968

scene_cell_x                   equ     $00ffc3f0
scene_cell_y                   equ     $00ffc3f2
scroll_state_x                 equ     $00ffc41c
scroll_state_y                 equ     $00ffc41e
published_scroll_x             equ     $00ffc420
published_scroll_y             equ     $00ffc422
locate_scene_grid_cell         equ     $00ff4c32
prepare_scene_row              equ     $00ff4b3a
update_scene_scroll            equ     $00ff472c
publish_scene_row              equ     $00ff4bba

refresh_positive_scene_row_com42:
        ; Prepare the positive scene row refresh.
        move.w    scene_cell_x.l,d0
        move.w    scene_cell_y.l,d1
        addi.w    #$e,d1
        bsr.w     locate_scene_grid_cell
        bsr.w     prepare_scene_row
        move.w    scroll_state_y.l,d1
        addq.w    #$2,d1
        andi.w    #$1f,d1
        move.w    d1,scroll_state_y.l
        addi.w    #$1c,d1
        andi.w    #$1f,d1
        move.w    d1,published_scroll_y.l
        move.w    scroll_state_x.l,d0
        bsr.w     update_scene_scroll
        bsr.w     publish_scene_row
        rts

refresh_positive_scene_row_com42_end:
        ifne    refresh_positive_scene_row_com42_end-refresh_positive_scene_row_com42-$48
        fail    "refresh_positive_scene_row_com42 size changed"
        endif
