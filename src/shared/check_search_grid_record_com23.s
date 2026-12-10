; Check a search-grid record for COM_23.
; COM_23.P [0xA828,0xA85E); 54 bytes in 2 game images.
; Test the current grid word and its record identity. On a match,
; publish the record ID and clear carry; otherwise set carry. The
; matched record search-grid scan calls this helper. Bounds are unproven.

        org     $00ffa828

other_record_id                equ     $00ffc3c4

check_search_grid_record_com23:
        ; Check the search-grid record identity.
        move.w    (a1),d0
        andi.w    #$ff,d0
        beq.b     check_search_grid_record_com23_reject
        move.w    (a1),d0
        lsr.w     #$8,d0
        tst.w     d0
        beq.b     check_search_grid_record_com23_reject
        cmpi.w    #$40,d0
        bcc.b     check_search_grid_record_com23_reject
        andi.w    #$3f,d0
        movea.l   $30(a0),a2
        cmp.b     $7f(a2),d0
        bne.b     check_search_grid_record_com23_reject
        move.w    d0,other_record_id.l
        andi.w    #$fffe,sr
        rts
check_search_grid_record_com23_reject:
        ; Report that the cell did not match.
        ori.w     #$1,sr
        rts

check_search_grid_record_com23_end:
        ifne    check_search_grid_record_com23_end-check_search_grid_record_com23-$36
        fail    "check_search_grid_record_com23 size changed"
        endif
