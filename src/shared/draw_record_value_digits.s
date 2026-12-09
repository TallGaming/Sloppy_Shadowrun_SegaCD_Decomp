; Shadowrun Sega CD -- draw a two-digit record value with tile patterns
;
; COM_10.P [0x61EC,0x624E); 98 bytes in 30 COM overlays.
; Input: D1.W is an unsigned value and D5 is passed to the external VDP
; address helper at entry-$52B6. Output: two tile words for each of two
; rows go to VDP data port $C00000; D5.W increases by $80 between rows.
; A1 is saved and restored. D1-D3, D5 and condition codes can change;
; other effects of the external helper are not established. The interrupt
; mask is set to 7 during each row and then cleared, not restored.
; The PC-relative tile table begins at entry+$62 and has 11 four-byte
; entries. The same 44 table bytes follow all 30 copies. A zero tens digit
; uses entry 10 as a blank. Input bounds are not proven: values above 99
; can index beyond the verified table, so callers must establish the range.
;
        org     $00ff61ec

vdp_data_port           equ     $00c00000
digit_tile_table        equ     draw_record_value_digits+$62

draw_record_value_digits:
        movem.l a1,-(a7)
        clr.l   d2
        move.w  d1,d2
        move.w  #$0020,d1
        divu.w  #10,d2
        move.l  d2,d3
        swap    d3
        tst.w   d2
        bne.b   .index_digits
        move.w  #10,d2
.index_digits:
        lsl.w   #2,d2
        lsl.w   #2,d3
        ori.w   #$0700,sr
        bsr.w   draw_record_value_digits-$52b6
        move.w  digit_tile_table(pc,d2.w),vdp_data_port.l
        move.w  digit_tile_table(pc,d3.w),vdp_data_port.l
        andi.w  #$f8ff,sr

        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   draw_record_value_digits-$52b6
        move.w  digit_tile_table+2(pc,d2.w),vdp_data_port.l
        move.w  digit_tile_table+2(pc,d3.w),vdp_data_port.l
        andi.w  #$f8ff,sr
        movem.l (a7)+,a1
        rts

draw_record_value_digits_end:
        ifne    draw_record_value_digits_end-draw_record_value_digits-$62
        fail    "record value digit size changed"
        endif
