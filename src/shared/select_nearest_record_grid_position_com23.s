; Select the nearest record-grid position for COM_23.
; COM_23.P [0x58A6,0x58DC); 54 bytes in 2 game images.
; Compare record coordinates at A4+$75/+$76 with the supplied grid
; position. When the distance is below D6, update D6 and the saved
; coordinate bytes. A matched record-grid range routine calls here.

        org     $00ff58a6

saved_grid_x                   equ     $00ffc3e6
saved_grid_y                   equ     $00ffc3e7

select_nearest_record_grid_position_com23:
        ; Calculate the record-grid distance.
        movem.l   d0-d1,-(a7)
        clr.w     d0
        clr.w     d1
        move.b    $75(a4),d0
        move.b    $76(a4),d1
        sub.w     d2,d0
        bpl.b     select_nearest_record_grid_position_com23_x_delta_ready
        neg.w     d0
select_nearest_record_grid_position_com23_x_delta_ready:
        sub.w     d3,d1
        bpl.b     select_nearest_record_grid_position_com23_y_delta_ready
        neg.w     d1
select_nearest_record_grid_position_com23_y_delta_ready:
        ; Compare the distance with the current best.
        add.w     d1,d0
        cmp.w     d6,d0
        bcc.b     select_nearest_record_grid_position_com23_done
        move.w    d0,d6
        move.b    d2,saved_grid_x.l
        move.b    d3,saved_grid_y.l
select_nearest_record_grid_position_com23_done:
        movem.l   (a7)+,d0-d1
        rts

select_nearest_record_grid_position_com23_end:
        ifne    select_nearest_record_grid_position_com23_end-select_nearest_record_grid_position_com23-$36
        fail    "select_nearest_record_grid_position_com23 size changed"
        endif
