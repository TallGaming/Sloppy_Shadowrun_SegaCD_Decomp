; Test a record search-grid value for COM_23.
; COM_23.P [0x9F74,0x9FB6); 66 bytes in 2 game images.
; Use record coordinates +$75 and +$76 to locate a search-grid word.
; Compare its low byte with the shared grid limit and return the carry
; result. Matched grid routines use the same record and grid state.

        org     $00ff9f74

grid_width                     equ     $00ffc2f4
search_grid_base               equ     $00ffc74c
grid_cell_limit                equ     $00ffc378

test_record_search_grid_value_com23:
        ; Locate and test the record search-grid value.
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
        beq.b     test_record_search_grid_value_com23_reject_grid_value
        move.w    grid_cell_limit.l,d1
        addq.w    #$1,d1
        cmp.w     d0,d1
        bcs.b     test_record_search_grid_value_com23_reject_grid_value
        andi.w    #$fffe,sr
        rts
test_record_search_grid_value_com23_reject_grid_value:
        ; Report a rejected grid value.
        ori.w     #$1,sr
        rts

test_record_search_grid_value_com23_end:
        ifne    test_record_search_grid_value_com23_end-test_record_search_grid_value_com23-$42
        fail    "test_record_search_grid_value_com23 size changed"
        endif
