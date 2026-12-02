; COM_68.P [4256,42C2), stream dispatcher table slot zero.
; Allocate a record with continuation 42C2, publish a 21xxxx script pointer,
; initialize record category and state, and run the preserved script handler.
; Record allocator and script dispatcher remain canonical. Ownership inferred
; from the overlay's record and stream lifecycle; exact field meanings unknown.
        org $FF4256
initialize_stream_record:
        lea ($FF42C2).l,a1
        bsr.w $FF3E1C
        andi.l #$FFFF,d0
        addi.l #$210000,d0
        move.l d0,($FFCE9A).l
        movea.l a1,a0
        move.w #8,$24(a0)
        move.b #1,$47(a0)
        clr.w ($21AC0E).l
        clr.w ($21AC10).l
        movem.l a0,-(a7)
        clr.w ($FFCFD4).l
        clr.l ($FFBFF6).l
        clr.l ($FFBFFA).l
        bsr.w $FF467A
        movem.l (a7)+,a0
        move.b #$FF,($FFC415).l
        clr.w ($FFCE6E).l
        move.w #1,($21AC1E).l
        rts
        ifne *-$FF42C2
        fail "COM_68 stream record initializer end mismatch"
        endif
