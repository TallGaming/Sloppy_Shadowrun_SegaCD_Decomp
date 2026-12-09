; Shadowrun Sega CD -- move a record to its vertical target cell
;
; COM_10.P [0x6534,0x6620), 236 bytes, in 31 COM overlays.
; Input: A0 points to a record; the BSR return PC is on A7.
; The routine consumes that PC into record +$3C and jumps to it when done.
; Record bytes +$29 and +$43 are target and current Y cells; +$01 is the
; record ID, +$41 is direction, +$2C marks a view-edge step, +$26 counts
; remaining cells, and +$12/+$16 hold X/Y fixed-point steps. The code uses
; direction 2 for positive Y and 6 for negative Y. $FFBFF6 selects the
; record whose movement can publish the scroll words at $21ABD0/$21ABD2.
; $21ABA1 is the low byte of the scene's vertical grid origin.
; D0 and A2 change; other helper side effects are not established here.
; External calls, relative to entry: -$1540, -$284A, -$2862, -$2830,
; -$2A06 and -$269C. Their bodies are identical in all 31 copies.

        org     $00ff6534

tracked_record_id       equ     $00ffbff6
grid_origin_y_low       equ     $0021aba1
scroll_delta_x          equ     $0021abd0
scroll_delta_y          equ     $0021abd2

step_record_vertical:
        movem.l (a7)+,d0
        move.l  d0,$3c(a0)
        clr.l   $12(a0)
        move.b  $29(a0),d0
        sub.b   $43(a0),d0
        beq.w   .resume
        bmi.b   .negative
        andi.w  #$00ff,d0
        move.w  d0,$26(a0)
        move.l  #$00010000,$16(a0)
        move.b  #2,$41(a0)
        bra.b   .prepare
.negative:
        neg.b   d0
        andi.w  #$00ff,d0
        move.w  d0,$26(a0)
        move.l  #$ffff0000,$16(a0)
        move.b  #6,$41(a0)

        ; Advance one cell per iteration and test the view edge.
.prepare:
        bsr.w   step_record_vertical-$1540
.step:
        bsr.w   step_record_vertical-$284a
        tst.w   $16(a0)
        bpl.b   .positive
        clr.b   $2c(a0)
        subq.b  #1,$43(a0)
        move.b  $01(a0),d0
        cmp.b   tracked_record_id.l,d0
        bne.b   .wait
        move.b  #7,d0
        add.b   grid_origin_y_low.l,d0
        cmp.b   $43(a0),d0
        bcs.w   .wait
        move.b  #1,$2c(a0)
        bra.w   .wait
.positive:
        clr.b   $2c(a0)
        addq.b  #1,$43(a0)
        move.b  $01(a0),d0
        cmp.b   tracked_record_id.l,d0
        bne.b   .wait
        move.b  #7,d0
        add.b   grid_origin_y_low.l,d0
        cmp.b   $43(a0),d0
        bhi.b   .wait
        move.b  #1,$2c(a0)

        ; Publish vertical scrolling only when the tracked record needs it.
.wait:
        move.w  #$0010,d0
        bsr.w   step_record_vertical-$2862
        bsr.w   step_record_vertical-$2830
        tst.b   $2c(a0)
        beq.b   .continue
        clr.w   scroll_delta_x.l
        move.w  $16(a0),scroll_delta_y.l
        bsr.w   step_record_vertical-$2a06
.continue:
        bsr.w   step_record_vertical-$269c
        bsr.w   step_record_vertical-$284a
        subq.w  #1,$26(a0)
        bne.w   .step
.resume:
        movea.l $3c(a0),a2
        jmp     (a2)

step_record_vertical_end:
        ifne    step_record_vertical_end-step_record_vertical-$ec
        fail    "vertical step size changed"
        endif
