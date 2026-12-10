; Draw one line in the record-label display.
; COM_10.P [0x799A,0x79B8); 30 bytes in 30 game images.
; Call the existing VDP setup and write eleven copies of tile $809A.
; The matched record-label pair routine calls this helper. Interrupt
; mask and helper effects follow the original instructions.

        org     $00ff799a

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0f36

draw_record_label_line:
        ; Set up the VDP and the tile count.
        move.w    #$a,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
draw_record_label_line_write_tile:
        ; Write one label tile.
        move.w    #$809a,vdp_data_port.l
        dbra      d4,draw_record_label_line_write_tile
        andi.w    #$f8ff,sr
        rts

draw_record_label_line_end:
        ifne    draw_record_label_line_end-draw_record_label_line-$1e
        fail    "draw_record_label_line size changed"
        endif
