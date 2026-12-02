; COM_68.P [9FC6,A03A), record-linked initializer.
; Allocate a continuation record, link the caller record, derive related
; position through maintained A03A, and initialize state via preserved helpers.
; The record relationship supports inferred game ownership; runtime unknown.
        org $FF9FC6
initialize_linked_record:
        lea ($FFA05C).l,a1
        bsr.w $FF3E1C
        bcc.s .allocated
        rts
.allocated:
        move.l a0,$30(a1)
        move.b #$FF,$2C(a0)
        bsr.w $FFA03A
        move.w $E(a2),$20(a1)
        move.w #$10,$8(a1)
        move.l #$FFA33E,$34(a1)
        move.w #$100,$22(a1)
        move.l #$60000,$16(a1)
        move.w #$2000,$1C(a1)
        bsr.w $FFA2AE
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w $FFA2C0
        move.b #$A5,$6(a0)
        movem.l (a7)+,a0
        lea ($FFA41C).l,a2
        move.b #3,d0
        bsr.w $FF36A6
        andi.b #$F7,($FFC3EC).l
        rts
        ifne *-$FFA03A
        fail "COM_68 linked record initializer end mismatch"
        endif
