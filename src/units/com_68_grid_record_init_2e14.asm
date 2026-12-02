; COM_68.P [2E14,2E86), stream dispatch slot 113.
; Allocate a record with continuation 2E86. On success, read a 21xxxx
; descriptor and compute two grid-backed pointers from its coordinates and
; the grid stride. Preserve allocator, descriptor and continuation bytes.
; Game ownership inferred from the shared record/grid lifecycle; runtime unknown.
        org $FF2E14
initialize_grid_record:
        lea ($FF2E86).l,a1
        bsr.w $FF3E1C
        bcc.s .allocated
        rts
.allocated:
        andi.l #$FFFF,d0
        addi.l #$210000,d0
        movea.l d0,a2
        clr.w d2
        clr.w d3
        move.b (a2)+,d2
        move.b (a2)+,d3
        movea.l (a2),a2
        move.b (a2)+,$27(a1)
        move.b (a2)+,$29(a1)
        move.w #$100,$22(a1)
        move.l a2,$34(a1)
        lsl.w #1,d3
        mulu.w ($21ABA2).l,d3
        lsl.w #1,d2
        add.w d3,d2
        andi.l #$FFFF,d2
        move.l d2,d3
        add.l ($FFCFB2).l,d2
        add.l ($FFCFB6).l,d3
        move.l d2,$3C(a1)
        move.l d3,$12(a1)
        move.b #$FF,($FFCEB0).l
        move.b #$FF,($FFC415).l
        rts
        ifne *-$FF2E86
        fail "COM_68 grid record initializer end mismatch"
        endif
