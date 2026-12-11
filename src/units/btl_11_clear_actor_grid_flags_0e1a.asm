; Clear nonzero actor-grid flags except the $FF sentinel.
; BTL_11.D +$0E1A, vector slot $0C. A2 addresses the selected grid window;
; D4 and D5 contain its dimensions. The row stride comes from $21ABA2.

        org     $00210e1a

clear_actor_grid_flags:
        movem.l a2,-(a7)
        move.w  $0021aba2.l,d2
        lsl.w   #1,d2
        subq.w  #1,d4
        subq.w  #1,d5
        move.w  d5,d7
.row:
        movem.l a2,-(a7)
        move.w  d4,d6
.cell:
        move.b  (a2)+,d0
        beq.b   .store
        cmpi.b  #$ff,d0
        beq.b   .store
        clr.b   d0
.store:
        move.b  d0,(a2)+
        dbra    d6,.cell
        movem.l (a7)+,a2
        adda.w  d2,a2
        dbra    d7,.row
        addq.w  #1,d4
        addq.w  #1,d5
        movem.l (a7)+,a2
        rts

clear_actor_grid_flags_end:
        ifne    clear_actor_grid_flags_end-clear_actor_grid_flags-$3e
        fail    "actor grid flag clear size changed"
        endif
