; Refresh the positive scene row for COM_23.
; COM_23.P [0x4408,0x4450); 72 bytes in 2 game images.
; Use the current scene-grid coordinates, update the scroll state and
; call the existing row or column helpers. The matched record scene-scroll
; routine calls this path. Grid and helper bounds remain unproven.

        org     $00ff4408

scene_cell_x                   equ     $00ffc2f0
scene_cell_y                   equ     $00ffc2f2
scroll_state_x                 equ     $00ffc31c
scroll_state_y                 equ     $00ffc31e
published_scroll_x             equ     $00ffc320
published_scroll_y             equ     $00ffc322
locate_scene_grid_cell         equ     $00ff46d2
prepare_scene_row              equ     $00ff45da
update_scene_scroll            equ     $00ff41cc
publish_scene_row              equ     $00ff465a

refresh_positive_scene_row_com23:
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

refresh_positive_scene_row_com23_end:
        ifne    refresh_positive_scene_row_com23_end-refresh_positive_scene_row_com23-$48
        fail    "refresh_positive_scene_row_com23 size changed"
        endif
