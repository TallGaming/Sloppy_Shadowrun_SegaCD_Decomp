; Calculate a tile address for a record view.
; COM_10.P [0x9BC6,0x9BD2); 12 bytes in 32 game images.
; Double D0, multiply D1 by 128, add the results and add $C000.
; Matched record-view bounds routines call this helper.

        org     $00ff9bc6

calculate_record_view_tile_address:
        ; Combine the row and column offsets.
        lsl.w     #$7,d1
        lsl.w     #$1,d0
        add.w     d1,d0
        addi.w    #$c000,d0
        rts

calculate_record_view_tile_address_end:
        ifne    calculate_record_view_tile_address_end-calculate_record_view_tile_address-$c
        fail    "calculate_record_view_tile_address size changed"
        endif
