; Shadowrun Sega CD -- SRUN_A.P display helper wrapper at +0x66CA
;
; Canonical [0x66CA,0x66EC), runtime $00FF66CA-$00FF66EC. The direct
; BSR.W at +0x66B0 establishes this as a separate entry in the local
; character loop. It saves D1, asks preserved +0x7E56 to process the
; A3-based sequence with D7 initialized to nine, then restores the saved
; D1 stack value into D0. Preserve that cross-register MOVEM behavior.
; D5 advances by four, D0 is masked to its low word, D4 is set to two, and
; preserved +0x7DE2 handles the following display step. The helper bodies
; and their register effects are outside this unit; gameplay labels for the
; display data are intentionally not inferred.
;
; Exact bytes and the complete aligned instruction signature each occur
; once across the 46 verified executable-bearing files. The caller's local
; byte loop and this helper-specific count/offset setup support inferred
; game-specific ownership. Runtime behavior remains unobserved.

        org     $00ff66ca

sequence_renderer       equ     $00ff7e56
value_renderer          equ     $00ff7de2

srun_a_display_helper_66ca:
        movem.l d1,-(sp)
        move.w  #$0009,d7
        bsr.w   sequence_renderer
        movem.l (sp)+,d0
        addq.w  #4,d5
        andi.l  #$0000ffff,d0
        move.w  #$0002,d4
        bsr.w   value_renderer
        rts

srun_a_display_helper_66ca_end:
        ifne    srun_a_display_helper_66ca_end-$00ff66ec
        fail    "SRUN_A display helper size/layout changed"
        endif
