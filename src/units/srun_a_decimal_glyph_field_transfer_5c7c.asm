; Shadowrun Sega CD -- SRUN_A.P decimal glyph-field transfer at +0x5C7C
;
; Canonical [0x5C7C,0x5CAE), runtime $00FF5C7C-$00FF5CAE. D2 is divided by
; ten repeatedly; each remainder selects one glyph block through the local
; transfer helper at +0x5CAE. D4 limits the field width, with selector 10
; used to fill remaining positions. D0 supplies the transfer destination.
; The helper reads 0x80-byte glyph strides from $00204400, queues $40 bytes,
; and moves D0 back by $80 for the next position. Direct callers at +0x59CE,
; +0x5C60 and +0x5C76 supply overlay-local values, destinations and widths.
; This supports a decimal-field asset-staging interpretation without naming
; the values or claiming runtime display behavior.
        org     $00ff5c7c

decimal_glyph_transfer_5cae equ $00ff5cae

srun_a_decimal_glyph_field_transfer_5c7c:
        move.w  #$0040,d1
.digit_loop:
        divu.w  #$000a,d2
        move.l  d2,d3
        swap    d3
        bsr.w   decimal_glyph_transfer_5cae
        subq.w  #1,d4
        andi.l  #$0000ffff,d2
        tst.l   d2
        bne.b   .digit_loop
        tst.w   d4
        beq.b   .done
        bmi.b   .done
        subq.w  #1,d4
.fill_loop:
        move.w  #$000a,d3
        bsr.w   decimal_glyph_transfer_5cae
        dbra    d4,.fill_loop
.done:
        rts

srun_a_decimal_glyph_field_transfer_5c7c_end:
        ifne    srun_a_decimal_glyph_field_transfer_5c7c_end-$00ff5cae
        fail    "SRUN_A decimal glyph-field transfer size/layout changed"
        endif
