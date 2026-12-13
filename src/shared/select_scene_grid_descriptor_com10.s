; Select a grid descriptor in Word RAM and continue in the matched grid filler.
; COM_10.P +$1EDE

        org     $00ff1ede

grid_index                 equ     $00ffc01a

select_scene_grid_descriptor_com10:
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        movea.l   d0,a2
        move.w    grid_index.l,d0
        lsl.w     #$2,d0
        move.l    (a2,d0.w),d0
        movea.l   d0,a1
