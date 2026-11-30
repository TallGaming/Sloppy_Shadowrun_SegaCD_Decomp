; Shadowrun Sega CD -- SRUN_A.P state-selected asset transfer at +0x1346
;
; Canonical [0x1346,0x1376), runtime $00FF1346-$00FF1376. The object state
; word at A0+$2C selects one of two overlay-local asset blocks. Zero selects
; $00202400 and destination $F000; nonzero selects $00202C00 and destination
; $F800. Both transfers are $0400 bytes and are submitted to the local
; transfer queue at +0x3536. The local action setup at +0x0F3E stores the
; current $FFCF98 state in A0+$2C, and nine direct call sites use this helper
; while advancing those action paths. This establishes the dispatch and
; transfer behavior without assigning names to the assets or state values.
; Runtime remains unobserved.
        org     $00ff1346

overlay_transfer_queue equ $00ff3536

srun_a_state_asset_transfer_selector_1346:
        move.w  $002c(a0),d0
        tst.w   d0
        beq.b   .first_asset

        move.w  #$f800,d0
        move.w  #$0400,d1
        lea.l   $00202c00.l,a1
        bsr.w   overlay_transfer_queue
        rts

.first_asset:
        move.w  #$f000,d0
        move.w  #$0400,d1
        lea.l   $00202400.l,a1
        bsr.w   overlay_transfer_queue
        rts

srun_a_state_asset_transfer_selector_1346_end:
        ifne    srun_a_state_asset_transfer_selector_1346_end-$00ff1376
        fail    "SRUN_A state-selected asset transfer size/layout changed"
        endif
