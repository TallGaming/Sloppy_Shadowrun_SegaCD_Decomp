; COM_68.P [0x5166,0x517C), seven instructions through RTS.
; A0 is the local record. Preserved helper 0x51B4 computes A1 from its
; byte fields +0x41/+0x42, row stride word 0x21ABA2 and base 0xFFCFB6.
; Clear only the high byte of that word when it agrees with record byte
; +1 masked to six bits. Keep byte comparison and word write widths exact.
; Command 0x2B62 -> 0x830A selects active 0x80-byte records by +0x47,
; invokes this routine and then preserved 0x3EDC. 0x4634 uses it before
; changing record coordinates and calling complementary 0x517C.
; This record/command/state protocol supports inferred game ownership;
; precise field, helper, supplier meanings and runtime remain unknown.
        org     $FF5166
record_cell_clear:
        bsr.w   $FF51B4
        move.b  $01(a0),d0
        andi.b  #$3F,d0
        cmp.b   (a1),d0
        bne.b   .return
        andi.w  #$00FF,(a1)
.return:
        rts
        ifne    *-$FF517C
        fail    "COM_68 record-cell clear end mismatch"
        endif
