; Shadowrun Sega CD -- SRUN_A.P global-value compare at +0x7D98
;
; Canonical [0x7D98,0x7DB4), runtime $00FF7D98-$00FF7DB4. Input D0 is
; reduced to its low word and compared unsigned against the longword at
; $FFBD28. The function returns the comparison in the carry flag: C is set
; when $FFBD28 is less than the zero-extended D0 word, and clear otherwise.
; Eight local callers test this result with BCC. SRUN_M.PRG startup writes
; $2710 to $FFBD28; adjacent SRUN_A routines at +0x7DB4 and +0x7DC2 adjust
; and read the same value. This supports game-specific ownership, while the
; value's meaning and runtime behavior remain unobserved.
        org     $00ff7d98

global_value_limit equ $00ffbd28

srun_a_global_value_compare_carry_7d98:
        andi.l  #$0000ffff,d0
        move.l  global_value_limit.l,d1
        cmp.l   d0,d1
        bcc.b   .clear_carry
        ori.w   #$0001,sr
        rts

.clear_carry:
        andi.w  #$fffe,sr
        rts

srun_a_global_value_compare_carry_7d98_end:
        ifne    srun_a_global_value_compare_carry_7d98_end-$00ff7db4
        fail    "SRUN_A global-value compare size/layout changed"
        endif
