; Add vertical velocity to a scene record when motion flag 0 is set.
; Flag 4 enables bounds checking; an out-of-range result sets carry and D3=$FF.

        org     $00ff3766

advance_scene_vertical_motion_com42:
        btst    #0,d0
        bne.w   advance_scene_vertical_motion_com42_update
        rts

advance_scene_vertical_motion_com42_update:
        move.l  $e(a0),d1
        move.l  $16(a0),d2
        add.l   d2,d1
        btst    #4,d0
        beq.b   advance_scene_vertical_motion_com42_store
        swap    d1
        cmpi.w  #$80,d1
        bcs.w   advance_scene_vertical_motion_com42_outside
        cmpi.w  #$160,d1
        bcc.w   advance_scene_vertical_motion_com42_outside
        swap    d1

advance_scene_vertical_motion_com42_store:
        move.l  d1,$e(a0)
        rts

advance_scene_vertical_motion_com42_outside:
        swap    d1
        move.l  d1,$e(a0)
        move.b  #$ff,d3
        ori.w   #1,sr
        rts
