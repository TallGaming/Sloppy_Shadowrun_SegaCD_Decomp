; Set up scene-grid pointers and bounds for the COM30 overlay family.
; COM_30.P [0x2148,0x229E); 342 bytes in 2 overlays.
; The matched scene descriptor loader calls this entry in each copy.
; It selects two grid pointers, loads six header words, initializes
; bounds and scroll state, then calls the preserved scene renderer.
; The renderer and all scene data remain outside this source.
; Grid, table and record bounds are not established.

        org     $00ff2148

scene_grid_index               equ     $00ffc012
search_grid_table              equ     $0022c000
scene_grid_table               equ     $00224000
search_grid_pointer            equ     $00ffcfb4
scene_grid_pointer             equ     $00ffcfb0
grid_width                     equ     $0021aba2
grid_height                    equ     $0021aba4
header_left                    equ     $0021ad9e
header_top                     equ     $0021ada2
header_right                   equ     $0021ada0
header_bottom                  equ     $0021ada4
scaled_left                    equ     $0021ad96
scaled_top                     equ     $0021ad9a
scaled_right                   equ     $0021ad98
scaled_bottom                  equ     $0021ad9c
view_state_a                   equ     $0021abaa
centering_active               equ     $0021abac
view_state_b                   equ     $0021abd0
view_state_c                   equ     $0021abd2
scene_flags_a                  equ     $00ffc3eb
scene_flags_b                  equ     $00ffc3e0
scene_state                    equ     $00ffc44a
origin_x                       equ     $0021ab9e
origin_y                       equ     $0021aba0
view_position_x                equ     $0021aba6
scroll_x                       equ     $00ffc49e
scroll_y                       equ     $00ffc44e
view_position_y                equ     $0021aba8
tile_position_x                equ     $0021abc8
tile_position_y                equ     $0021abca
session_mode                   equ     $00ffbd22
session_flag                   equ     $00ffbd08
previous_scroll_x              equ     $00ffc49c
previous_scroll_y              equ     $00ffc44c
preserved_scene_renderer       equ     $00ffa62c
publish_scene_display          equ     $00ff2f94

setup_scene_grid_com30:
        ; Select and publish the scene and search grid pointers.
        move.w    scene_grid_index.l,d0
        lsl.w     #$1,d0
        lea.l     search_grid_table.l,a1
        clr.l     d1
        move.w    (a1,d0.w),d1
        addi.l    #$22c000,d1
        addq.l    #$4,d1
        move.l    d1,search_grid_pointer.l
        lea.l     scene_grid_table.l,a1
        clr.l     d1
        move.w    (a1,d0.w),d1
        addi.l    #$224010,d1
        move.l    d1,scene_grid_pointer.l
        subi.l    #$10,d1
        movea.l   d1,a1
        ; Read the grid header and derive the scaled view bounds.
        move.w    (a1)+,grid_width.l
        move.w    (a1)+,grid_height.l
        move.w    (a1)+,header_left.l
        move.w    (a1)+,header_top.l
        move.w    (a1)+,header_right.l
        move.w    (a1)+,header_bottom.l
        move.w    header_left.l,d0
        lsl.w     #$4,d0
        move.w    d0,scaled_left.l
        move.w    header_top.l,d0
        lsl.w     #$4,d0
        move.w    d0,scaled_top.l
        move.w    header_right.l,d0
        subi.w    #$14,d0
        lsl.w     #$4,d0
        move.w    d0,scaled_right.l
        move.w    header_bottom.l,d0
        subi.w    #$e,d0
        lsl.w     #$4,d0
        move.w    d0,scaled_bottom.l
        ; Clear view state and publish scroll positions.
        clr.w     view_state_a.l
        clr.w     centering_active.l
        clr.w     view_state_b.l
        clr.w     view_state_c.l
        andi.b    #$fc,scene_flags_a.l
        andi.b    #$ef,scene_flags_b.l
        clr.w     scene_state.l
        move.w    origin_x.l,d0
        lsl.w     #$4,d0
        move.w    d0,view_position_x.l
        neg.w     d0
        move.w    d0,scroll_x.l
        move.w    origin_y.l,d0
        lsl.w     #$4,d0
        move.w    d0,scroll_y.l
        move.w    d0,view_position_y.l
        move.w    origin_x.l,d0
        lsl.w     #$1,d0
        andi.w    #$3f,d0
        move.w    d0,tile_position_x.l
        move.w    origin_y.l,d0
        lsl.w     #$1,d0
        andi.w    #$1f,d0
        move.w    d0,tile_position_y.l
        cmpi.w    #$4,session_mode.l
        bne.b     setup_scene_grid_com30_finish_setup
        tst.w     session_flag.l
        bne.b     setup_scene_grid_com30_finish_setup
        move.w    scroll_x.l,previous_scroll_x.l
        move.w    scroll_y.l,previous_scroll_y.l
setup_scene_grid_com30_finish_setup:
        ; Call the preserved renderer, then publish the scene display.
        jsr       preserved_scene_renderer.l
        move.w    #$8b00,d0
        bra.w     publish_scene_display

setup_scene_grid_com30_end:
        ifne    setup_scene_grid_com30_end-setup_scene_grid_com30-$156
        fail    "setup_scene_grid_com30 size changed"
        endif
