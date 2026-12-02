; COM_68.P [26FA,27B8): stream-command panel record initializer.
; Validated stream dispatch table 161E slot 80 points here. Consume words
; from the same FFC40C stream used by maintained record commands, store
; geometry/options and translate a stream offset to FFBD00. Mode FFC448
; chooses local panel payloads 2F56/2F76/2F96 via preserved helper 36A6.
; This overlay-specific stream/payload protocol supports inferred game
; ownership. Allocator and all helpers/data preserved; supplier/runtime unknown.
        org $FF26FA
stream_panel_record_init:
        move.b #$F,($FFC3BC).l
        lea ($FF27B8).l,a1
        bsr.w $FF3E1C
        bcc.s .allocated
        rts
.allocated:
        movea.l ($FFC40C).l,a0
        move.w d0,$44(a1)
        move.w (a0)+,$34(a1)
        move.w (a0)+,$A(a1)
        move.w (a0)+,d0
        addi.w #$E000,d0
        move.w d0,$E(a1)
        move.w (a0)+,$50(a1)
        clr.w ($FFC020).l
        move.w (a0)+,d0
        andi.l #$FFFF,d0
        addi.l #$FFBD00,d0
        move.l d0,$52(a1)
        move.l a0,($FFC40C).l
        move.b #$FF,($FFC414).l
        move.b #$FF,($FFC415).l
        cmpi.w #2,($FFC448).l
        beq.s .alternate
        lea ($FF2F56).l,a2
        move.b #2,d0
        bsr.w $FF36A6
        lea ($FF2F76).l,a2
        move.b #3,d0
        bsr.w $FF36A6
        bra.s .options
.alternate:
        lea ($FF2F96).l,a2
        move.b #3,d0
        bsr.w $FF36A6
.options:
        tst.w $50(a1)
        beq.s .done
        btst #1,$51(a1)
        beq.s .setup
        move.w #1,$46(a1)
.setup:
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w $FF29CC
        movem.l (a7)+,a0
.done:
        rts
        ifne *-$FF27B8
        fail "COM_68 stream panel record init end mismatch"
        endif
