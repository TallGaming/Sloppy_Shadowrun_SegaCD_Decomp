; Shadowrun Sega CD -- Calculate a selected-record search-grid cell address.
;
; Reference COM_23.P [0x5F08,0x5F2C), 36 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff5f08

grid_width                     equ     $00ffc2f4
search_grid_base               equ     $00ffc74c

calculate_record_search_grid_address_com23_5f08:
        ; Calculate a selected-record search-grid cell address.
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
        rts

calculate_record_search_grid_address_com23_5f08_end:
        ifne    calculate_record_search_grid_address_com23_5f08_end-$00ff5f2c
        fail    "calculate_record_search_grid_address_com23_5f08 size changed"
        endif
