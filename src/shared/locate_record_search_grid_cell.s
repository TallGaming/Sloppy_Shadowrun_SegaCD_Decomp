; Locate the record cell in the search grid.
; COM_42.P [0x637A,0x639E); 36 bytes in 6 game images.
; Use record coordinate bytes +$75/+$76 and the grid width to locate
; the corresponding word at $22C000. Matched record-grid routines use
; the same coordinates and search grid. Bounds remain unproven.

        org     $00ff637a

grid_width                     equ     $00ffc3f4
search_grid_base               equ     $0022c000

locate_record_search_grid_cell:
        ; Calculate the record search-grid cell address.
        clr.w     d0
        move.b    $76(a0),d0
        move.w    grid_width.l,d1
        lsl.w     #$1,d1
        mulu.w    d1,d0
        clr.l     d1
        move.b    $75(a0),d1
        lsl.w     #$1,d1
        add.l     d1,d0
        lea.l     search_grid_base.l,a1
        adda.l    d0,a1
        rts

locate_record_search_grid_cell_end:
        ifne    locate_record_search_grid_cell_end-locate_record_search_grid_cell-$24
        fail    "locate_record_search_grid_cell size changed"
        endif
