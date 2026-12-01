; Shadowrun Sega CD -- SRUN_A record callback setup at +0x5172
;
; Canonical [0x5172,0x51B6), runtime $00FF5172-$00FF51B6. The sole
; direct caller is +0x5122 in the callback block at +0x5116; local
; initializer +0x50F6 registers that block through preserved helper
; +0x314E. This routine registers the adjacent callback at +0x51B6 through
; the same helper. On clear carry it stores A0 at +$30(A1), passes byte
; selectors 0 and 1 to preserved helper +0x489E, passes word selector 3 to
; preserved helper +0x42DC, and writes the observed words $E088, $2012 and
; $0000 to $FFCEB4/$FFCEB6/$FFCEB8. The adjacent callback at +0x51B6 reads
; the +$30 field; record and state meanings remain unknown. The local
; registration/callback chain supports inferred game-specific ownership.
; Runtime behavior is unobserved. The three helper bodies remain preserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff5172

record_callback_51b6   equ     $00ff51b6
record_helper_314e     equ     $00ff314e
selector_helper_489e   equ     $00ff489e
mode_helper_42dc       equ     $00ff42dc
state_word_ceb4         equ     $00ffceb4
state_word_ceb6         equ     $00ffceb6
state_word_ceb8         equ     $00ffceb8

srun_a_record_callback_setup_5172:
        lea.l   record_callback_51b6.l,a1
        jsr     record_helper_314e(pc)
        bcc.b   .record_ready
        rts
.record_ready:
        move.l  a0,$0030(a1)
        move.b  #$00,d0
        bsr.w   selector_helper_489e
        move.b  #$01,d0
        bsr.w   selector_helper_489e
        move.w  #$0003,d0
        bsr.w   mode_helper_42dc
        move.w  #$e088,state_word_ceb4.l
        move.w  #$2012,state_word_ceb6.l
        move.w  #$0000,state_word_ceb8.l
        rts

srun_a_record_callback_setup_5172_end:
        ifne    srun_a_record_callback_setup_5172_end-$00ff51b6
        fail    "SRUN_A record callback setup size/layout changed"
        endif
