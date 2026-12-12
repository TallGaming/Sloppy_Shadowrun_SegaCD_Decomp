; COM_30.P +$2C3A | 2 mapped copies.
; Copy the record grid one row at a time. A $FFFF word ends the update.
; Restore the row pointer on either exit. Keep the skipped word intact.
; Refresh the grid before submitting command $8B00.

        org     $00ff2c3a

grid_width               equ     $0021aba2
queue_word               equ     $00ff2f94
update_grid_view         equ     $00ffa62c

write_record_grid_rows:
        move.w  grid_width.l,d7
        lsl.w   #$1,d7

begin_row:
        move.w  d4,d6
        movem.l a2,-(a7)

read_cell:
        move.w  (a1)+,d0
        cmpi.w  #$ffff,d0
        beq.b   early_end
        move.w  d0,(a2)+
        bra.b   next_cell

; Keep the intervening bytes in the original image.
        ds.b    2

next_cell:
        dbra    d6,read_cell
        movem.l (a7)+,a2
        adda.w  d7,a2
        dbra    d5,begin_row

refresh_grid:
        movem.l a1,-(a7)
        jsr     update_grid_view.l
        move.w  #$8b00,d0
        bsr.w   queue_word
        movem.l (a7)+,a1
        rts

early_end:
        movem.l (a7)+,a2
        bra.b   refresh_grid
