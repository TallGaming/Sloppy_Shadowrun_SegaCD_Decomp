; COM_68.P [0x5196,0x51B4), conditional counterpart to matched 0x517C.
; Preserved helper 0x51B4 computes A1 from record coordinates +0x41/+0x42,
; stride word 21ABA2 and base FFCFB6. Assign a six-bit record identifier
; to the cell high byte only when that byte is zero; retain its low byte.
; Local constructors 0x8A48/0xA4D4 call this after initializing records;
; movement path 0x8B70 invokes it before resuming the stored continuation.
; The established clear/assign lifecycle supports inferred game ownership;
; precise field/helper/supplier meanings and runtime remain unknown.
        org     $FF5196
record_cell_assign_if_empty:
        bsr.w   $FF51B4
        tst.b   (a1)
        bne.b   .return
        move.w  (a1),d0
        move.w  $00(a0),d1
        andi.w  #$003F,d1
        lsl.w   #8,d1
        andi.w  #$00FF,d0
        or.w    d1,d0
        move.w  d0,(a1)
.return:
        rts
        ifne    *-$FF51B4
        fail    "COM_68 conditional cell assign end mismatch"
        endif
