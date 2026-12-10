; Resolve the current scene-grid value through its word-offset table.
; Publish the resulting $210000-based resource address for the motion task.

        org     $00ff84f8

scene_grid_value        equ $00ffc700
scene_resource_table    equ $00ffb580
scene_resource_pointer  equ $00ffba0c

select_scene_grid_resource_com42:
        move.w  scene_grid_value.l,d0
        lsl.w   #1,d0
        lea.l   scene_resource_table.l,a1
        clr.l   d1
        move.w  (a1,d0.w),d1
        addi.l  #$210000,d1
        move.l  d1,scene_resource_pointer.l
        rts
