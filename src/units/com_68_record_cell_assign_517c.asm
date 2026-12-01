; COM_68.P [0x517C,0x5196), complementary cell-assignment entry.
; Preserved 0x51B4 derives A1 from record +0x41/+0x42, stride 21ABA2,
; and base FFCFB6. Replace the cell high byte with record word +0 masked
; to six bits, retaining the low byte. Preserve the original word widths.
; Caller 0x4634 uses matched clear 0x5166 before replacing coordinates,
; then invokes this entry. Its table pointer is at 0x44DA. The local
; command/record lifecycle supports inferred game ownership; precise field,
; helper/supplier meanings and runtime remain unknown. Helper is preserved.
        org     $FF517C
record_cell_assign:
        bsr.w   $FF51B4
        move.w  (a1),d0
        move.w  $00(a0),d1
        andi.w  #$003F,d1
        lsl.w   #8,d1
        andi.w  #$00FF,d0
        or.w    d1,d0
        move.w  d0,(a1)
        rts
        ifne    *-$FF5196
        fail    "COM_68 record-cell assign end mismatch"
        endif
