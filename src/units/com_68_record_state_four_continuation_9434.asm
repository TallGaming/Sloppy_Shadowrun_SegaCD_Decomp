; COM_68.P [9434,9482), state-4 call from callback 926A at 93FA.
; Pop the call return address into D0 and retain it at record+38.
; IMPORTANT: 943C loads the longword CONTENTS at FF9444 into record+02;
; it is not an immediate address. Retain that unusual canonical access.
; Configure local record transition, poll the preserved helper carry,
; then restore payload and jump through the saved continuation.
; Local record state 7C and selected-record payload flow support inferred
; game ownership. Meaning/supplier/runtime unknown; helpers preserved.
        org $FF9434
state_four_continuation:
        movem.l (a7)+,d0
        move.l d0,$38(a0)
        move.l ($FF9444).l,$2(a0)
        move.b #2,$3C(a0)
        bsr.w $FF528A
        bsr.w $FF3F1E
        bsr.w $FF9482
        bsr.w $FF3F1E
        bsr.w $FF40CC
        bcs.b .resume
        rts
.resume:
        move.b #$20,d0
        bsr.w $FF8FB0
        move.l ($21AC12).l,$34(a0)
        move.w #$100,$22(a0)
        movea.l $38(a0),a2
        move.l a2,$2(a0)
        jmp (a2)
        ifne *-$FF9482
        fail "COM_68 state four continuation end mismatch"
        endif
