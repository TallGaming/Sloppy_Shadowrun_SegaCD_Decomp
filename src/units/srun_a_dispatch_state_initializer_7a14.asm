; Shadowrun Sega CD -- SRUN_A.P dispatch-state initializer at +0x7A14
;
; Canonical range [0x7A14,0x7A2E), runtime $00FF7A14-$00FF7A2E.
; The only recorded direct caller is +0x6792 in dispatcher +0x66EC. This
; leaf consumes caller-provided D0, stores it at $FFC360, writes $00084400
; at $FFC358, sets bit 1 at $FFC352, and returns. The field meanings and
; runtime effects are not established.
;
; Ghidra also shows code falling through from +0x7A10 into this entry; that
; preceding region begins at unclassified +0x79E8 and is not included here.
; This source matches only the separately called [0x7A14,0x7A2E) body.
; Exact bytes and complete signature are unique in the 46-file comparison
; corpus. The local caller and work-RAM data flow support game-specific
; ownership as an inference; runtime behavior remains unobserved.

        org     $00ff7a14

srun_a_dispatch_state_initializer_7a14:
        move.w  d0,$ffc360.l
        move.l  #$00084400,$ffc358.l
        bset.b  #$01,$ffc352.l
        rts

srun_a_dispatch_state_initializer_7a14_end:
        ifne    srun_a_dispatch_state_initializer_7a14_end-$00ff7a2e
        fail    "SRUN_A dispatch state initializer size/layout changed"
        endif
