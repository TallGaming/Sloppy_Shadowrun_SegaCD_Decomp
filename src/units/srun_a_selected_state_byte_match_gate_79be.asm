; Shadowrun Sega CD -- SRUN_A.P selected-state byte match gate at +0x79BE
;
; Canonical [0x79BE,0x79E8), runtime $00FF79BE-$00FF79E8. Matched entry
; +0x799A branches here when $FFCFE9 equals 2; its caller at +0x7968 tests
; carry and skips the row on carry-set. This routine preserves D0, D1 and A4,
; calls the preserved helper at +0xB8EC, loads byte $FFC039 into D1, and
; compares it with byte $21AB04. A mismatch sets C and returns; equality
; clears C and returns. Helper and field meanings remain unknown. The direct
; caller is a decoded local game-state path; runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff79be

state_compare_helper equ $00ffb8ec

srun_a_selected_state_byte_match_gate_79be:
        movem.l d0-d1/a4,-(sp)
        bsr.w   state_compare_helper
        move.b  $00ffc039.l,d1
        cmp.b   $0021ab04.l,d1
        beq.s   .state_matches
        movem.l (sp)+,d0-d1/a4
        ori.w   #$0001,sr
        rts

.state_matches:
        movem.l (sp)+,d0-d1/a4
        andi.w  #$fffe,sr
        rts

srun_a_selected_state_byte_match_gate_79be_end:
        ifne    srun_a_selected_state_byte_match_gate_79be_end-$00ff79e8
        fail    "SRUN_A selected-state byte match gate size/layout changed"
        endif
