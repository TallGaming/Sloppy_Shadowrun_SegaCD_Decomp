; Shadowrun Sega CD -- test whether a grid cell blocks movement
;
; COM_10.P [0x8C84,0x8CEA); 102 bytes in 31 COM overlays.
; Input: D0.B and D1.B are the cell coordinates. $21ABA2/$21ABA4 hold
; grid width and height. The separate helper at entry-$3DFC returns the cell
; in A1; the helper at entry+$200 resolves a low-valued cell to a record.
; Output: carry is set for cell bytes >= $A0 or for a nonzero cell below
; $20 whose resolved record byte +$47 is >= 4. Carry is clear for out of
; range coordinates, zero cells, $20..$9F, or lower record byte +$47.
; D0-D3, D6 and A1 are saved and restored. Other helper effects are unknown.
; The routine changes condition codes and does not access VDP registers.
;
        org     $00ff8c84

grid_width              equ     $0021aba2
grid_height             equ     $0021aba4

test_grid_cell_blocker:
        movem.l d0-d3/d6/a1,-(a7)
        andi.w  #$00ff,d0
        andi.w  #$00ff,d1
        cmpi.b  #$ff,d0
        beq.w   .clear_carry
        cmp.w   grid_width.l,d0
        bcc.w   .clear_carry
        cmpi.b  #$ff,d1
        beq.w   .clear_carry
        cmp.w   grid_height.l,d1
        bcc.w   .clear_carry
        bsr.w   test_grid_cell_blocker-$3dfc
        tst.b   (a1)
        beq.b   .clear_carry
        cmpi.b  #$a0,(a1)
        bcc.b   .set_carry
        cmpi.b  #$20,(a1)
        bcc.b   .clear_carry
        move.b  (a1),d0
        bsr.w   test_grid_cell_blocker+$200
        cmpi.b  #4,$47(a1)
        bcc.b   .set_carry
.clear_carry:
        movem.l (a7)+,d0-d3/d6/a1
        andi.w  #$fffe,sr
        rts
.set_carry:
        movem.l (a7)+,d0-d3/d6/a1
        ori.w   #1,sr
        rts

test_grid_cell_blocker_end:
        ifne    test_grid_cell_blocker_end-test_grid_cell_blocker-$66
        fail    "grid cell blocker size changed"
        endif
