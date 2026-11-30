; Shadowrun Sega CD -- SRUN_A.P callback continuation advance at +0xAD04
;
; Canonical [0xAD04,0xAD2A), runtime $00FFAD04-$00FFAD2A. The direct
; caller at +0xABF0 is in an executable block with no exported Ghidra
; function owner. Its local sequence calls this entry, then prepares the
; stream at $FFAF40 and calls matched handler +0xADBE. On entry, this routine
; pops the BSR continuation into D0 and saves it at A0+$38, calls the
; preserved local entry +0xAD2A with D0=1, waits through +0x3250, and tests
; A0+$2C. A nonzero value returns to the surrounding state loop; otherwise
; it restores the saved continuation to A0+$02 and jumps to it. The adjacent
; continuation-based +0xADBE path and local stream caller support inferred
; game-specific ownership. Caller-block root/reachability and object-field
; meanings remain unknown. Helper bodies remain outside this source; runtime
; behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ffad04

saved_continuation_offset equ $0038
active_continuation_offset equ $0002
state_flag_offset         equ $002c
continuation_helper       equ $00ffad2a
wait_helper               equ $00ff3250

srun_a_callback_continuation_advance_ad04:
        movem.l (sp)+,d0
        move.l  d0,saved_continuation_offset(a0)
        move.w  #$0001,d0
        bsr.w   continuation_helper
        bsr.w   wait_helper
        tst.b   state_flag_offset(a0)
        beq.s   .dispatch_continuation
        rts

.dispatch_continuation:
        movea.l saved_continuation_offset(a0),a2
        move.l  a2,active_continuation_offset(a0)
        jmp     (a2)

srun_a_callback_continuation_advance_ad04_end:
        ifne    srun_a_callback_continuation_advance_ad04_end-$00ffad2a
        fail    "SRUN_A callback continuation advance size/layout changed"
        endif
