; Convert the difference between two scene coordinates to a direction word.
; Sign, major axis and slope choose an entry in the existing direction table.
; The table follows this routine and is outside the enrolled code span.

        org     $00ff3970

scene_direction_table   equ $00ff39be

quantize_scene_direction_com42:
        moveq   #0,d5
        sub.w   d2,d0
        bge.w   quantize_scene_direction_com42_y
        neg.w   d0
        bset    #0,d5

quantize_scene_direction_com42_y:
        sub.w   d3,d1
        bge.w   quantize_scene_direction_com42_axis
        neg.w   d1
        bset    #1,d5

quantize_scene_direction_com42_axis:
        cmp.w   d0,d1
        bcc.w   quantize_scene_direction_com42_slope
        exg.l   d0,d1
        bset    #2,d5

quantize_scene_direction_com42_slope:
        move.w  d0,d7
        add.w   d0,d0
        add.w   d7,d0
        add.w   d1,d1
        cmp.w   d1,d0
        bcs.w   quantize_scene_direction_com42_steeper
        bset    #4,d5
        bra.b   quantize_scene_direction_com42_lookup

quantize_scene_direction_com42_steeper:
        add.w   d0,d0
        add.w   d0,d0
        cmp.w   d1,d0
        bcs.b   quantize_scene_direction_com42_lookup
        bset    #3,d5

quantize_scene_direction_com42_lookup:
        add.w   d5,d5
        move.w  scene_direction_table(pc,d5.w),d0
        rts
