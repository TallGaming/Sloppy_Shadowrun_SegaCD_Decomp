; Select the scene grid rectangle list from the script table in Word RAM.
; COM_68.P +$1F34. Opcode $73 uses the pointer at +$17EA.

        org     $00ff1f34

grid_index                 equ     $00ffc01a
apply_grid_rectangles      equ     $00ff1f5c

com_68_select_scene_grid_rectangles_1f34:
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        movea.l   d0,a2
        move.w    grid_index.l,d0
        lsl.w     #$2,d0
        move.l    (a2,d0.w),d0
        bra.b     apply_grid_rectangles
