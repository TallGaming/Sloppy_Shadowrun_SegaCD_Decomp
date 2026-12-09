; Shadowrun Sega CD -- apply masks to corresponding grid rectangles
;
; COM_10.P [0x4BE2,0x4C60), 126 bytes, in 31 COM overlays.
; D2.W and D3.W are the masks. $FFCE0E is the current grid-cell pointer;
; $FFCFB0/$FFCFB4 are the two grid bases. $FFCE06/$FFCE08 give the rectangle
; width/height in words and rows. $21ABA2 is the full grid width in words.
; The first pass ANDs D2 into the corresponding cells of the second grid;
; the second ANDs D3 into the original grid. Each row advances by twice the
; grid width. Callers must supply valid nonzero dimensions and grid pointers.
; D0, D4-D6, A2 and condition codes change; D2 and D3 are preserved.

        org     $00ff4be2

grid_cursor             equ     $00ffce0e
rectangle_width         equ     $00ffce06
rectangle_height        equ     $00ffce08
first_grid_base         equ     $00ffcfb0
second_grid_base        equ     $00ffcfb4
grid_width              equ     $0021aba2

mask_grid_rectangles:
        movea.l grid_cursor.l,a2
        suba.l  first_grid_base.l,a2
        adda.l  second_grid_base.l,a2
        move.w  rectangle_width.l,d4
        move.w  rectangle_height.l,d5
        subq.w  #1,d4
        subq.w  #1,d5
.second_grid_row:
        movem.l a2,-(a7)
        move.w  d4,d6
.second_grid_cell:
        move.w  (a2),d0
        and.w   d2,d0
        move.w  d0,(a2)+
        dbra    d6,.second_grid_cell
        movem.l (a7)+,a2
        adda.w  grid_width.l,a2
        adda.w  grid_width.l,a2
        dbra    d5,.second_grid_row

        ; Apply the other mask to the original grid at the same offsets.
        movea.l grid_cursor.l,a2
        move.w  rectangle_width.l,d4
        move.w  rectangle_height.l,d5
        subq.w  #1,d4
        subq.w  #1,d5
.first_grid_row:
        movem.l a2,-(a7)
        move.w  d4,d6
.first_grid_cell:
        and.w   d3,(a2)+
        dbra    d6,.first_grid_cell
        movem.l (a7)+,a2
        adda.w  grid_width.l,a2
        adda.w  grid_width.l,a2
        dbra    d5,.first_grid_row
        rts

mask_grid_rectangles_end:
        ifne    mask_grid_rectangles_end-mask_grid_rectangles-$7e
        fail    "grid rectangle mask size changed"
        endif
