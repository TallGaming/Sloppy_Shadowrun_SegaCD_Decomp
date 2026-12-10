; Shadowrun Sega CD -- calculate record grid cell address com68 51b4.
;
; Reference COM_68.P [0x51B4,0x51D8), 36 bytes.
; All 2 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff51b4

grid_width                    equ     $0021aba2
grid_base_pointer             equ     $00ffcfb6

calculate_record_grid_cell_address_com68_51b4:
        ; Compute the cell address from record coordinates +$41/+$42.
        clr.w   d0
        move.b  $42(a0),d0
        move.w  grid_width.l,d1
        lsl.w   #1,d1
        mulu.w  d1,d0
        clr.l   d1
        move.b  $41(a0),d1
        lsl.w   #1,d1
        add.l   d1,d0
        movea.l grid_base_pointer.l,a1
        adda.l  d0,a1
        rts

calculate_record_grid_cell_address_com68_51b4_end:
        ifne    calculate_record_grid_cell_address_com68_51b4_end-$00ff51d8
        fail    "calculate_record_grid_cell_address_com68_51b4 size changed"
        endif
