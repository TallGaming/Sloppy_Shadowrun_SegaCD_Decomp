; COM_68.P [A144,A1BA), linked record initializer.
; Allocate a continuation record, link its parent, copy selected-record
; coordinates, initialize fields and invoke preserved presentation helpers.
; The selected-record lifecycle supports inferred game ownership; runtime unknown.
        org $FFA144
initialize_selected_linked_record:
        lea ($FFA1BA).l,a1
        bsr.w $FF3E1C
        bcc.s .allocated
        rts
.allocated:
        move.l a0,$30(a1)
        move.b #$FF,$2C(a0)
        movea.l ($21ABDE).l,a2
        move.w $A(a2),$A(a1)
        move.w $E(a2),$E(a1)
        move.w #$43,$8(a1)
        move.l #$FFA3F2,$34(a1)
        move.w #$34,d0
        bsr.w $FF8FB0
        move.w #$100,$22(a1)
        bsr.w $FFA2AE
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w $FFA2C0
        move.b #$A0,$6(a0)
        movem.l (a7)+,a0
        lea ($FFA41C).l,a2
        move.b #3,d0
        bsr.w $FF36A6
        andi.b #$F7,($FFC3EC).l
        rts
        ifne *-$FFA1BA
        fail "COM_68 selected linked record initializer end mismatch"
        endif
