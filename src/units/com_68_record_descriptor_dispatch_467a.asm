; COM_68.P [467A,46B0), 54 bytes.
; Dispatch $39-byte (57-byte) overlay record descriptors from FFCE9A. Byte 1 selects
; a handler in local pointer table A498; FF terminates. Preserve the
; descriptor pointer around each indirect call, then advance by $39.
; Caller 42A2 is inside maintained stream record initializer 4256, which
; publishes this record-table context. The adjacent maintained snapshot
; restore 46B0 belongs to the same record lifecycle. These concrete stream,
; descriptor-stride and handler-table dependencies support inferred game
; ownership. Called handlers/data preserved; supplier/runtime unknown.
; Explicit single-register MOVEM and branch widths retain original encoding.
        org $00FF467A
com_68_record_descriptor_dispatch_467a:
        movea.l   ($ffce9a).l,a2
.next_descriptor:
        movem.l   a2,-(a7)
        clr.w     d1
        move.b    $1(a2),d1
        cmpi.b    #$ff,d1
        beq.s     .end_descriptors
        lsl.w     #$2,d1
        lea       ($ffa498).l,a3
        movea.l   (a3,d1.w),a3
        jsr       (a3)
        movem.l   (a7)+,a2
        adda.l    #$39,a2
        bra.s     .next_descriptor
.end_descriptors:
        movem.l   (a7)+,a2
        rts       
        ifne *-$00FF46B0
        fail "com_68_record_descriptor_dispatch_467a end mismatch"
        endif
