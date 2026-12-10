; Prepare the grid-record tile for COM_52.
; COM_52.P [0x5C62,0x5C9A); 56 bytes in 4 game images.
; Use record byte +$44 to select the resource and tile data. Pass the
; result to the preserved frame-transfer helper. The matched grid-cell
; display resolver calls this routine. The internal entry uses the
; caller-supplied A1, A3 and D5. Resource bounds remain unproven.

        org     $00ff5c62

record_tile_values             equ     $0021ac36
overlay_tile_table             equ     $00ffa4d0
preserved_frame_transfer       equ     $00ff3fd0

prepare_grid_record_tile_com52:
        ; Select the record-specific grid tile and resource.
        move.w    #$5280,d5
        lea.l     record_tile_values.l,a3
prepare_grid_record_tile_com52_record_tile_entry:
        ; Internal entry: the caller supplies the record, tile table and tile code.
        clr.w     d0
        move.b    $44(a1),d0
        move.w    d0,d2
        mulu.w    #$200,d0
        addi.l    #$200200,d0
        movea.l   d0,a1
        lea.l     overlay_tile_table.l,a2
        clr.w     d1
        move.b    (a2,d2.w),d1
        lsl.w     #$1,d1
        move.w    d1,(a3)
        move.w    d5,d0
        move.w    #$100,d1
        bra.w     preserved_frame_transfer

prepare_grid_record_tile_com52_end:
        ifne    prepare_grid_record_tile_com52_end-prepare_grid_record_tile_com52-$38
        fail    "prepare_grid_record_tile_com52 size changed"
        endif
