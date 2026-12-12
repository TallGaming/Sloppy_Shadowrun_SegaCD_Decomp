; COM_53.P +$473E | 3 mapped copies.
; Consume one signed axis delta per update. Clamp the view at each edge.
; Refresh the exposed row or column when the cell coordinate changes.

        org     $00ff473e

refresh_negative_row     equ     $00ff492c
refresh_positive_row     equ     $00ff4968
refresh_negative_column  equ     $00ff49b0
refresh_positive_column  equ     $00ff49ec
row_position             equ     $00ffba4e
column_position          equ     $00ffba9e
column_limit             equ     $00ffc3f0
row_limit                equ     $00ffc3f2
view_x                   equ     $00ffc3f8
view_y                   equ     $00ffc3fa
delta_x                  equ     $00ffc6f8
delta_y                  equ     $00ffc6fa
column_cell              equ     $00ffc6fc
row_cell                 equ     $00ffc6fe

apply_scene_scroll_delta:
        tst.w   delta_x.l
        bne.w   check_column
        tst.w   delta_y.l
        bne.b   check_row
        rts

check_row:
        move.w  delta_y.l,d0
        bpl.w   positive_row
        bra.w   negative_row

check_column:
        move.w  delta_x.l,d0
        bpl.w   positive_column
        bra.w   negative_column

; Keep the intervening bytes in the original image.
        ds.b    46

negative_row:
        move.w  view_y.l,d1
        beq.w   clear_delta
        add.w   d0,d1
        bpl.b   move_row_back
        move.w  view_y.l,d0
        neg.w   d0

move_row_back:
        add.w   d0,view_y.l
        move.w  view_y.l,d0
        lsr.w   #$4,d0
        cmp.w   row_limit.l,d0
        beq.b   save_negative_row
        move.w  d0,row_limit.l
        bsr.w   refresh_negative_row

save_negative_row:
        move.w  delta_y.l,d0
        add.w   d0,row_position.l
        bra.w   clear_delta

; Keep the intervening bytes in the original image.
        ds.b    18

positive_row:
        move.w  view_y.l,d1
        cmp.w   row_cell.l,d1
        beq.w   clear_delta
        add.w   d0,d1
        cmp.w   row_cell.l,d1
        bls.b   move_row_forward
        sub.w   row_cell.l,d1
        move.w  row_cell.l,d0
        sub.w   view_y.l,d0

move_row_forward:
        add.w   d0,view_y.l
        move.w  view_y.l,d0
        lsr.w   #$4,d0
        cmp.w   row_limit.l,d0
        beq.b   save_positive_row
        move.w  d0,row_limit.l
        bsr.w   refresh_positive_row

save_positive_row:
        move.w  delta_y.l,d0
        add.w   d0,row_position.l
        bra.w   clear_delta

; Keep the intervening bytes in the original image.
        ds.b    26

negative_column:
        move.w  view_x.l,d1
        beq.w   clear_delta
        add.w   d0,d1
        bpl.b   move_column_back
        move.w  view_x.l,d0
        neg.w   d0

move_column_back:
        add.w   d0,view_x.l
        move.w  view_x.l,d0
        lsr.w   #$4,d0
        cmp.w   column_limit.l,d0
        beq.b   save_negative_column
        move.w  d0,column_limit.l
        bsr.w   refresh_negative_column

save_negative_column:
        move.w  delta_x.l,d0
        neg.w   d0
        add.w   d0,column_position.l
        bra.w   clear_delta

; Keep the intervening bytes in the original image.
        ds.b    18

positive_column:
        move.w  view_x.l,d1
        cmp.w   column_cell.l,d1
        beq.w   clear_delta
        add.w   d0,d1
        cmp.w   column_cell.l,d1
        bls.b   move_column_forward
        sub.w   column_cell.l,d1
        move.w  column_cell.l,d0
        sub.w   view_x.l,d0

move_column_forward:
        add.w   d0,view_x.l
        move.w  view_x.l,d0
        lsr.w   #$4,d0
        cmp.w   column_limit.l,d0
        beq.b   save_positive_column
        move.w  d0,column_limit.l
        bsr.w   refresh_positive_column

save_positive_column:
        move.w  delta_x.l,d0
        neg.w   d0
        add.w   d0,column_position.l

clear_delta:
        clr.w   delta_x.l
        clr.w   delta_y.l
        rts
