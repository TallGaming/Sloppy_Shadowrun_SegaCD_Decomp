; Select a nearer record grid cell.
; COM_42.P [0x5D18,0x5D4E); 54 bytes in 6 overlays.
; A4 points to a record with X/Y at +$75/+$76. D2/D3 give a candidate
; cell and D6 holds the current best Manhattan distance. When the new
; distance is smaller, update D6 and publish D2/D3 at $FFC4E6/$FFC4E7.
; The matched record-grid range propagation calls this routine. Bounds
; are unproven.

        org     $00ff5d18

target_x                       equ     $00ffc4e6
target_y                       equ     $00ffc4e7

select_nearest_record_grid_cell:
        ; Calculate the absolute X and Y differences.
        movem.l   d0-d1,-(a7)
        clr.w     d0
        clr.w     d1
        move.b    $75(a4),d0
        move.b    $76(a4),d1
        sub.w     d2,d0
        bpl.b     select_nearest_record_grid_cell_absolute_y_difference
        neg.w     d0
select_nearest_record_grid_cell_absolute_y_difference:
        sub.w     d3,d1
        bpl.b     select_nearest_record_grid_cell_compare_distance
        neg.w     d1
select_nearest_record_grid_cell_compare_distance:
        ; Keep the candidate if its distance is smaller.
        add.w     d1,d0
        cmp.w     d6,d0
        bcc.b     select_nearest_record_grid_cell_return
        move.w    d0,d6
        move.b    d2,target_x.l
        move.b    d3,target_y.l
select_nearest_record_grid_cell_return:
        movem.l   (a7)+,d0-d1
        rts

select_nearest_record_grid_cell_end:
        ifne    select_nearest_record_grid_cell_end-select_nearest_record_grid_cell-$36
        fail    "select_nearest_record_grid_cell size changed"
        endif
