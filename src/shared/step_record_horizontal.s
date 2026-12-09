; Shadowrun Sega CD -- move a record to its horizontal target cell
;
; COM_10.P [0x6620,0x670C), 236 bytes, in 31 COM overlays.
; Input: A0 points to a record; the BSR return PC is on A7.
; The routine consumes that PC into record +$3C and jumps to it when done.
; Record bytes +$28 and +$42 are target and current X cells; +$01 is the
; record ID, +$41 is direction, +$2C marks a view-edge step, +$26 counts
; remaining cells, and +$12/+$16 hold X/Y fixed-point steps. The code uses
; direction 0 for positive X and 4 for negative X. $FFBFF6 selects the
; record whose movement can publish the scroll words at $21ABD0/$21ABD2.
; $21AB9F is the low byte of the scene's horizontal grid origin.
; D0 and A1 change; other helper side effects are not established here.
; External calls, relative to entry: -$162C, -$2936, -$294E, -$291C,
; -$2AF2 and -$2788. Their bodies are identical in all 31 copies.

        org     $00ff6620

tracked_record_id       equ     $00ffbff6
grid_origin_x_low       equ     $0021ab9f
scroll_delta_x          equ     $0021abd0
scroll_delta_y          equ     $0021abd2

step_record_horizontal:
        movem.l (a7)+,d0
        move.l  d0,$3c(a0)
        clr.l   $16(a0)
        move.b  $28(a0),d0
        sub.b   $42(a0),d0
        beq.w   .resume
        bmi.b   .negative
        andi.w  #$00ff,d0
        move.w  d0,$26(a0)
        move.l  #$00010000,$12(a0)
        move.b  #0,$41(a0)
        bra.b   .prepare
.negative:
        neg.b   d0
        andi.w  #$00ff,d0
        move.w  d0,$26(a0)
        move.l  #$ffff0000,$12(a0)
        move.b  #4,$41(a0)

        ; Advance one cell per iteration and test the view edge.
.prepare:
        bsr.w   step_record_horizontal-$162c
.step:
        bsr.w   step_record_horizontal-$2936
        tst.w   $12(a0)
        bpl.b   .positive
        clr.b   $2c(a0)
        subq.b  #1,$42(a0)
        move.b  $01(a0),d0
        cmp.b   tracked_record_id.l,d0
        bne.b   .wait
        move.b  #10,d0
        add.b   grid_origin_x_low.l,d0
        cmp.b   $42(a0),d0
        bcs.w   .wait
        move.b  #1,$2c(a0)
        bra.w   .wait
.positive:
        clr.b   $2c(a0)
        addq.b  #1,$42(a0)
        move.b  $01(a0),d0
        cmp.b   tracked_record_id.l,d0
        bne.b   .wait
        move.b  #10,d0
        add.b   grid_origin_x_low.l,d0
        cmp.b   $42(a0),d0
        bhi.b   .wait
        move.b  #1,$2c(a0)

        ; Publish horizontal scrolling only when the tracked record needs it.
.wait:
        move.w  #$0010,d0
        bsr.w   step_record_horizontal-$294e
        bsr.w   step_record_horizontal-$291c
        tst.b   $2c(a0)
        beq.b   .continue
        move.w  $12(a0),scroll_delta_x.l
        clr.w   scroll_delta_y.l
        bsr.w   step_record_horizontal-$2af2
.continue:
        bsr.w   step_record_horizontal-$2788
        bsr.w   step_record_horizontal-$2936
        subq.w  #1,$26(a0)
        bne.w   .step
.resume:
        movea.l $3c(a0),a1
        jmp     (a1)

step_record_horizontal_end:
        ifne    step_record_horizontal_end-step_record_horizontal-$ec
        fail    "horizontal step size changed"
        endif
