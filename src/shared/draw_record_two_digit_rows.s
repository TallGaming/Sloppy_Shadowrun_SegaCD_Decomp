; Shadowrun Sega CD -- draw a record value as two tile rows
;
; COM_10.P [0x7200,0x7260); 96 bytes in 30 COM overlays.
; Entry +$00 reads an unsigned byte from (A2)+; entry +$04 uses D0.B.
; A3 points to a digit tile table, and D5.W supplies the VDP address.
; Two words per row go to $C00000; D5.W increases by $80 after each row.
; D0, D1, D5, condition codes, and A2 at entry +$00 change. The external
; VDP address helper at entry-$62CA writes $C00004 and preserves D7; the
; other registers are preserved. Each row sets the interrupt mask to 7,
; then clears it instead of restoring the previous mask.
; The caller-supplied digit table at $FF7756 has 11 four-byte entries and
; matches in all 30 copies. The zero tens digit uses entry 10 as a blank.
; Input bounds are unproven: values above 99 can index beyond this table.

        org     $00ff7200

vdp_data_port           equ     $00c00000

draw_record_two_digit_rows:
        clr.l   d0
        move.b  (a2)+,d0
; Entry +$04: use the low byte already supplied in D0.
draw_record_two_digit_rows_from_d0:
        andi.l  #$000000ff,d0
        divu.w  #10,d0
        move.l  d0,d1
        swap    d1
        tst.w   d0
        bne.b   .index_digits
        move.w  #10,d0
.index_digits:
        lsl.w   #2,d0
        lsl.w   #2,d1
        ori.w   #$0700,sr
        bsr.w   draw_record_two_digit_rows-$62ca
        move.w  0(a3,d0.w),vdp_data_port.l
        move.w  0(a3,d1.w),vdp_data_port.l
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   draw_record_two_digit_rows-$62ca
        move.w  2(a3,d0.w),vdp_data_port.l
        move.w  2(a3,d1.w),vdp_data_port.l
        addi.w  #$0080,d5
        andi.w  #$f8ff,sr
        rts

draw_record_two_digit_rows_end:
        ifne    draw_record_two_digit_rows_from_d0-draw_record_two_digit_rows-4
        fail    "record digit second entry changed"
        endif
        ifne    draw_record_two_digit_rows_end-draw_record_two_digit_rows-$60
        fail    "record digit rows size changed"
        endif
