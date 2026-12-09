; Prepare clipped grid cursors for COM_23 and COM_24.
; COM_23.P [0x58DC,0x598C); 176 bytes in 2 overlays.
; A1 points to a record with X/Y at +$75/+$76; $FFC378 is a radius.
; Publish the clipped origin, width, height and corresponding cursors
; into the paired grids. The COM_42 equivalent is already matched.
; Record and grid bounds remain unproven.

        org     $00ff58dc

grid_width                     equ     $00ffc2f4
grid_height                    equ     $00ffc2f6
search_radius                  equ     $00ffc378
area_left                      equ     $00ffc37a
area_top                       equ     $00ffc37c
area_width                     equ     $00ffc37e
area_height                    equ     $00ffc380
search_grid_cursor             equ     $00ffc382
scene_grid_cursor              equ     $00ffc386
scene_grid                     equ     $00ffc748
search_grid                    equ     $00ffc74c

prepare_record_grid_search_area_com23:
        ; Clamp the left and top edges to zero.
        move.w    search_radius.l,d1
        move.w    d1,d4
        move.w    d1,d5
        clr.w     d2
        move.b    $75(a1),d2
        sub.w     d1,d2
        bpl.b     prepare_record_grid_search_area_com23_clamp_top
        clr.w     d2
        clr.w     d4
        move.b    $75(a1),d4
prepare_record_grid_search_area_com23_clamp_top:
        clr.w     d3
        move.b    $76(a1),d3
        sub.w     d1,d3
        bpl.b     prepare_record_grid_search_area_com23_publish_origin
        clr.w     d3
        clr.w     d5
        move.b    $76(a1),d5
prepare_record_grid_search_area_com23_publish_origin:
        ; Publish the origin and corresponding paired grid cursors.
        move.w    d2,area_left.l
        move.w    d3,area_top.l
        lsl.w     #$1,d2
        lsl.w     #$1,d3
        mulu.w    grid_width.l,d3
        movea.l   search_grid.l,a2
        add.w     d2,d3
        adda.w    d3,a2
        move.l    a2,search_grid_cursor.l
        movea.l   scene_grid.l,a3
        adda.w    d3,a3
        move.l    a3,scene_grid_cursor.l
        ; Clamp the right and bottom edges to the grid.
        addq.w    #$1,d4
        clr.w     d0
        move.b    $75(a1),d0
        add.w     d1,d0
        cmp.w     grid_width.l,d0
        bcs.b     prepare_record_grid_search_area_com23_publish_width
        move.w    grid_width.l,d0
        subq.w    #$1,d0
prepare_record_grid_search_area_com23_publish_width:
        sub.b     $75(a1),d0
        add.w     d0,d4
        move.w    d4,area_width.l
        addq.w    #$1,d5
        clr.w     d0
        move.b    $76(a1),d0
        add.w     d1,d0
        cmp.w     grid_height.l,d0
        bcs.b     prepare_record_grid_search_area_com23_publish_height
        move.w    grid_height.l,d0
        subq.w    #$1,d0
prepare_record_grid_search_area_com23_publish_height:
        ; Publish the clipped height.
        sub.b     $76(a1),d0
        add.w     d0,d5
        move.w    d5,area_height.l
        rts

prepare_record_grid_search_area_com23_end:
        ifne    prepare_record_grid_search_area_com23_end-prepare_record_grid_search_area_com23-$b0
        fail    "prepare_record_grid_search_area_com23 size changed"
        endif
