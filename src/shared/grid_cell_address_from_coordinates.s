; Find a word-grid cell from X in D0.b and Y in D1.b.
; COM_10.P [0x4E88,0x4EAC); 36 bytes in 31 overlays.
; Mask both inputs to eight bits, use the word width at $21ABA2 and return
; the cell address through A1 from the grid pointer at $FFCFB4. D0, D1,
; D2.w and condition codes change. Coordinate and grid bounds are unproven.

        org     $00ff4e88

grid_width              equ     $0021aba2
grid_pointer            equ     $00ffcfb4

grid_cell_address_from_coordinates:
        andi.l  #$000000ff,d0
        andi.l  #$000000ff,d1
        move.w  grid_width.l,d2
        lsl.w   #1,d2
        mulu.w  d2,d1
        lsl.w   #1,d0
        add.l   d1,d0
        movea.l grid_pointer.l,a1
        adda.l  d0,a1
        rts

grid_cell_address_from_coordinates_end:
        ifne    grid_cell_address_from_coordinates_end-grid_cell_address_from_coordinates-$24
        fail    "coordinate grid address size changed"
        endif
