; Adjust an SRUN_A scene record's vertical velocity toward its target.
; A negative position uses the increase path. Flag 2 enables the update.

        org     $00ff3340

srun_a_adjust_scene_vertical_velocity:
        btst    #2,d0
        bne.w   srun_a_adjust_scene_vertical_velocity_compare
        rts

srun_a_adjust_scene_vertical_velocity_compare:
        move.w  $e(a0),d1
        bmi.b   srun_a_adjust_scene_vertical_velocity_increase
        cmp.w   $20(a0),d1
        bcs.w   srun_a_adjust_scene_vertical_velocity_increase
        bne.w   srun_a_adjust_scene_vertical_velocity_decrease
        rts

srun_a_adjust_scene_vertical_velocity_increase:
        clr.l   d1
        move.w  $1c(a0),d1
        add.l   d1,$16(a0)
        rts

srun_a_adjust_scene_vertical_velocity_decrease:
        clr.l   d1
        move.w  $1c(a0),d1
        sub.l   d1,$16(a0)
        rts
