; Shadowrun Sega CD -- COM_68.P apply masks to two game-grid rectangles
;
; Canonical [0x4EF6,0x4F74), 126 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4EE6 enter this routine.
; The layout and game-record or grid data match the maintained mask_grid_rectangles path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff4ef6

grid_cursor             equ     $00ffce0e
rectangle_width         equ     $00ffce06
rectangle_height        equ     $00ffce08
first_grid_base                equ     $00ffcfb2
second_grid_base               equ     $00ffcfb6
grid_width              equ     $0021aba2

com_68_mask_grid_rectangles_4ef6:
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

com_68_mask_grid_rectangles_4ef6_end:
        ifne    com_68_mask_grid_rectangles_4ef6_end-com_68_mask_grid_rectangles_4ef6-$7e
        fail    "grid rectangle mask size changed"
        endif
