; Draw filled tiles for two rows of a selected-record attribute.
; COM_10.P [0x7260,0x729C), 60 bytes in 30 COM overlays.
; D4.W is the DBRA count, one less than the number of tiles. D5.W is the
; first VDP address. The caller derives the count from record bytes +$78 or
; +$79 and skips negative counts. The tile words at $FF7782/$FF7784 are
; emitted to $C00000. The address helper at entry-$632A sets the VDP
; address. D4-D6 and condition codes change; helper effects also apply.
; Each row sets the interrupt mask to 7 and then clears it. Input bounds
; are not proven.

        org     $00ff7260

attribute_top_tile      equ     $00ff7782
attribute_bottom_tile   equ     $00ff7784
vdp_data_port           equ     $00c00000

draw_record_attribute_fill_rows:
        move.w  d4,d6
        ori.w   #$0700,sr
        bsr.w   draw_record_attribute_fill_rows-$632a
.top_row:
        move.w  attribute_top_tile.l,vdp_data_port.l
        dbra    d6,.top_row
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   draw_record_attribute_fill_rows-$632a
.bottom_row:
        move.w  attribute_bottom_tile.l,vdp_data_port.l
        dbra    d4,.bottom_row
        andi.w  #$f8ff,sr
        rts

draw_record_attribute_fill_rows_end:
        ifne    draw_record_attribute_fill_rows_end-draw_record_attribute_fill_rows-$3c
        fail    "record attribute fill rows size changed"
        endif
