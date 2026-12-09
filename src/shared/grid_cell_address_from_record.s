; Find the word-grid cell for the record in A0.
; COM_10.P [0x9ED8,0x9EFC); 36 bytes in 31 overlays.
; Record bytes +$42 and +$43 give X and Y. Return the cell address in A1
; from the grid width at $21ABA2 and pointer at $FFCFB4. D0, D1 and
; condition codes change. Record, coordinate and grid bounds are unproven.

        org     $00ff9ed8

grid_width              equ     $0021aba2
grid_pointer            equ     $00ffcfb4

grid_cell_address_from_record:
        clr.w   d0
        move.b  $43(a0),d0
        move.w  grid_width.l,d1
        lsl.w   #1,d1
        mulu.w  d1,d0
        clr.l   d1
        move.b  $42(a0),d1
        lsl.w   #1,d1
        add.l   d1,d0
        movea.l grid_pointer.l,a1
        adda.l  d0,a1
        rts

grid_cell_address_from_record_end:
        ifne    grid_cell_address_from_record_end-grid_cell_address_from_record-$24
        fail    "record grid address size changed"
        endif
