; Read a Word RAM descriptor stream and fill the second scene grid.
; COM_23.P +$23B6

        org     $00ff23b6

grid_width              equ     $ffc2f4
grid_base               equ     $ffc74c

fill_scene_rectangles_com23:
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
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
