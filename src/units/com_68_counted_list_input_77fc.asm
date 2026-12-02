; COM_68.P [77FC,787E), selected-list input continuation.
; Save the caller return as a record callback; input resumes it or wraps the
; selected index against record count before tail transfer to preserved 787E.
; The 7652/76FA record-selection lifecycle supports inferred ownership.
; The helper and continuation remain canonical; runtime is unobserved.
        org $FF77FC
selected_list_counted_input:
        movem.l (a7)+,d0
        move.l d0,$38(a0)
        bsr.w $FF3F1E
        btst #6,($FFC3F9).l
        bne.s .resume
        btst #4,($FFC3F9).l
        bne.s .cancel
        btst #0,($FFC3FA).l
        bne.s .previous
        btst #1,($FFC3FA).l
        bne.s .next
        rts
.cancel:
        move.w #$FFFF,($FFCED8).l
.resume:
        movea.l $38(a0),a2
        move.l a2,$2(a0)
        jmp (a2)
.previous:
        bsr.w $FF788E
        move.w ($FFCED8).l,d0
        bne.s .decrement
        move.w $2A(a0),d0
.decrement:
        subq.w #1,d0
        move.w d0,($FFCED8).l
        bra.w $FF787E
.next:
        bsr.w $FF788E
        move.w ($FFCED8).l,d0
        addq.w #1,d0
        cmp.w $2A(a0),d0
        bcs.s .save
        clr.w d0
.save:
        move.w d0,($FFCED8).l
        bra.w $FF787E
        ifne *-$FF787E
        fail "COM_68 counted list input end mismatch"
        endif
