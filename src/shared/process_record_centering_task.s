; Center a record over two axes and clear the centering flag.
; COM_10.P [0x4CF6,0x4D58); 98 bytes in 31 overlays.
; The existing centering setup supplies the two destination coordinates.
; Helper +0x4D58 and the coordinate bounds remain outside this unit.

        org     $00ff4cf6

target_column                   equ $0021abae
current_column                  equ $0021ab9e
target_row                      equ $0021abb0
current_row                     equ $0021aba0
centering_active                equ $0021abac
advance_centering               equ $00ff4d58
end_record_task                 equ $00ff3ca8

process_record_centering_task:
        clr.l   $16(a0)
        move.w  target_column.l,d0
        sub.w   current_column.l,d0
        beq.b   .center_row
        bpl.b   .column_positive
        neg.w   d0
        move.l  #$fffe0000,$12(a0)
        bra.b   .move_column
.column_positive:
        move.l  #$20000,$12(a0)
.move_column:
        bsr.w   advance_centering
.center_row:
        clr.l   $12(a0)
        move.w  target_row.l,d0
        sub.w   current_row.l,d0
        beq.b   .finish
        bpl.b   .row_positive
        neg.w   d0
        move.l  #$fffe0000,$16(a0)
        bra.b   .move_row
.row_positive:
        move.l  #$20000,$16(a0)
.move_row:
        bsr.w   advance_centering
.finish:
        clr.w   centering_active.l
        bra.w   end_record_task
