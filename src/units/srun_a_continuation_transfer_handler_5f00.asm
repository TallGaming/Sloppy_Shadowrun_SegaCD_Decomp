; Shadowrun Sega CD -- SRUN_A.P continuation transfer handler at +0x5F00
;
; Canonical [0x5F00,0x5F46), runtime $00FF5F00-$00FF5F46. A2 supplies the
; source pointer and the entry stack word supplies the continuation address;
; the routine stores both in the current object at +$34 and +$38. It sets an
; initial +$1E transfer size of $20, invokes the local state helper at
; +0x3238, queues $0DC0 bytes through +0x3536, then advances the stored
; source and size by $1B80. After +0x3250, it restores the saved continuation
; into A0+$02 and jumps through it. No static caller was recovered for this
; code-gap entry; the stack/continuation contract and overlay-local transfer
; path support the boundary and ownership inference. Runtime is unobserved.
        org     $00ff5f00

transfer_state_helper_3238 equ $00ff3238
overlay_transfer_queue_3536 equ $00ff3536
transfer_continuation_3250 equ $00ff3250

srun_a_continuation_transfer_handler_5f00:
        move.l  a2,$0034(a0)
        movem.l (sp)+,d0
        move.l  d0,$0038(a0)
        move.w  #$0020,$001e(a0)
        move.w  #$0004,d0
        bsr.w   transfer_state_helper_3238
        movea.l $0034(a0),a1
        move.w  $001e(a0),d0
        move.w  #$0dc0,d1
        bsr.w   overlay_transfer_queue_3536
        addi.l  #$00001b80,$0034(a0)
        addi.w  #$1b80,$001e(a0)
        bsr.w   transfer_continuation_3250
        movea.l $0038(a0),a2
        move.l  a2,$0002(a0)
        jmp     (a2)

srun_a_continuation_transfer_handler_5f00_end:
        ifne    srun_a_continuation_transfer_handler_5f00_end-$00ff5f46
        fail    "SRUN_A continuation transfer handler size/layout changed"
        endif
