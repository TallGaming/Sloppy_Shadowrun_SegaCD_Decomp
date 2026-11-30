; Shadowrun Sega CD -- SRUN_A.P conditional table mark at +0x7F68
;
; Canonical [0x7F68,0x7F98), runtime $00FF7F68-$00FF7F98. The direct
; BSR.W at +0x7F52 in the matched +0x7F26 caller reaches this helper with
; its A1/A2 table state and D1 byte value. It scans 19 byte positions at
; four-byte strides from A2+$04. Zero entries are skipped; a nonzero byte
; below $FFC04D is marked by setting bit 7, written back to the same slot,
; and its slot index (offset divided by four) is stored through A1. If no
; entry qualifies, the byte at A1 is cleared. The caller and following
; handler at +0x7F98 remain separate; no gameplay meaning is assigned to
; the table or marker.
;
; Exact bytes and complete aligned instruction signature each occur once
; across the 46 verified executable-bearing files. The direct local caller,
; bounded table scan and literal threshold/state update support inferred
; game-specific ownership. Runtime behavior remains unobserved.

        org     $00ff7f68

threshold_byte_c04d     equ     $00ffc04d

srun_a_threshold_table_mark_7f68:
        move.w  #$0012,d5
        move.w  #$0004,d0
.scan:
        move.b  (a2,d0.w),d1
        beq.b   .advance
        cmp.b   threshold_byte_c04d.l,d1
        bcs.b   .mark
.advance:
        addq.w  #4,d0
        dbra    d5,.scan
        move.b  #$00,(a1)
        rts
.mark:
        ori.b   #$80,d1
        move.b  d1,(a2,d0.w)
        lsr.w   #2,d0
        move.b  d0,(a1)
        rts

srun_a_threshold_table_mark_7f68_end:
        ifne    srun_a_threshold_table_mark_7f68_end-$00ff7f98
        fail    "SRUN_A threshold table mark size/layout changed"
        endif
