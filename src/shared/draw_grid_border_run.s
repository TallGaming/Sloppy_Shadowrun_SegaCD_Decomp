; Draw two portions of a record-grid border descriptor.
; COM_10.P [0x0B8C,0x0BD4), 72 bytes in 34 game images.
;
; Input: A1 points to a word VDP address followed by two unsigned byte
; counts; D6.W is the fill tile. The caller can supply the descriptors
; at $21AC24 or $21AC2C. A1 advances by four bytes. D1, D5, D7 and
; condition codes change. D0, D2-D4, D6, A0 and A2-A6 are preserved;
; A7 is balanced. The helper at entry+$3AA writes VDP control port
; $C00004 and preserves D7; its bytes match across all 34 copies.
; This routine writes fill tiles and $8000 separators to VDP data port
; $C00000. If both counts are zero it writes nothing. If the first is
; zero, it writes one separator before the second run; if both are
; nonzero, it writes two. The caller sets the VDP increment and must
; supply a valid descriptor and destination; their bounds are unproven.

        org     $00ff0b8c

vdp_data_port           equ     $00c00000

draw_grid_border_run:
        move.w  (a1)+,d5
        clr.w   d1
        clr.w   d7
        move.b  (a1)+,d1
        move.b  (a1)+,d7
        tst.w   d1
        bne.b   .set_address
        tst.w   d7
        beq.b   .done
.set_address:
        bsr.w   draw_grid_border_run+$3aa
        subq.w  #1,d1
        bmi.b   .second_separator
.first_run:
        move.w  d6,vdp_data_port.l
        dbra    d1,.first_run
        tst.b   d7
        beq.b   .done
        move.w  #$8000,vdp_data_port.l
.second_separator:
        move.w  #$8000,vdp_data_port.l
        subq.w  #1,d7
        bmi.b   .done
.second_run:
        move.w  d6,vdp_data_port.l
        dbra    d7,.second_run
.done:
        rts

draw_grid_border_run_end:
        ifne    draw_grid_border_run_end-draw_grid_border_run-$48
        fail    "grid border run size changed"
        endif
