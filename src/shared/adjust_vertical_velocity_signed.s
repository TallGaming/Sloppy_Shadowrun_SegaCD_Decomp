; Adjust a scene record's vertical velocity toward its target.
; A negative position uses the increase path. Flag 2 enables the update.

        org     $00ff3dda

adjust_vertical_velocity_signed:
        btst    #2,d0
        bne.w   adjust_vertical_velocity_signed_compare
        rts

adjust_vertical_velocity_signed_compare:
        move.w  $e(a0),d1
        bmi.b   adjust_vertical_velocity_signed_increase
        cmp.w   $20(a0),d1
        bcs.w   adjust_vertical_velocity_signed_increase
        bne.w   adjust_vertical_velocity_signed_decrease
        rts

adjust_vertical_velocity_signed_increase:
        clr.l   d1
        move.w  $1c(a0),d1
        add.l   d1,$16(a0)
        rts

adjust_vertical_velocity_signed_decrease:
        clr.l   d1
        move.w  $1c(a0),d1
        sub.l   d1,$16(a0)
        rts
