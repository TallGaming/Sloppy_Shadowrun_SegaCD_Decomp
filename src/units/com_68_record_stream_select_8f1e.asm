; COM_68.P [8F1E,8F96), record-indexed stream selection.
; Select a table half using FFBFE2, follow its 21xxxx offsets and a byte
; selector from FFBEDE, and publish the selected stream at FFC40C. Missing
; entries clear FFCF64. Table and stream data remain canonical.
; The overlay's stream state supports inferred game ownership; runtime unknown.
        org $FF8F1E
select_record_stream:
        move.w ($FFBFE2).l,d1
        clr.l d0
        move.w ($FFCFCA).l,d0
        cmpi.w #$40,d1
        bcs.s .table
        move.w ($FFCFC6).l,d0
        subi.w #$40,d1
.table:
        addi.l #$210000,d0
        movea.l d0,a1
        lsl.w #1,d1
        move.w (a1,d1.w),d0
        beq.w .missing
        andi.l #$FFFF,d0
        addi.l #$210000,d0
        movea.l d0,a1
        move.w ($FFBFE2).l,d1
        lea ($FFBEDE).l,a2
        clr.w d0
        move.b (a2,d1.w),d0
        cmpi.b #$FF,d0
        beq.s .missing
        lsl.w #1,d0
        move.w (a1,d0.w),d1
        andi.l #$FFFF,d1
        addi.l #$210000,d1
        move.l d1,($FFC40C).l
        rts
.missing:
        clr.w ($FFCF64).l
        rts
        ifne *-$FF8F96
        fail "COM_68 record stream selection end mismatch"
        endif

