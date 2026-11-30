; Shadowrun Sega CD -- SRUN_A.P state-value counter adjustment at +0x7DB4
;
; Canonical range [0x7DB4,0x7DC2), runtime $00FF7DB4-$00FF7DC2.
; Ghidra reports eight direct-call references from SRUN_A state/display paths.
; The accepted +0x661C state-value handler passes its selected value here;
; other callers pass overlay values or the constant $03E8. The routine masks
; D0 to its low word and subtracts that unsigned delta from the long at
; $00FFBD28. The global's application-level meaning is not established.
;
; The entry ends at its RTS, immediately before the separate +0x7DC2 display
; helper. The exact body and complete aligned instruction signature each
; occur once in the 46-file corpus, including comparison-only vendor modules.
; Game-specific ownership is inferred from its local callers and data flow;
; runtime behavior remains unobserved.

        org     $00ff7db4

overlay_counter_field   equ     $00ffbd28

srun_a_state_value_counter_adjustment_7db4:
        andi.l  #$0000ffff,d0
        sub.l   d0,overlay_counter_field.l
        rts

srun_a_state_value_counter_adjustment_7db4_end:
        ifne    srun_a_state_value_counter_adjustment_7db4_end-$00ff7dc2
        fail    "SRUN_A state-value counter adjustment size/layout changed"
        endif
