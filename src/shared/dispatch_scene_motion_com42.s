; Dispatch nonzero scene-motion words to the matching signed update entry.
; The four destination entries are in the separate scene-scroll controller.

        org     $00ff473e

scene_motion_x          equ $00ffc6f8
scene_motion_y          equ $00ffc6fa
update_positive_y       equ $00ff47f4
update_negative_y       equ $00ff479c
update_positive_x       equ $00ff48c4
update_negative_x       equ $00ff486a

dispatch_scene_motion_com42:
        tst.w   scene_motion_x.l
        bne.w   dispatch_scene_motion_com42_horizontal
        tst.w   scene_motion_y.l
        bne.b   dispatch_scene_motion_com42_vertical
        rts

dispatch_scene_motion_com42_vertical:
        move.w  scene_motion_y.l,d0
        bpl.w   update_positive_y
        bra.w   update_negative_y

dispatch_scene_motion_com42_horizontal:
        move.w  scene_motion_x.l,d0
        bpl.w   update_positive_x
        bra.w   update_negative_x
