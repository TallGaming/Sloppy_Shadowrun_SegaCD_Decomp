; COM_68.P [8DF6,8EAC): screen grid coordinates and select cell record.
; Caller 864E supplies coordinates from the local grid lifecycle. Bounds
; 21ABA2/4 and preserved cell lookup 8EAC select packed grid values. Values
; below 20 select 80-byte records at FFD000; other values publish a direct
; selector. FFBFE2/FFCF64 feed maintained stream selector 8F1E. This data flow
; supports inferred game ownership; supplier/runtime unknown. Helpers intact.
        org $FF8DF6
grid_cell_record_selection:
        movem.l d0-d1,-(a7)
        cmpi.b #$FF,d0
        beq.w .reject
        cmp.w ($21ABA2).l,d0
        bcc.w .reject
        cmpi.b #$FF,d1
        beq.w .reject
        cmp.w ($21ABA4).l,d1
        bcc.w .reject
        bsr.w $FF8EAC
        cmpi.b #$80,(a1)
        bcc.s .reject
        cmpi.b #$20,(a1)
        bcc.s .direct
        clr.l d0
        move.b (a1),d0
        bne.s .record
        clr.w ($FFBFE2).l
        bra.s .accept
.record:
        mulu.w #$80,d0
        addi.l #$FFD000,d0
        movea.l d0,a4
        cmpi.b #4,$47(a4)
        bcs.s .accept
        clr.w d0
        move.b $76(a4),d0
        beq.s .reject
        move.b #$E,$7C(a4)
        move.w d0,($FFBFE2).l
        move.b #1,($FFCF64).l
        bra.w .reject
.accept:
        movem.l (a7)+,d0-d1
        andi.w #$FFFE,sr
        rts
.reject:
        movem.l (a7)+,d0-d1
        ori.w #1,sr
        rts
.direct:
        clr.w d1
        move.b (a1),d1
        cmp.w ($FFBFE2).l,d1
        beq.s .accept
        move.w d1,($FFBFE2).l
        cmpi.w #$70,d1
        bcc.s .accept
        move.b #1,($FFCF64).l
        cmpi.w #$40,d1
        bcs.s .reject
        bra.s .accept
        ifne *-$FF8EAC
        fail "COM_68 grid cell selection end mismatch"
        endif
