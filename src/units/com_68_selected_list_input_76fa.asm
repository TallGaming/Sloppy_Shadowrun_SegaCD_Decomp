; COM_68.P [76FA,777C), selected-record list input continuation.
; Consume the caller return address as a callback, save it in the record,
; then handle input: return to callback or wrap the selected index and tail
; transfer to preserved 79CA. Maintained 7652 prepares this list and index.
; Ownership inferred; precise input and record meanings and runtime unknown.
        org $FF76FA
selected_list_input:
        movem.l (a7)+,d0
        move.l d0,$38(a0)
        bsr.w $FF3F1E
        move.b ($FFC3F9).l,d0
        btst #4,d0
        bne.s .cancel
        btst #6,d0
        bne.w .resume
        move.b ($FFC3FA).l,d0
        btst #0,d0
        bne.w .previous
        btst #1,d0
        bne.w .next
        rts
.cancel:
        move.w #$FFFF,($FFCED8).l
.resume:
        movea.l $38(a0),a2
        move.l a2,$2(a0)
        jmp (a2)
.previous:
        move.w ($FFCED8).l,d0
        subq.w #1,d0
        bpl.s .save_previous
        move.w ($FF6AA8).l,d0
        subq.w #1,d0
.save_previous:
        move.w d0,($FFCED8).l
        bra.w $FF79CA
.next:
        move.w ($FFCED8).l,d0
        addq.w #1,d0
        cmp.w ($FF6AA8).l,d0
        bcs.s .save_next
        clr.w d0
.save_next:
        move.w d0,($FFCED8).l
        bra.w $FF79CA
        ifne *-$FF777C
        fail "COM_68 selected list input end mismatch"
        endif
