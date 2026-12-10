; Adjust horizontal velocity toward the record's target when flag 3 is set.
; The word at +$1A supplies the unsigned acceleration amount.

        org     $00ff37aa

adjust_scene_horizontal_velocity_com42:
        btst    #3,d0
        bne.w   adjust_scene_horizontal_velocity_com42_compare
        rts

adjust_scene_horizontal_velocity_com42_compare:
        move.w  $a(a0),d1
        cmp.w   $1e(a0),d1
        bcs.w   adjust_scene_horizontal_velocity_com42_increase
        bne.w   adjust_scene_horizontal_velocity_com42_decrease
        rts

adjust_scene_horizontal_velocity_com42_increase:
        clr.l   d1
        move.w  $1a(a0),d1
        add.l   d1,$12(a0)
        rts

adjust_scene_horizontal_velocity_com42_decrease:
        clr.l   d1
        move.w  $1a(a0),d1
        sub.l   d1,$12(a0)
        rts
