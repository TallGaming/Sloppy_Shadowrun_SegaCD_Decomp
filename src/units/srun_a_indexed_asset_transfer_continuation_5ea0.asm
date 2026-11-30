; Shadowrun Sega CD -- SRUN_A.P indexed asset-transfer continuation at +0x5EA0
;
; Canonical [0x5EA0,0x5F00), runtime $00FF5EA0-$00FF5F00. The routine pops
; its BSR continuation into A0+$38, uses A0+$28 as a four-entry index into
; the local pointer table at +0x5F46, and saves the selected source pointer
; in A0+$34. It initializes A0+$1E to $20, calls the local state helper
; +0x3238 with selector 4, queues $0DC0 bytes through +0x3536, and advances
; source and size by $1B80. After +0x3250 it increments and wraps A0+$28,
; restores the continuation to A0+$02, and jumps through it. Direct callers
; at +0x5DF4, +0x5E10 and +0x5E3C support the local action path. Table targets
; and state meanings remain unnamed; runtime is unobserved.
        org     $00ff5ea0

asset_source_pointer_table_5f46 equ $00ff5f46
asset_transfer_state_helper_3238 equ $00ff3238
asset_transfer_queue_3536        equ $00ff3536
asset_transfer_continuation_3250 equ $00ff3250

srun_a_indexed_asset_transfer_continuation_5ea0:
        movem.l (sp)+,d0
        move.l  d0,$0038(a0)
        move.w  $0028(a0),d0
        lsl.w   #2,d0
        lea.l   asset_source_pointer_table_5f46.l,a2
        movea.l (a2,d0.w),a1
        move.l  a1,$0034(a0)
        move.w  #$0020,$001e(a0)
        move.w  #$0004,d0
        bsr.w   asset_transfer_state_helper_3238
        movea.l $0034(a0),a1
        move.w  $001e(a0),d0
        move.w  #$0dc0,d1
        bsr.w   asset_transfer_queue_3536
        addi.l  #$00001b80,$0034(a0)
        addi.w  #$1b80,$001e(a0)
        bsr.w   asset_transfer_continuation_3250
        addq.w  #1,$0028(a0)
        andi.w  #$0003,$0028(a0)
        movea.l $0038(a0),a2
        move.l  a2,$0002(a0)
        jmp     (a2)

srun_a_indexed_asset_transfer_continuation_5ea0_end:
        ifne    srun_a_indexed_asset_transfer_continuation_5ea0_end-$00ff5f00
        fail    "SRUN_A indexed asset-transfer continuation size/layout changed"
        endif
