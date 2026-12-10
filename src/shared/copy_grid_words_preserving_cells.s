; Copy a grid of words while preserving selected destination cells.
; SRUN_A.P [0x3016,0x3054); 62 bytes in 34 game images.
; A1 supplies source words; A2 addresses the destination. D4 and D5 are
; DBRA counts. A source word of $FFFF ends the copy. Bounds are unproven.

        org     $00ff3016

grid_row_words         equ     $0021aba2

copy_grid_words_preserving_cells:
        move.w  grid_row_words.l,d7
        lsl.w   #1,d7
.row:
        move.w  d4,d6
        movem.l a2,-(a7)
.cell:
        move.w  (a1)+,d0
        cmpi.w  #$ffff,d0
        beq.b   .sentinel
        ; Preserve cells whose first byte is in the range $20 to $7F.
        cmpi.b  #$20,(a2)
        bcs.b   .write_cell
        cmpi.b  #$80,(a2)
        bcc.b   .write_cell
        addq.l  #2,a2
        bra.b   .next_cell
.write_cell:
        move.w  d0,(a2)+
.next_cell:
        dbra    d6,.cell
        movem.l (a7)+,a2
        adda.w  d7,a2
        dbra    d5,.row
        rts
.sentinel:
        movem.l (a7)+,a2
        rts

copy_grid_words_preserving_cells_end:
        ifne    copy_grid_words_preserving_cells_end-copy_grid_words_preserving_cells-$3e
        fail    "copy_grid_words_preserving_cells size changed"
        endif
