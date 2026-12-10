; Scan the record search-grid area for COM_23.
; COM_23.P [0xA7B6,0xA808); 82 bytes in 2 game images.
; Use the cursor and dimensions from the matched COM_23 record-grid
; area setup. Visit the grid rectangle and call existing cell helpers.
; Grid bounds and helper effects remain unproven.

        org     $00ffa7b6

search_grid_cursor             equ     $00ffc382
area_width                     equ     $00ffc37e
area_height                    equ     $00ffc380
grid_width                     equ     $00ffc2f4
test_search_grid_cell          equ     $00ffa808
check_search_grid_cell         equ     $00ffa828

scan_record_search_grid_area_com23:
        ; Load the grid cursor and dimensions.
        movea.l   search_grid_cursor.l,a1
        move.w    area_width.l,d4
        move.w    area_height.l,d5
        subq.w    #$1,d4
        subq.w    #$1,d5
scan_record_search_grid_area_com23_next_grid_row:
        ; Scan the next grid row.
        movem.l   a1,-(a7)
        move.w    d4,d6
scan_record_search_grid_area_com23_next_grid_cell:
        ; Test the next grid cell.
        bsr.w     test_search_grid_cell
        bcs.b     scan_record_search_grid_area_com23_advance_grid_cell
        bsr.w     check_search_grid_cell
        bcc.b     scan_record_search_grid_area_com23_finish_scan
scan_record_search_grid_area_com23_advance_grid_cell:
        addq.l    #$2,a1
        dbra      d6,scan_record_search_grid_area_com23_next_grid_cell
        movem.l   (a7)+,a1
        adda.w    grid_width.l,a1
        adda.w    grid_width.l,a1
        dbra      d5,scan_record_search_grid_area_com23_next_grid_row
        ori.w     #$1,sr
        rts
scan_record_search_grid_area_com23_finish_scan:
        movem.l   (a7)+,a1
        andi.w    #$fffe,sr
        rts

scan_record_search_grid_area_com23_end:
        ifne    scan_record_search_grid_area_com23_end-scan_record_search_grid_area_com23-$52
        fail    "scan_record_search_grid_area_com23 size changed"
        endif
