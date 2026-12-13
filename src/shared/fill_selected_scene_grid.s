; Select a descriptor by scene index and fill its rectangles in the second grid.
; SRUN_M.PRG +$25E0

        org     $00ff25e0

scene_index             equ     $ffc01a
grid_width              equ     $21aba2
grid_base               equ     $ffcfb4

fill_selected_scene_grid:
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        movea.l d0,a2
        move.w  scene_index.l,d0
        lsl.w   #2,d0
        move.l  (a2,d0.w),d0
        movea.l d0,a1
        move.w  grid_width.l,d1
        lsl.w   #1,d1

; Each rectangle starts with X and Y. X = $FF ends the stream.
.read:
        clr.w   d2
        move.b  (a1)+,d2
        cmpi.b  #$ff,d2
        beq.b   .done
        clr.w   d3
        move.b  (a1)+,d3
        mulu.w  d1,d3
        lsl.w   #1,d2
        add.w   d2,d3
        andi.l  #$ffff,d3
        add.l   grid_base.l,d3
        movea.l d3,a2
        move.w  (a1)+,d2
        move.w  d2,d3
        lsr.w   #8,d2
        andi.w  #$ff,d3
        move.w  (a1)+,d0
.row:
        move.w  d2,d6
        movem.l a2,-(a7)
.cell:
        move.w  d0,(a2)+
        dbra    d6,.cell
        movem.l (a7)+,a2
        adda.w  d1,a2
        dbra    d3,.row
        bra.b   .read
.done:
        rts
