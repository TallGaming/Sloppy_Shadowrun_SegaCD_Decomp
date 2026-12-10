; Update a scene record's horizontal and vertical motion and bounds.
; The four existing helpers operate on the record at A0. Return with carry clear.

        org     $00ff3708

existing_horizontal_motion equ $00ff3722
existing_vertical_motion   equ $00ff3766
existing_horizontal_bounds equ $00ff37aa
existing_vertical_bounds   equ $00ff37de

update_scene_motion_com42:
        move.b  $6(a0),d0
        bsr.w   existing_horizontal_motion
        bsr.w   existing_vertical_motion
        bsr.w   existing_horizontal_bounds
        bsr.w   existing_vertical_bounds
        andi.w  #$fffe,sr
        rts
