; Add horizontal velocity to a scene record when motion flag 1 is set.
; Flag 4 enables bounds checking; an out-of-range result sets carry and D3=0.

        org     $00ff3722

advance_scene_horizontal_motion_com42:
        btst    #1,d0
        bne.w   advance_scene_horizontal_motion_com42_update
        rts

advance_scene_horizontal_motion_com42_update:
        move.l  $a(a0),d1
        move.l  $12(a0),d2
        add.l   d2,d1
        btst    #4,d0
        beq.b   advance_scene_horizontal_motion_com42_store
        swap    d1
        cmpi.w  #$80,d1
        bcs.w   advance_scene_horizontal_motion_com42_outside
        cmpi.w  #$1c0,d1
        bcc.w   advance_scene_horizontal_motion_com42_outside
        swap    d1

advance_scene_horizontal_motion_com42_store:
        move.l  d1,$a(a0)
        rts

advance_scene_horizontal_motion_com42_outside:
        swap    d1
        move.l  d1,$a(a0)
        move.b  #0,d3
        ori.w   #1,sr
        rts
