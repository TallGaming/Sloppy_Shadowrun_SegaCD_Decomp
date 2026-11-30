; Shadowrun Sega CD -- SRUN_A.P paired numeric-field setup at +0x5C48
;
; Canonical [0x5C48,0x5C7C), runtime $00FF5C48-$00FF5C7C. The first value
; passed to the local glyph-field helper at +0x5C7C is the 32-bit value at
; $FFBD28 minus the zero-extended word at $FFCDDA; it is staged at $A480 with
; width six. The second field uses the word at $FFCDDA, destination $AA80,
; and width $FFCDDE. Both fields use the overlay's private glyph transfer
; path. Direct callers at +0x5AB6 and +0x5ADC place this setup in two local
; state-update paths. The source values and displayed meanings remain
; unnamed; runtime behavior is unobserved.
        org     $00ff5c48

numeric_glyph_field_transfer_5c7c equ $00ff5c7c

srun_a_pair_numeric_field_setup_5c48:
        move.l  $00ffbd28.l,d2
        clr.l   d1
        move.w  $00ffcdda.l,d1
        sub.l   d1,d2
        move.w  #$a480,d0
        move.w  #$0006,d4
        bsr.w   numeric_glyph_field_transfer_5c7c
        move.w  #$aa80,d0
        clr.l   d2
        move.w  $00ffcdda.l,d2
        move.w  $00ffcdde.l,d4
        bsr.w   numeric_glyph_field_transfer_5c7c
        rts

srun_a_pair_numeric_field_setup_5c48_end:
        ifne    srun_a_pair_numeric_field_setup_5c48_end-$00ff5c7c
        fail    "SRUN_A paired numeric-field setup size/layout changed"
        endif
