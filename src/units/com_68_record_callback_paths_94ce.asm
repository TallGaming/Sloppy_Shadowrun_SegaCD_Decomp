; COM_68.P [94CE,957A): record-state continuation with two callback paths.
; Caller 9402 belongs to the local record dispatcher (926A). Record bytes
; 40/5B select state 3 or 1; both paths save/restore the record callback
; through overlay scratch 21AC12. Selected-record setup 957A and the matched
; neighboring state handler 9434 support inferred game ownership. Helpers,
; supplier attribution and runtime behavior remain unverified/preserved.
        org $FF94CE
record_callback_paths:
        movem.l (a7)+,d0
        move.l d0,$38(a0)
; This is an absolute memory read, not an immediate callback address.
        move.l ($FF94DE).l,$2(a0)
        cmpi.b #0,$40(a0)
        bne.s .state_three
        cmpi.b #3,$5B(a0)
        beq.w .state_one
.state_three:
        move.b #3,$3C(a0)
        bsr.w $FF528A
        bsr.w $FF3F1E
        bsr.w $FF957A
        move.b #$38,d0
        bsr.w $FF8FB0
        bsr.w $FF3F1E
        bsr.w $FF40CC
        bcs.s .resume_three
        rts
.resume_three:
        move.l ($21AC12).l,$34(a0)
        move.w #$100,$22(a0)
        movea.l $38(a0),a2
        move.l a2,$2(a0)
        jmp (a2)
.state_one:
        move.b #1,$3C(a0)
        bsr.w $FF528A
        bsr.w $FF3F1E
        bsr.w $FF957A
        move.w #$100,$22(a0)
        move.l #$FF95D6,$34(a0)
        move.b #$2A,d0
        bsr.w $FF8FB0
        bsr.w $FF3F1E
        bsr.w $FF40CC
        bcs.s .resume_one
        rts
.resume_one:
        move.l ($21AC12).l,$34(a0)
        move.w #$100,$22(a0)
        movea.l $38(a0),a2
        move.l a2,$2(a0)
        jmp (a2)
        ifne *-$FF957A
        fail "COM_68 record callback paths end mismatch"
        endif
