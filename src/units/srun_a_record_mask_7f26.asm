; Shadowrun Sega CD -- SRUN_A.P selected-record byte update
;
; Canonical [0x7F26,0x7F68), runtime $00FF7F26-$00FF7F68.
; Entry 20 in the +0x4F82 pointer table, consumed by the script dispatch
; paths at +0x1F8C/+0x1F9A. This body scans four state-record banks.
;
; Each bank supplies a byte selector at A1. A nonzero selector indexes
; a four-byte-stride entry relative to A2. Clear its high bit in D1.B;
; if that unsigned byte is at least $FFC04D, publish it and call +0x7F68.
; Advance A1 by $40 and A2 by $50 for the next bank. Field/helper meanings
; remain unnamed, and the adjacent callee is outside this authored range.
; Explicit MOVE.W, ADDA.L immediates and long addresses retain the bytes.

        org     $00ff7f26

selector_bank_c21a      equ     $00ffc21a
entry_bank_c090         equ     $00ffc090
threshold_byte_c04d     equ     $00ffc04d
selected_entry_helper   equ     $00ff7f68

srun_a_record_mask_7f26:
        lea.l   selector_bank_c21a.l,a1
        lea.l   entry_bank_c090.l,a2
        move.w  #3,d6
.record_loop:
        clr.w   d0
        move.b  (a1),d0
        beq.b   .next_record
        lsl.w   #2,d0
        move.b  $00(a2,d0.w),d1
        andi.b  #$7f,d1
        cmp.b   threshold_byte_c04d.l,d1
        bcs.b   .next_record
        move.b  d1,$00(a2,d0.w)
        bsr.w   selected_entry_helper
.next_record:
        adda.l  #$00000040,a1
        adda.l  #$00000050,a2
        dbra    d6,.record_loop
        rts

srun_a_record_mask_7f26_end:
        ifne    srun_a_record_mask_7f26_end-$00ff7f68
        fail    "SRUN_A record mask size/layout changed"
        endif
