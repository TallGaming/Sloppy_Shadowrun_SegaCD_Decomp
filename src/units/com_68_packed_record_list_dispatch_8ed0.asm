; COM_68.P [8ED0,8F1E), command-table A446 entry 3 at A452.
; D0 packs a 21xxxx table offset in its high word and an entry index
; in its low word. Save the index, select the record-list pointer,
; and dispatch 39-byte records by byte 01 until the FF sentinel.
; Preserve A2 across each call using the original single-register MOVEM.
; Local A498 callbacks include maintained 9210 and 8A48 record/cell setups.
; This local list/record/cell protocol supports inferred game ownership;
; payload/category/supplier meanings and runtime remain unknown.
        org $FF8ED0
dispatch_packed_record_list:
        move.w d0,($FFC018).l
        move.w d0,d1
        swap d0
        andi.l #$FFFF,d0
        addi.l #$210000,d0
        lsl.w #2,d1
        movea.l d0,a2
        movea.l (a2,d1.w),a2
.record:
        movem.l a2,-(a7)
        clr.w d1
        move.b $1(a2),d1
        cmpi.b #$FF,d1
        beq.b .done
        lsl.w #2,d1
        lea ($FFA498).l,a3
        movea.l (a3,d1.w),a3
        jsr (a3)
        movem.l (a7)+,a2
        adda.l #$39,a2
        bra.b .record
.done:
        movem.l (a7)+,a2
        rts
        ifne *-$FF8F1E
        fail "COM_68 record list dispatcher end mismatch"
        endif
