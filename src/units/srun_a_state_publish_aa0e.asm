; Shadowrun Sega CD -- SRUN_A.P script-selected state publication
;
; Canonical [0xAA0E,0xAA68), runtime $00FFAA0E-$00FFAA68.
; Entry 0 of the +0x4F82 pointer table, selected by the indexed script
; dispatchers at +0x1F8C/+0x1F9A. Preserved helper +0x314E receives
; the local block at +0xAA68; carry set returns before publication.
;
; On carry clear, set two overlay bytes and invoke preserved +0x4D6E.
; Store $FFFF in two state words, publish two long values and a word,
; then set bit 3 at $FFC352. Higher-level field meanings are unverified.
; The absolute-long JSR is kept explicitly: replacing it with a relative
; call would change its encoding even though the target fits a BSR.W.

        org     $00ffaa0e

local_block             equ     $00ffaa68
record_helper           equ     $00ff314e
state_helper            equ     $00ff4d6e
overlay_flag_c415       equ     $00ffc415
overlay_flag_c414       equ     $00ffc414
state_word_ce36         equ     $00ffce36
state_word_cfac         equ     $00ffcfac
state_long_c36e         equ     $00ffc36e
state_long_c372         equ     $00ffc372
state_word_c376         equ     $00ffc376
state_byte_c352         equ     $00ffc352

srun_a_state_publish_aa0e:
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .publish_state
        rts
.publish_state:
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        jsr     state_helper.l
        move.w  #$ffff,state_word_ce36.l
        move.w  #$ffff,state_word_cfac.l
        move.l  #$00047000,state_long_c36e.l
        move.l  #$00084400,state_long_c372.l
        move.w  #$07ff,state_word_c376.l
        bset.b  #3,state_byte_c352.l
        rts

srun_a_state_publish_aa0e_end:
        ifne    srun_a_state_publish_aa0e_end-$00ffaa68
        fail    "SRUN_A state publication size/layout changed"
        endif
