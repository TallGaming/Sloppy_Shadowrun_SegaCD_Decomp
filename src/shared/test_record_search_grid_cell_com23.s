; Test a record search-grid cell for COM_23.
; COM_23.P [0x5F4E,0x5F90); 66 bytes in 2 game images.
; Use record coordinates +$75/+$76 and the matched search-grid state
; to locate and test a cell. Return the original carry result. Record
; and grid bounds remain unproven.

        org     $00ff5f4e

grid_width                     equ     $00ffc2f4
search_grid_base               equ     $00ffc74c

test_record_search_grid_cell_com23:
        ; Locate and test the record search-grid cell.
        clr.w     d0
        move.b    $76(a0),d0
        move.w    grid_width.l,d1
        lsl.w     #$1,d1
        mulu.w    d1,d0
        clr.l     d1
        move.b    $75(a0),d1
        lsl.w     #$1,d1
        add.l     d1,d0
        movea.l   search_grid_base.l,a1
        adda.l    d0,a1
        move.w    (a1),d0
        andi.w    #$ff,d0
        beq.b     test_record_search_grid_cell_com23_reject_cell
        clr.w     d1
        move.b    $41(a0),d1
        addq.w    #$1,d1
        cmp.w     d0,d1
        bcs.b     test_record_search_grid_cell_com23_reject_cell
        andi.w    #$fffe,sr
        rts
test_record_search_grid_cell_com23_reject_cell:
        ; Report a rejected cell.
        ori.w     #$1,sr
        rts

test_record_search_grid_cell_com23_end:
        ifne    test_record_search_grid_cell_com23_end-test_record_search_grid_cell_com23-$42
        fail    "test_record_search_grid_cell_com23 size changed"
        endif
