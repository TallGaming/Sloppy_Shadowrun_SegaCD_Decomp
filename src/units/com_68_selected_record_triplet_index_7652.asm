; COM_68.P [7652,76AA). External lookup data starts exactly at 76AA.
; Use byte FFCF87 minus four (byte wrap) to select a four-byte row.
; Copy three row bytes to 23E800, append FF, then return the first
; index matching selected-record byte 77, or 3 when absent, at FFCED8.
; Also publish zero-extended row byte zero to FF6AA8. No added bounds.
; Game ownership inferred from local record/lookup/callback flow;
; meanings, supplier and runtime unknown; all lookup data preserved.
        org $FF7652
selected_record_triplet_index:
        move.b ($FFCF87).l,d0
        subq.b #4,d0
        andi.w #$FF,d0
        lsl.w #2,d0
        lea ($23E800).l,a3
        clr.w d1
        move.b $FF76AA(pc,d0.w),d1
        move.w d1,($FF6AA8).l
        move.b $FF76AA(pc,d0.w),(a3)+
        move.b $FF76AB(pc,d0.w),(a3)+
        move.b $FF76AC(pc,d0.w),(a3)+
        move.b #$FF,(a3)
        lea ($23E800).l,a3
        movea.l ($21ABD4).l,a1
        move.b $77(a1),d0
        clr.w d1
        move.w #2,d6
.compare:
        cmp.b (a3)+,d0
        beq.b .publish
        addq.b #1,d1
        dbra d6,.compare
.publish:
        move.w d1,($FFCED8).l
        rts
        ifne *-$FF76AA
        fail "COM_68 triplet index end mismatch"
        endif
