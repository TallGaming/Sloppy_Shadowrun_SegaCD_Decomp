; Shadowrun Sega CD -- draw a record-label line.
;
; Reference COM_50.P [0x79EA,0x7A08), 30 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing draw_record_label_line path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff79ea

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0f36

com_50_draw_record_label_line_79ea:
        ; Set up the VDP and the tile count.
        move.w    #$a,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
com_50_draw_record_label_line_79ea_write_tile:
        ; Write one label tile.
        move.w    #$809a,vdp_data_port.l
        dbra      d4,com_50_draw_record_label_line_79ea_write_tile
        andi.w    #$f8ff,sr
        rts

com_50_draw_record_label_line_79ea_end:
        ifne    com_50_draw_record_label_line_79ea_end-com_50_draw_record_label_line_79ea-$1e
        fail    "com_50_draw_record_label_line_79ea size changed"
        endif
