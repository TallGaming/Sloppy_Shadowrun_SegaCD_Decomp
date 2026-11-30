; Shadowrun (Sega CD, Compile, 1996) -- SRUN_A.P pointer-table handler
;
; Canonical identity: SRUN_A.P [0x60A8, 0x60BC)
; Runtime range:      $00FF60A8-$00FF60BC (overlay load base $00FF0000)
; Entry evidence:     table at SRUN_A.P +0x4F82, entry 7 of 23. The table is
;                     selected by code at +0x1F8E/+0x1F9C and dispatched via
;                     JMP (A2). This establishes an indirect entry, but no
;                     higher-level name or field meaning is known.
;
; The handler sets A1 to the local base at $00FF60BC and calls $00FF314E.
; If the carry flag is clear, it stores D0 at A1+$3C; otherwise it returns
; without the store. Register and helper semantics are intentionally left
; unnamed beyond what the instructions establish.

        org     $00ff60a8

handler_local_base      equ     $00ff60bc
handler_helper          equ     $00ff314e

srun_a_pointer_handler_60a8:
        lea.l   handler_local_base.l,a1
        bsr.w   handler_helper
        bcc.b   .store_result
        rts
.store_result:
        move.l  d0,$003c(a1)
        rts

srun_a_pointer_handler_60a8_end:
        ifne    srun_a_pointer_handler_60a8_end-$00ff60bc
        fail    "SRUN_A pointer-table handler size/layout changed"
        endif
