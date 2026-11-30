; Shadowrun Sega CD -- SRUN_A.P asset-transfer continuation at +0x5672
;
; Canonical [0x5672,0x56BE), runtime $00FF5672-$00FF56BE. The routine pops
; and saves its caller continuation in A0+$38, saves caller-supplied D1/D2 in
; A0+$26/$28, and sets the source base to $00204404. D3 selects the local
; state helper at +0x3246. It queues D2/2 bytes from the current source and
; destination fields through +0x3536, advances both fields by D2, calls
; +0x3250, then restores the continuation into A0+$02 and jumps through it.
; Seven direct callers in the overlay pass the same $20/$1400/4 parameters.
; The asset contents and caller-state labels remain unknown; runtime is
; unobserved.
        org     $00ff5672

asset_transfer_state_helper_3246 equ $00ff3246
asset_transfer_queue_3536        equ $00ff3536
asset_transfer_continuation_3250 equ $00ff3250

srun_a_asset_transfer_continuation_5672:
        movem.l (sp)+,d0
        move.l  d0,$0038(a0)
        move.l  #$00204404,$003c(a0)
        move.w  d1,$0026(a0)
        move.w  d2,$0028(a0)
        move.w  d3,d0
        bsr.w   asset_transfer_state_helper_3246
        movea.l $003c(a0),a1
        move.w  $0026(a0),d0
        move.w  $0028(a0),d1
        lsr.w   #1,d1
        bsr.w   asset_transfer_queue_3536
        clr.l   d0
        move.w  $0028(a0),d0
        add.l   d0,$003c(a0)
        add.w   d0,$0026(a0)
        bsr.w   asset_transfer_continuation_3250
        movea.l $0038(a0),a1
        move.l  a1,$0002(a0)
        jmp     (a1)

srun_a_asset_transfer_continuation_5672_end:
        ifne    srun_a_asset_transfer_continuation_5672_end-$00ff56be
        fail    "SRUN_A asset-transfer continuation size/layout changed"
        endif
