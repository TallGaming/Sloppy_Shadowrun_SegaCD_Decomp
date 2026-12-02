; COM_68.P [8958,89EC), stream-dispatched record state setup.
; A nonempty input selects a record via preserved 8F9A. Classify its two
; state bytes, update the overlay counter and fields, initialize its callback
; and invoke preserved helpers. The record/stream lifecycle supports inferred
; game ownership; field meanings, supplier and runtime remain unknown.
        org $FF8958
setup_stream_record_state:
        clr.b ($21AD80).l
        movea.l d0,a2
        move.b (a2),d0
        bne.s .present
        rts
.present:
        bsr.w $FF8F9A
        move.b #1,d0
        tst.b $79(a1)
        beq.s .count
        move.b #2,d0
        tst.b $78(a1)
        beq.s .count
        cmpi.b #$A,$79(a1)
        beq.s .finish
        move.b #3,d0
        bra.s .publish
.count:
        addq.w #1,($21AC10).l
.publish:
        move.b d0,($21AD80).l
        move.b $40(a1),($21AD81).l
        movem.l a0-a1,-(a7)
        movea.l a1,a0
        clr.b $3C(a0)
        bclr #5,$7(a0)
        move.l #$FF9EEE,$34(a0)
        move.w #$100,$22(a0)
        move.l #$FF926A,$2(a0)
        bsr.w $FF52D8
        bsr.w $FF5302
        bsr.w $FF412E
        movem.l (a7)+,a0-a1
        move.b #$FF,($FFC415).l
.finish:
        move.b #$A,$78(a1)
        move.b #$A,$79(a1)
        rts
        ifne *-$FF89EC
        fail "COM_68 stream record state end mismatch"
        endif
