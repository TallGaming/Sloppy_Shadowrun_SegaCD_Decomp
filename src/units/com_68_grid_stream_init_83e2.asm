; COM_68.P [83E2,845E), stream dispatch table A446 slot 1.
; Allocate a record with continuation 845E and initialize its category,
; stream pointer and grid coordinates; invoke preserved setup helpers.
; Related initializer 4256 and grid handlers establish local record lifecycle.
; Ownership inferred; helper meanings and runtime remain unknown.
        org $FF83E2
initialize_grid_stream_record:
        lea ($FF845E).l,a1
        bsr.w $FF3E1C
        andi.l #$FFFF,d0
        addi.l #$210000,d0
        move.l d0,($FFCE9A).l
        movea.l a1,a0
        move.w #8,$24(a0)
        move.b #1,$47(a0)
        movem.l a0,-(a7)
        clr.w ($FFCFD4).l
        clr.l ($FFBFF6).l
        clr.l ($FFBFFA).l
        bsr.w $FF8A10
        movem.l (a7)+,a0
        move.b #$FF,($FFC415).l
        clr.w ($FFCE6E).l
        clr.w ($FFCF64).l
        move.b ($FFBFE4).l,$41(a0)
        move.b ($FFBFE5).l,$42(a0)
        bsr.w $FF8D6A
        move.l #$20000,($FFCFF8).l
        rts
        ifne *-$FF845E
        fail "COM_68 grid stream initializer end mismatch"
        endif
