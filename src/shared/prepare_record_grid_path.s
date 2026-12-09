; Prepare a direction order and start a record grid path search.
; COM_42.P [0x5AFA,0x5BEA); 240 bytes in 6 overlays.
; A1 points to a record with grid X/Y at +$75/+$76. The target bytes
; at $FFC4E6/$FFC4E7 select a direction order, stored at $FFC4E8.
; The existing search helper receives grid cursor, bounds and path buffer.
; The grid setup at COM_68 +$2B80 identifies the paired scene grids.
; Record, grid and path buffer bounds remain unproven.

        org     $00ff5afa

grid_width                   equ     $00ffc3f4
area_left                    equ     $00ffc47a
area_top                     equ     $00ffc47c
area_width                   equ     $00ffc47e
area_height                  equ     $00ffc480
search_grid_base             equ     $0022c000
target_x                     equ     $00ffc4e6
target_y                     equ     $00ffc4e7
direction_order              equ     $00ffc4e8
path_buffer                  equ     $00ffc4ee
search_record_grid_path      equ     $00ff5bea

prepare_record_grid_path:
        ; Compute the record cell address and compare it with the target.
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        lsl.w     #$1,d2
        lsl.w     #$1,d3
        mulu.w    grid_width.l,d3
        add.w     d3,d2
        lea.l     search_grid_base.l,a2
        adda.w    d2,a2
        clr.w     d2
        clr.w     d3
        move.b    $75(a1),d2
        move.b    $76(a1),d3
        lea.l     direction_order.l,a3
        move.b    target_x.l,d0
        move.b    target_y.l,d1
        sub.b     d2,d0
        bpl.b     .absolute_y_difference
        neg.b     d0
.absolute_y_difference:
        sub.b     d3,d1
        bpl.b     .choose_first_axis
        neg.b     d1
.choose_first_axis:
        ; Select an axis from the distance values; save both directions.
        tst.b     d0
        beq.b     .vertical_first
        tst.b     d1
        beq.b     .horizontal_first
        cmp.b     d1,d0
        bcs.b     .horizontal_first
.vertical_first:
        move.b    #$1,d4
        cmp.b     target_y.l,d3
        bcs.b     .store_first_vertical
        move.b    #$3,d4
.store_first_vertical:
        move.b    d4,(a3)+
        clr.b     d4
        cmp.b     target_x.l,d2
        bcs.b     .store_second_horizontal
        move.b    #$2,d4
.store_second_horizontal:
        move.b    d4,(a3)+
        bra.b     .finish_direction_order
.horizontal_first:
        clr.b     d4
        cmp.b     target_x.l,d2
        bcs.b     .store_first_horizontal
        move.b    #$2,d4
.store_first_horizontal:
        move.b    d4,(a3)+
        move.b    #$1,d4
        cmp.b     target_y.l,d3
        bcs.b     .store_second_vertical
        move.b    #$3,d4
.store_second_vertical:
        move.b    d4,(a3)+
.finish_direction_order:
        ; Append the opposite directions and terminate the order.
        move.b    -$2(a3),d0
        eori.b    #$2,d0
        move.b    d0,(a3)+
        move.b    -$2(a3),d0
        eori.b    #$2,d0
        move.b    d0,(a3)+
        move.b    #$ff,(a3)
        ; Pass the clipped area and path buffer to the existing search.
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
        bsr.w     search_record_grid_path
        move.w    #$ffff,(a3)
        rts

prepare_record_grid_path_end:
        ifne    prepare_record_grid_path_end-prepare_record_grid_path-$f0
        fail    "prepare_record_grid_path size changed"
        endif
