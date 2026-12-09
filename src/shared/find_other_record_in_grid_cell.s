; Find another record identifier in the current grid cell.
; COM_42.P [0xABDA,0xAC30); 86 bytes in 6 overlays.
; Use record A0+$75/+$76 and the width at $FFC3F4 to index the grid
; at $22C000. A nonzero cell with high byte in 1..$7F identifies a
; candidate; mask it to six bits and compare it with $FFC4BE. Store a
; different value at $FFC4C4 and clear carry; otherwise set carry.
; Grid bounds and record identifier meanings are not established.

        org     $00ffabda

grid_width                     equ     $00ffc3f4
search_grid_base               equ     $0022c000
current_record_id              equ     $00ffc4be
other_record_id                equ     $00ffc4c4

find_other_record_in_grid_cell:
        ; Locate the current record cell in the search grid.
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
        ; Validate the cell identifier and compare it with the current record.
        move.w    (a1),d0
        andi.w    #$ff,d0
        beq.b     find_other_record_in_grid_cell_no_other_record
        move.w    (a1),d0
        lsr.w     #$8,d0
        tst.w     d0
        beq.b     find_other_record_in_grid_cell_no_other_record
        cmpi.w    #$80,d0
        bcc.b     find_other_record_in_grid_cell_no_other_record
        andi.w    #$3f,d0
        cmp.w     current_record_id.l,d0
        beq.b     find_other_record_in_grid_cell_no_other_record
        move.w    d0,other_record_id.l
        andi.w    #$fffe,sr
        rts
find_other_record_in_grid_cell_no_other_record:
        ; Return carry set when no other identifier qualifies.
        ori.w     #$1,sr
        rts

find_other_record_in_grid_cell_end:
        ifne    find_other_record_in_grid_cell_end-find_other_record_in_grid_cell-$56
        fail    "find_other_record_in_grid_cell size changed"
        endif
