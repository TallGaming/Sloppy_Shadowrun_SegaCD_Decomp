; COM_68.P [8A10,8A46), 54 bytes.
; Grid-record descriptor dispatcher, parallel to maintained 467A within
; this overlay. Caller 8422 lies in maintained grid stream initializer
; 83E2, which publishes the script-relative descriptor pointer FFCE9A.
; Byte 1 selects local handler table A4B8; FF terminates. Preserve A2
; around each indirect call and advance by $39 (57) bytes. The specific
; grid-stream producer and handler table support inferred game ownership.
; Signature recurrence is within COM_68 only; handlers/data preserved,
; supplier and runtime unknown. Single-register MOVEM preserves encoding.
        org $00FF8A10
com_68_grid_record_descriptor_dispatch_8a10:
        movea.l   ($ffce9a).l,a2
.next_descriptor:
        movem.l   a2,-(a7)
        clr.w     d1
        move.b    $1(a2),d1
        cmpi.b    #$ff,d1
        beq.s     .end_descriptors
        lsl.w     #$2,d1
        lea       ($ffa4b8).l,a3
        movea.l   (a3,d1.w),a3
        jsr       (a3)
        movem.l   (a7)+,a2
        adda.l    #$39,a2
        bra.s     .next_descriptor
.end_descriptors:
        movem.l   (a7)+,a2
        rts       
        ifne *-$00FF8A46
        fail "com_68_grid_record_descriptor_dispatch_8a10 end mismatch"
        endif
