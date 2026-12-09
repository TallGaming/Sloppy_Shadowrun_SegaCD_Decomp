; Prepare a clipped pair of grid cursors around a record.
; COM_42.P [0x5D4E,0x5DFE); 176 bytes in 6 overlays.
; A1 points to a record with X/Y at +$75/+$76; $FFC478 is a radius.
; Publish the clipped origin, width and height and corresponding cursors
; into the grids at $22C000 and $224000. The caller at +$59C6 uses
; these outputs for the record grid search. Bounds are not established.

        org     $00ff5d4e

grid_width                   equ     $00ffc3f4
grid_height                  equ     $00ffc3f6
area_left                    equ     $00ffc47a
area_top                     equ     $00ffc47c
area_width                   equ     $00ffc47e
area_height                  equ     $00ffc480
search_grid_cursor           equ     $00ffc482
scene_grid_cursor            equ     $00ffc486
search_grid_base             equ     $0022c000
scene_grid_base              equ     $00224000
search_radius                equ     $00ffc478

prepare_record_grid_search_area:
        ; Clamp the left and top edges to zero.
        move.w    search_radius.l,d1
        move.w    d1,d4
        move.w    d1,d5
        clr.w     d2
        move.b    $75(a1),d2
        sub.w     d1,d2
        bpl.b     .clamp_top
        clr.w     d2
        clr.w     d4
        move.b    $75(a1),d4
.clamp_top:
        clr.w     d3
        move.b    $76(a1),d3
        sub.w     d1,d3
        bpl.b     .publish_origin
        clr.w     d3
        clr.w     d5
        move.b    $76(a1),d5
.publish_origin:
        ; Publish the clipped origin and derive both grid cursors.
        move.w    d2,area_left.l
        move.w    d3,area_top.l
        lsl.w     #$1,d2
        lsl.w     #$1,d3
        mulu.w    grid_width.l,d3
        lea.l     search_grid_base.l,a2
        add.w     d2,d3
        adda.w    d3,a2
        move.l    a2,search_grid_cursor.l
        lea.l     scene_grid_base.l,a3
        adda.w    d3,a3
        move.l    a3,scene_grid_cursor.l
        ; Clamp the right and bottom edges and publish dimensions.
        addq.w    #$1,d4
        clr.w     d0
        move.b    $75(a1),d0
        add.w     d1,d0
        cmp.w     grid_width.l,d0
        bcs.b     .publish_width
        move.w    grid_width.l,d0
        subq.w    #$1,d0
.publish_width:
        sub.b     $75(a1),d0
        add.w     d0,d4
        move.w    d4,area_width.l
        addq.w    #$1,d5
        clr.w     d0
        move.b    $76(a1),d0
        add.w     d1,d0
        cmp.w     grid_height.l,d0
        bcs.b     .publish_height
        move.w    grid_height.l,d0
        subq.w    #$1,d0
.publish_height:
        sub.b     $76(a1),d0
        add.w     d0,d5
        move.w    d5,area_height.l
        rts

prepare_record_grid_search_area_end:
        ifne    prepare_record_grid_search_area_end-prepare_record_grid_search_area-$b0
        fail    "prepare_record_grid_search_area size changed"
        endif
