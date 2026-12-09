; Prepare a record grid path for COM_23 and COM_24.
; COM_23.P [0x5688,0x5778); 240 bytes in 2 overlays.
; A1 points to a record with grid X/Y at +$75/+$76. The target bytes
; select a direction order, followed by its opposite directions. The
; paired COM_42 routine is already matched. Pass the clipped area, grid
; cursor and path buffer to the search routine. Bounds remain unproven.

        org     $00ff5688

grid_width                     equ     $00ffc2f4
area_left                      equ     $00ffc37a
area_top                       equ     $00ffc37c
area_width                     equ     $00ffc37e
area_height                    equ     $00ffc380
target_x                       equ     $00ffc3e6
target_y                       equ     $00ffc3e7
direction_order                equ     $00ffc3e8
path_buffer                    equ     $00ffc3ee
search_grid                    equ     $00ffc74c
search_record_grid_path_com23  equ     $00ff5778

prepare_record_grid_path_com23:
        ; Compute the cell address and compare the record to the target.
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        lsl.w     #$1,d2
        lsl.w     #$1,d3
        mulu.w    grid_width.l,d3
        add.w     d3,d2
        movea.l   search_grid.l,a2
        adda.w    d2,a2
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        lea.l     direction_order.l,a3
        move.b    target_x.l,d0
        move.b    target_y.l,d1
        sub.b     d2,d0
        bpl.b     prepare_record_grid_path_com23_absolute_y_difference
        neg.b     d0
prepare_record_grid_path_com23_absolute_y_difference:
        sub.b     d3,d1
        bpl.b     prepare_record_grid_path_com23_choose_axis
        neg.b     d1
prepare_record_grid_path_com23_choose_axis:
        ; Choose the axis order from the absolute coordinate differences.
        tst.b     d0
        beq.b     prepare_record_grid_path_com23_vertical_first
        tst.b     d1
        beq.b     prepare_record_grid_path_com23_horizontal_first
        cmp.b     d1,d0
        bcs.b     prepare_record_grid_path_com23_horizontal_first
prepare_record_grid_path_com23_vertical_first:
        move.b    #$1,d4
        cmp.b     target_y.l,d3
        bcs.b     prepare_record_grid_path_com23_store_vertical
        move.b    #$3,d4
prepare_record_grid_path_com23_store_vertical:
        move.b    d4,(a3)+
        clr.b     d4
        cmp.b     target_x.l,d2
        bcs.b     prepare_record_grid_path_com23_store_horizontal
        move.b    #$2,d4
prepare_record_grid_path_com23_store_horizontal:
        move.b    d4,(a3)+
        bra.b     prepare_record_grid_path_com23_finish_order
prepare_record_grid_path_com23_horizontal_first:
        clr.b     d4
        cmp.b     target_x.l,d2
        bcs.b     prepare_record_grid_path_com23_store_first_horizontal
        move.b    #$2,d4
prepare_record_grid_path_com23_store_first_horizontal:
        move.b    d4,(a3)+
        move.b    #$1,d4
        cmp.b     target_y.l,d3
        bcs.b     prepare_record_grid_path_com23_store_second_vertical
        move.b    #$3,d4
prepare_record_grid_path_com23_store_second_vertical:
        move.b    d4,(a3)+
prepare_record_grid_path_com23_finish_order:
        ; Append the opposite directions and initialize the search arguments.
        move.b    -$2(a3),d0
        eori.b    #$2,d0
        move.b    d0,(a3)+
        move.b    -$2(a3),d0
        eori.b    #$2,d0
        move.b    d0,(a3)+
        move.b    #$ff,(a3)
        lea.l     direction_order.l,a4
        move.w    grid_width.l,d4
        lsl.w     #$1,d4
        lea.l     path_buffer.l,a3
        clr.w     d1
        move.w    area_left.l,d6
        add.w     area_width.l,d6
        subq.w    #$1,d6
        move.w    area_top.l,d7
        add.w     area_height.l,d7
        subq.w    #$1,d7
        ; Search the area and terminate the returned path.
        bsr.w     search_record_grid_path_com23
        move.w    #$ffff,(a3)
        rts

prepare_record_grid_path_com23_end:
        ifne    prepare_record_grid_path_com23_end-prepare_record_grid_path_com23-$f0
        fail    "prepare_record_grid_path_com23 size changed"
        endif
