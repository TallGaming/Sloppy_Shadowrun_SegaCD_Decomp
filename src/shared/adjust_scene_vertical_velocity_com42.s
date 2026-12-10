; Adjust vertical velocity toward the record's target when flag 2 is set.
; The word at +$1C supplies the unsigned acceleration amount.

        org     $00ff37de

adjust_scene_vertical_velocity_com42:
        btst    #2,d0
        bne.w   adjust_scene_vertical_velocity_com42_compare
        rts

adjust_scene_vertical_velocity_com42_compare:
        move.w  $e(a0),d1
        cmp.w   $20(a0),d1
        bcs.w   adjust_scene_vertical_velocity_com42_increase
        bne.w   adjust_scene_vertical_velocity_com42_decrease
        rts

adjust_scene_vertical_velocity_com42_increase:
        clr.l   d1
        move.w  $1c(a0),d1
        add.l   d1,$16(a0)
        rts

adjust_scene_vertical_velocity_com42_decrease:
        clr.l   d1
        move.w  $1c(a0),d1
        sub.l   d1,$16(a0)
        rts
