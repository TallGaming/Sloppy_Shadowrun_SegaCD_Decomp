; Shadowrun Sega CD -- SRUN_A.P indexed handler dispatcher at +0x4FDE
;
; Canonical code range [0x4FDE,0x5008), runtime $00FF4FDE-$00FF5008.
; The preceding +0x18EE path reads a word, masks it, adds $42000 into A2,
; updates the stream pointer at $FFC40C, then branches from +0x190A here.
; This entry preserves D0/A2 around helper +0x47BC, loads/stores the
; overlay-local context at $FFCDB4, scales the caller's D0.W index by four,
; and dispatches through the validated pointer table at +0x5008 with JMP
; (A1). The eight pointer targets and all handler/helper bodies remain
; separately bounded and preserved.
;
; The direct branch from +0x190A and the table's overlay-local handler set
; establish the dispatch role. This unique state/context setup supports
; inferred game-specific ownership without assigning meanings to the fields.
; Exact bytes and complete aligned instruction signature each occur once
; across the 46 verified executable-bearing files. Runtime is unobserved.

        org     $00ff4fde

selector_helper          equ     $00ff47bc
context_long_cdb4        equ     $00ffcdb4
handler_table            equ     $00ff5008

srun_a_indexed_dispatch_4fde:
        movem.l d0/a2,-(sp)
        lea.l   $00ff0e1a.l,a2
        move.b  #$02,d0
        bsr.w   selector_helper
        movem.l (sp)+,d0/a2
        move.l  context_long_cdb4.l,d1
        move.l  a2,context_long_cdb4.l
        lsl.w   #2,d0
        movea.l handler_table(pc,d0.w),a1
        jmp     (a1)

srun_a_indexed_dispatch_4fde_end:
        ifne    srun_a_indexed_dispatch_4fde_end-$00ff5008
        fail    "SRUN_A indexed dispatcher size/layout changed"
        endif
