; Shadowrun Sega CD -- draw a record-label line.
;
; Reference SRUN_A.P [0x72A4,0x72C2), 30 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing draw_record_label_line path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff72a4

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff4016

srun_a_draw_record_label_line_72a4:
        ; Set up the VDP and the tile count.
        move.w    #$a,d4
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
srun_a_draw_record_label_line_72a4_write_tile:
        ; Write one label tile.
        move.w    #$20e0,vdp_data_port.l
        dbra      d4,srun_a_draw_record_label_line_72a4_write_tile
        andi.w    #$f8ff,sr
        rts

srun_a_draw_record_label_line_72a4_end:
        ifne    srun_a_draw_record_label_line_72a4_end-srun_a_draw_record_label_line_72a4-$1e
        fail    "srun_a_draw_record_label_line_72a4 size changed"
        endif
