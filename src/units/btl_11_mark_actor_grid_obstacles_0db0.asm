; BTL_11.D +$0DB0, vector slot $04. Mark obstacles in a D4 by D5 window.
; Each cell has an ID and a flag. Preserve the ID. The second byte is
; $FF for blocked cells and zero for cells that pass the record tests.

        org     $00210db0

grid_width              equ $0021aba2
actor_records           equ $00ffd000

mark_actor_grid_obstacles:
        movem.l a2-a3,-(a7)
        move.w  grid_width.l,d2
        lsl.w   #1,d2
        subq.w  #1,d4
        subq.w  #1,d5
        move.w  d5,d7
.row:
        movem.l a2,-(a7)
        move.w  d4,d6
.cell:
        move.b  (a2)+,d0
        beq.b   .clear
        cmpi.b  #$20,d0
        bcs.b   .actor
        cmpi.b  #$a8,d0
        bcs.b   .clear
.block:
        move.b  #$ff,d0
        bra.b   .store

; IDs 1 through 31 index the $80-byte actor records.
.actor:
        andi.l  #$ff,d0
        lsl.w   #7,d0
        addi.l  #actor_records,d0
        movea.l d0,a3
        cmpi.b  #5,$44(a3)
        bcc.b   .block
        btst    #5,7(a3)
        beq.b   .block
.clear:
        clr.b   d0
.store:
        move.b  d0,(a2)+
        dbra    d6,.cell
        movem.l (a7)+,a2
        adda.w  d2,a2
        dbra    d7,.row
        addq.w  #1,d4
        addq.w  #1,d5
        movem.l (a7)+,a2-a3
        rts
