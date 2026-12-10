; Fill scene-grid rectangles from the descriptor stream at A1.
; COM_10.P [0x1EFA,0x1F4A), 80 bytes in 31 overlays.
; The matched scene loader supplies the stream from Word RAM. Each record
; gives an X byte, a Y byte, two loop counts and a fill word. X=$FF ends
; the stream. The row stride is twice the word at $21ABA2; $FFCFB4 holds
; the grid base. The encoded loop counts are used directly by DBRA.
; A1 advances; D0-D3, D6, A2 and condition codes can change. Bounds are
; not established by this routine.

        org     $00ff1efa

scene_grid_width        equ     $0021aba2
scene_grid_base         equ     $00ffcfb4

fill_scene_grid_from_descriptor:
        move.w  scene_grid_width.l,d1
        lsl.w   #1,d1

.next_rectangle:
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
        add.l   scene_grid_base.l,d3
        movea.l d3,a2
        move.w  (a1)+,d2
        move.w  d2,d3
        lsr.w   #8,d2
        andi.w  #$ff,d3
        move.w  (a1)+,d0

.next_row:
        move.w  d2,d6
        movem.l a2,-(a7)

.next_cell:
        move.w  d0,(a2)+
        dbra    d6,.next_cell
        movem.l (a7)+,a2
        adda.w  d1,a2
        dbra    d3,.next_row
        bra.b   .next_rectangle

.done:
        rts

fill_scene_grid_from_descriptor_end:
        ifne    fill_scene_grid_from_descriptor_end-fill_scene_grid_from_descriptor-$50
        fail    "scene grid descriptor fill size changed"
        endif
