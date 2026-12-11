; Apply a pending camera step and keep the battle-grid view inside its limits.
; BTL_11.D +$1072, vector slot $28. The direction-specific tile helpers are
; preserved separately. Horizontal motion takes precedence when both are set.

        org     $00211072

apply_grid_camera_motion:
        tst.w   $0021abd0.l
        bne.w   .x_motion
        tst.w   $0021abd2.l
        bne.b   .y_motion
        rts
.y_motion:
        move.w  $0021abd2.l,d0
        bpl.w   .positive_y
        bra.w   .negative_y
.x_motion:
        move.w  $0021abd0.l,d0
        bpl.w   .positive_x
        bra.w   .negative_x
.negative_y:
        move.w  $0021aba8.l,d1
        cmp.w   $0021ad9a.l,d1
        ble.w   .done
        add.w   d0,d1
        cmp.w   $0021ad9a.l,d1
        bgt.b   .negative_y_apply
        move.w  $0021aba8.l,d0
        sub.w   $0021ad9a.l,d0
        neg.w   d0
.negative_y_apply:
        add.w   d0,$0021aba8.l
        move.w  $0021aba8.l,d0
        lsr.w   #4,d0
        cmp.w   $0021aba0.l,d0
        beq.b   .negative_y_display
        move.w  d0,$0021aba0.l
        bsr.w   $00211218
.negative_y_display:
        move.w  $0021abd2.l,d0
        add.w   d0,$00ffc44e.l
        bra.w   .done
.positive_y:
        move.w  $0021aba8.l,d1
        cmp.w   $0021ad9c.l,d1
        beq.w   .done
        add.w   d0,d1
        cmp.w   $0021ad9c.l,d1
        ble.b   .positive_y_apply
        sub.w   $0021ad9c.l,d1
        move.w  $0021ad9c.l,d0
        sub.w   $0021aba8.l,d0
.positive_y_apply:
        add.w   d0,$0021aba8.l
        move.w  $0021aba8.l,d0
        lsr.w   #4,d0
        cmp.w   $0021aba0.l,d0
        beq.b   .positive_y_display
        move.w  d0,$0021aba0.l
        bsr.w   $00211254
.positive_y_display:
        move.w  $0021abd2.l,d0
        add.w   d0,$00ffc44e.l
        bra.w   .done
.negative_x:
        move.w  $0021aba6.l,d1
        cmp.w   $0021ad96.l,d1
        ble.w   .done
        add.w   d0,d1
        cmp.w   $0021ad96.l,d1
        bgt.b   .negative_x_apply
        move.w  $0021aba6.l,d0
        sub.w   $0021ad96.l,d0
        neg.w   d0
.negative_x_apply:
        add.w   d0,$0021aba6.l
        move.w  $0021aba6.l,d0
        lsr.w   #4,d0
        cmp.w   $0021ab9e.l,d0
        beq.b   .negative_x_display
        move.w  d0,$0021ab9e.l
        bsr.w   $0021129c
.negative_x_display:
        move.w  $0021abd0.l,d0
        neg.w   d0
        add.w   d0,$00ffc49e.l
        bra.w   .done
.positive_x:
        move.w  $0021aba6.l,d1
        cmp.w   $0021ad98.l,d1
        beq.w   .done
        add.w   d0,d1
        cmp.w   $0021ad98.l,d1
        ble.b   .positive_x_apply
        sub.w   $0021ad98.l,d1
        move.w  $0021ad98.l,d0
        sub.w   $0021aba6.l,d0
.positive_x_apply:
        add.w   d0,$0021aba6.l
        move.w  $0021aba6.l,d0
        lsr.w   #4,d0
        cmp.w   $0021ab9e.l,d0
        beq.b   .positive_x_display
        move.w  d0,$0021ab9e.l
        bsr.w   $002112d8
.positive_x_display:
        move.w  $0021abd0.l,d0
        neg.w   d0
        add.w   d0,$00ffc49e.l
.done:
        clr.w   $0021abd0.l
        clr.w   $0021abd2.l
        rts

apply_grid_camera_motion_end:
        ifne    apply_grid_camera_motion_end-apply_grid_camera_motion-$1a6
        fail    "grid camera motion size changed"
        endif
